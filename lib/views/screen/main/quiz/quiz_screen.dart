import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/quiz/quiz_controller.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(QuizController());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("কুইজ"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: "রিফ্রেশ",
            onPressed: c.loadQuestions,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0B1220),
              Color(0xFF0E2A47),
              Color(0xFF1B6A6A),
            ],
          ),
        ),
        child: SafeArea(
          child: Obx(() {
            if (c.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (c.errorMessage.value.isNotEmpty) {
              return _ErrorView(
                message: c.errorMessage.value,
                onRetry: c.loadQuestions,
              );
            }

            final q = c.current;
            if (q == null) {
              return _ErrorView(
                message: "কোনো প্রশ্ন পাওয়া যায়নি",
                onRetry: c.loadQuestions,
              );
            }

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              child: Column(
                children: [
                  _GlassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            q.categoryName.isEmpty ? "কুইজ" : q.categoryName,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.95),
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _Chip(
                          text: "স্কোর: ${c.score.value}",
                        ),
                        const SizedBox(width: 10),
                        _Chip(
                          text:
                          "${c.currentIndex.value + 1}/${c.questions.length}",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  _GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "প্রশ্ন",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          q.question,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  Expanded(
                    child: ListView(
                      children: [
                        _OptionTile(
                          label: "A",
                          text: q.options["A"] ?? "",
                          state: _optionState(c, "A"),
                          onTap: () => c.select("A"),
                        ),
                        _OptionTile(
                          label: "B",
                          text: q.options["B"] ?? "",
                          state: _optionState(c, "B"),
                          onTap: () => c.select("B"),
                        ),
                        _OptionTile(
                          label: "C",
                          text: q.options["C"] ?? "",
                          state: _optionState(c, "C"),
                          onTap: () => c.select("C"),
                        ),
                        _OptionTile(
                          label: "D",
                          text: q.options["D"] ?? "",
                          state: _optionState(c, "D"),
                          onTap: () => c.select("D"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: c.selectedOption.value.isEmpty
                          ? null
                          : () => c.next(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.18),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: Colors.white.withOpacity(0.20)),
                        ),
                      ),
                      child: Text(
                        c.isLast ? "শেষ করুন" : "পরের প্রশ্ন",
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  _OptionState _optionState(QuizController c, String opt) {
    final q = c.current;
    if (q == null) return _OptionState.normal;

    if (!c.showSolution.value) return _OptionState.normal;

    if (opt == q.correct) return _OptionState.correct;

    if (opt == c.selectedOption.value && opt != q.correct) return _OptionState.wrong;

    return _OptionState.disabled;
  }





}

/* ---------- UI Helpers ---------- */

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.26),
            blurRadius: 22,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}

enum _OptionState { normal, correct, wrong, disabled }

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String label;
  final String text;
  final _OptionState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool disabled = state == _OptionState.disabled;

    Color border = Colors.white.withOpacity(0.16);
    Color bg = Colors.white.withOpacity(0.10);

    if (state == _OptionState.correct) {
      bg = Colors.greenAccent.withOpacity(0.18);
      border = Colors.greenAccent.withOpacity(0.35);
    } else if (state == _OptionState.wrong) {
      bg = Colors.redAccent.withOpacity(0.18);
      border = Colors.redAccent.withOpacity(0.35);
    } else if (state == _OptionState.disabled) {
      bg = Colors.white.withOpacity(0.06);
      border = Colors.white.withOpacity(0.10);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: disabled ? null : onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withOpacity(0.16)),
                ),
                child: Center(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: Colors.white.withOpacity(disabled ? 0.55 : 0.95),
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text("আবার চেষ্টা করুন"),
            ),
          ],
        ),
      ),
    );
  }
}
