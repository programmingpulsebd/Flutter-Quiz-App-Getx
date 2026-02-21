import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../model/profile/profile_model.dart';
import '../../routes/app_routes.dart';
import '../../services/auth/auth_service.dart';
import '../../services/auth/session_service.dart';
import '../../utils/config/app_config.dart';
import '../../utils/helper/app_toast.dart';

class AuthController extends GetxController {

  final AuthService _authService = AuthService();
  final SessionService _sessionService = SessionService();


  final signupFormKey = GlobalKey<FormState>();
  final loginFormKey  = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final Rx<File?> pickedImage = Rx<File?>(null);

  String _email = "";


  final RxBool isLoading = false.obs;


  final RxString errorMessage = "".obs;

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();



  @override
  void onInit() {
    super.onInit();
    _init();
    loadProfile();
  }


  Future<void> signUp() async {
    try {
      final isValid = signupFormKey.currentState?.validate() ?? false;
      if (!isValid) return;

      final name = nameController.text.trim();
      final email = emailController.text.trim();
      final pass = passwordController.text;

      isLoading.value = true;

      final response = await _authService.signUp({
        "name": name,
        "email": email,
        "password": pass,
      });

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;

        if (result["success"] == true) {
          await _sessionService.saveSession(email);

          nameController.clear();
          emailController.clear();
          passwordController.clear();
          confirmPasswordController.clear();

          Get.offAllNamed(AppRoutes.bottomNav);
        } else {
          Get.snackbar("Failed", "${result["message"]}",
              snackPosition: SnackPosition.TOP);
        }
      } else {
        Get.snackbar("Server Error", "Status: ${response.statusCode}",
            snackPosition: SnackPosition.TOP);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logIn() async {
    try {
      final isValid = loginFormKey.currentState?.validate() ?? false;
      if (!isValid) return;

      final email = emailController.text.trim();
      final pass = passwordController.text;

      isLoading.value = true;

      final response = await _authService.logIn({
        "email": email,
        "password": pass,
      });

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;

        if (result["success"] == true) {
          await _sessionService.saveSession(email);

          nameController.clear();
          emailController.clear();
          passwordController.clear();
          confirmPasswordController.clear();

          Get.offAllNamed(AppRoutes.bottomNav);
        } else {
          Get.snackbar("Failed", "${result["message"]}",
              snackPosition: SnackPosition.TOP);
        }
      } else {
        Get.snackbar("Server Error", "Status: ${response.statusCode}",
            snackPosition: SnackPosition.TOP);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final email = await _sessionService.getUserEmail();
      print("SAVED EMAIL => $email");

      if (email == null || email.isEmpty) {
        errorMessage.value = "Session পাওয়া যায়নি। আগে লগইন করুন।";
        return;
      }

      final res = await _authService.fetchProfile(email);

      if (res.statusCode != 200) {
        errorMessage.value = "Server Error: ${res.statusCode}";
        return;
      }

      final decoded = jsonDecode(res.body);

      if (decoded is! Map<String, dynamic>) {
        errorMessage.value = "Invalid response format";
        return;
      }

      if (decoded["status"] == "success") {
        final data = (decoded["data"] ?? {}) as Map<String, dynamic>;
        print("API EMAIL => ${data["email"]}");
        print("MODEL EMAIL => ${profile.value?.email}");

        profile.value = ProfileModel.fromJson(data);
      } else {
        errorMessage.value = (decoded["message"] ?? "Unknown error").toString();
      }
    } catch (e) {
      errorMessage.value = "Something went wrong: $e";
    } finally {
      isLoading.value = false;
    }
  }





  Future<void> _init() async {
    final email = await _sessionService.getUserEmail();
    _email = (email ?? "").trim();

    if (_email.isEmpty) {

      AppToast.error( message: "সেশন পাওয়া যায়নি। আগে লগইন করুন");

      return;
    }
  }

  void loadUserProfile() {
    nameController.text = profile.value?.name ?? "";
    pickedImage.value = null;
  }

  String get profileImageUrl {
    final img = profile.value?.profileImage ?? "";
    final clean = img.trim();
    if (clean.isEmpty || clean.toLowerCase() == "null") return "";
    return "${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/auth/$clean";
  }

  Future<void> pickFromGallery() async {
    print("GALLERY CLICKED");

    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (file != null) {
      pickedImage.value = File(file.path);
    }
  }

  Future<void> pickFromCamera() async {
    print("CAMERA CLICKED");

    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 75,
    );
    if (file != null) {
      pickedImage.value = File(file.path);
    }
  }

  Future<void> updateProfile() async {

    final context = Get.context;
    if (context == null) return;

    final ok = formKey.currentState?.validate() ?? false;
    if (!ok) return;

    final name = nameController.text.trim();
    if (_email.isEmpty) {

      AppToast.error( message: "ইমেইল পাওয়া যায়নি।");


      return;
    }

    try {
      isLoading.value = true;

      String? base64Image;
      final img = pickedImage.value;
      if (img != null) {
        final bytes = await img.readAsBytes();
        base64Image = base64Encode(bytes);
      }

      final res = await _authService.updateProfile(
        name: name,
        email: _email,
        profileImageBase64: base64Image,
      );

      final decoded = jsonDecode(res.body);

      final bool status = (decoded["status"] == true || decoded["status"] == "success");
      final message = (decoded["message"] ?? "").toString();

      if (res.statusCode == 200 && status) {

        AppToast.success( message: "প্রোফাইল আপডেট হয়েছে।");


        Get.back();

        await loadProfile();

      } else {

            AppToast.error( message: "আপডেট করা যায়নি");

      }
    } catch (e) {
      AppToast.error( message: "কিছু সমস্যা হয়েছে: $e");
    } finally {
      isLoading.value = false;
    }
  }







}
