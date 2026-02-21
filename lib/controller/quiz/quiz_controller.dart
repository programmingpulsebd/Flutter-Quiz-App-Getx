import 'dart:convert';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import '../../model/quiz/quiz_question_model.dart';
import '../../model/quiz/quiz_answer_result.dart';
import '../../services/quiz/quiz_service.dart';
import '../../services/auth/session_service.dart';
import '../../routes/app_routes.dart';
import '../../utils/helper/app_toast.dart';

class QuizController extends GetxController {
  final QuizService _service = QuizService();
  final SessionService _session = SessionService();
  final FlutterTts tts = FlutterTts();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = "".obs;

  final RxList<QuizQuestionModel> questions = <QuizQuestionModel>[].obs;
  final RxInt currentIndex = 0.obs;

  final RxString selectedOption = "".obs;
  final RxBool showSolution = false.obs;

  final RxInt score = 0.obs;

  final RxList<QuizAnswerResult> results = <QuizAnswerResult>[].obs;

  late int categoryId;

  @override
  void onInit() {
    super.onInit();
    categoryId = (Get.arguments ?? 0) is int
        ? Get.arguments
        : int.tryParse(Get.arguments.toString()) ?? 0;

    _initTts();
    loadQuestions();
  }

  Future<void> _initTts() async {
    await tts.setLanguage("bn-IN");
    await tts.setSpeechRate(0.45);
    await tts.setPitch(1.0);
    await tts.setVolume(1.0);
  }

  Future<void> loadQuestions() async {


    final context = Get.context;
    if (context == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = "";

      questions.clear();
      results.clear();
      currentIndex.value = 0;
      selectedOption.value = "";
      showSolution.value = false;
      score.value = 0;

      if (categoryId <= 0) {
        errorMessage.value = "ক্যাটাগরি আইডি পাওয়া যায়নি";
        return;
      }

      final res = await _service.fetchQuestions(categoryId);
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
        final list = (decoded["questions"] ?? []) as List;
        questions.value = list
            .map((e) => QuizQuestionModel.fromJson(e as Map<String, dynamic>))
            .toList();

        if (questions.isEmpty) errorMessage.value = "এই ক্যাটাগরিতে কোনো প্রশ্ন নেই";
      } else {
        errorMessage.value = (decoded["message"] ?? "প্রশ্ন পাওয়া যায়নি").toString();
      }
    } catch (e) {
      errorMessage.value = "কিছু সমস্যা হয়েছে: $e";
    } finally {
      isLoading.value = false;
    }
  }

  QuizQuestionModel? get current =>
      (questions.isEmpty || currentIndex.value >= questions.length)
          ? null
          : questions[currentIndex.value];

  bool get isLast => questions.isNotEmpty && currentIndex.value == questions.length - 1;

  Future<void> select(String opt) async {

    final context = Get.context;
    if (context == null) return;

    if (selectedOption.value.isNotEmpty) return;

    final q = current;
    if (q == null) return;

    selectedOption.value = opt;
    showSolution.value = true;

    final correct = q.correct;
    final isCorrect = (opt == correct);

    results.add(
      QuizAnswerResult(
        questionId: q.id,
        question: q.question,
        options: q.options,
        correct: correct,
        selected: opt,
      ),
    );

    if (isCorrect) {
      score.value += 1;
      AppToast.success( message: "ভালো! সঠিক উত্তর।");
      await tts.speak("সঠিক উত্তর।");
    } else {

      AppToast.error( message: "ভুল হয়েছে! সঠিক উত্তর দেখুন।");
      await tts.speak("ভুল উত্তর।");

    }

    await Future.delayed(const Duration(milliseconds: 2000));
    next();
  }

  Future<void> next() async {
    if (currentIndex.value < questions.length - 1) {
      currentIndex.value += 1;
      selectedOption.value = "";
      showSolution.value = false;
      return;
    }

    await _submitScoreAndGoResult();
  }

  Future<void> _submitScoreAndGoResult() async {
    try {
      final email = (await _session.getUserEmail()) ?? "";
      if (email.isNotEmpty && score.value > 0) {
        await _service.addScore(email: email, addScore: score.value);
      }
    } catch (_) {
      // score update fail হলেও result screen দেখাবো
    }

    Get.offNamed(
      AppRoutes.quizResult,
      arguments: {
        "score": score.value,
        "total": questions.length,
        "results": results.toList(),
      },
    );
  }

  @override
  void onClose() {
    tts.stop();
    super.onClose();
  }
}
