import 'dart:convert';
import 'package:get/get.dart';
import '../../model/ranking/ranking_user_model.dart';
import '../../services/ranking/ranking_service.dart';

class RankingController extends GetxController {
  final RankingService _service = RankingService();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = "".obs;
  final RxList<RankingUserModel> list = <RankingUserModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadRanking();
  }

  Future<void> loadRanking() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final res = await _service.fetchRanking();

      if (res.statusCode != 200) {
        errorMessage.value = "সার্ভার সমস্যা: ${res.statusCode}";
        return;
      }

      final decoded = jsonDecode(res.body);

      if (decoded is! Map<String, dynamic>) {
        errorMessage.value = "ডাটা ফরম্যাট ভুল";
        return;
      }

      if (decoded["success"] == true) {
        final data = (decoded["data"] ?? []) as List;
        list.value = data
            .map((e) => RankingUserModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        errorMessage.value = (decoded["message"] ?? "ডাটা পাওয়া যায়নি").toString();
      }
    } catch (e) {
      errorMessage.value = "কিছু সমস্যা হয়েছে: $e";
    } finally {
      isLoading.value = false;
    }
  }

  RankingUserModel? get first => list.length >= 1 ? list[0] : null;
  RankingUserModel? get second => list.length >= 2 ? list[1] : null;
  RankingUserModel? get third => list.length >= 3 ? list[2] : null;

  List<RankingUserModel> get rest =>
      list.length > 3 ? list.sublist(3) : <RankingUserModel>[];
}
