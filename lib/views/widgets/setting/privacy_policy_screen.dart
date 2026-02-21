import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: const Text("প্রাইভেসি পলিসি"),
        backgroundColor: Colors.transparent,
        elevation: 0,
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _GlassCard(
                  child: _PolicyContent(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class _PolicyContent extends StatelessWidget {
  const _PolicyContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Icon(Icons.privacy_tip_outlined, color: Colors.white, size: 28),
            SizedBox(width: 10),
            Text(
              "প্রাইভেসি পলিসি (মেধা চ্যালেঞ্জ)",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),

        SizedBox(height: 10),

        _SectionText(
          "মেধা চ্যালেঞ্জ অ্যাপটি ব্যবহার করার জন্য আপনাকে ধন্যবাদ। "
              "এই প্রাইভেসি পলিসিতে আমরা ব্যাখ্যা করেছি কীভাবে তথ্য সংগ্রহ, ব্যবহার ও সুরক্ষিত রাখা হয়। "
              "অ্যাপ ব্যবহার করলে আপনি এই নীতিমালার সাথে সম্মতি প্রদান করছেন।",
        ),

        SizedBox(height: 16),

        _SectionTitle("১. তথ্য সংগ্রহ"),
        _SectionText(
          "আমরা শুধুমাত্র প্রয়োজনীয় তথ্য সংগ্রহ করি যেমন নাম, ইমেইল/লগইন আইডি এবং কুইজ স্কোর। "
              "আপনি কুইজ খেললে আমরা আপনার প্রাপ্ত নম্বর, নির্বাচিত ক্যাটাগরি, খেলার সময়/তারিখ (ঐচ্ছিকভাবে) "
              "এবং অ্যাপের মধ্যে আপনার কার্যক্রম সম্পর্কিত কিছু নন-সেন্সিটিভ তথ্য সংরক্ষণ করতে পারি "
              "যাতে ফলাফল দেখানো, র‍্যাঙ্কিং তৈরি এবং অভিজ্ঞতা উন্নত করা যায়।",
        ),

        SizedBox(height: 14),

        _SectionTitle("২. তথ্য ব্যবহার"),
        _SectionText(
          "সংগৃহীত তথ্যগুলো ব্যবহার করা হয়—\n"
              "• আপনার প্রোফাইল ও কুইজ রেজাল্ট দেখানোর জন্য\n"
              "• র‍্যাঙ্কিং/লিডারবোর্ড তৈরি করার জন্য\n"
              "• অ্যাপের পারফরম্যান্স ও ইউজার এক্সপেরিয়েন্স উন্নত করার জন্য\n"
              "আমরা আপনার ব্যক্তিগত তথ্য (যেমন নাম/ইমেইল) কোনো তৃতীয় পক্ষকে বিক্রি করি না।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৩. র‍্যাঙ্কিং ও পাবলিক তথ্য"),
        _SectionText(
          "র‍্যাঙ্কিং দেখানোর সময় আপনার নাম (বা ইউজারনেম) এবং স্কোর দৃশ্যমান হতে পারে। "
              "ইমেইল সাধারণত পাবলিকভাবে দেখানো হয় না। "
              "আপনি যদি গেস্ট মোডে ব্যবহার করেন, সেক্ষেত্রে সীমিত ফিচার কার্যকর হতে পারে।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৪. ডাটা সুরক্ষা"),
        _SectionText(
          "আমরা আপনার তথ্য সুরক্ষিত রাখতে যথাযথ নিরাপত্তা ব্যবস্থা গ্রহণ করি। "
              "ডাটা ট্রান্সমিশন/স্টোরেজে সম্ভাব্য ঝুঁকি কমানোর চেষ্টা করা হয়, "
              "তবে ইন্টারনেটের মাধ্যমে ১০০% নিরাপত্তা নিশ্চিত করা সবসময় সম্ভব নয়। "
              "আপনার অ্যাকাউন্ট সুরক্ষিত রাখতে আপনার লগইন তথ্য গোপন রাখুন।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৫. কুকি/ডিভাইস তথ্য"),
        _SectionText(
          "মেধা চ্যালেঞ্জ অ্যাপটি আপনার ডিভাইস সম্পর্কিত সীমিত তথ্য (যেমন ডিভাইস মডেল, "
              "অ্যাপ ভার্সন, ক্র্যাশ লগ/ডায়াগনস্টিক তথ্য) সংগ্রহ করতে পারে—"
              "শুধুমাত্র বাগ ফিক্স ও পারফরম্যান্স উন্নতির উদ্দেশ্যে। "
              "আমরা আপনার ব্যক্তিগত ফাইল/ফটো/কন্টাক্টে অনুমতি ছাড়া প্রবেশ করি না।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৬. তৃতীয় পক্ষের সার্ভিস"),
        _SectionText(
          "অ্যাপটি বিজ্ঞাপন, অ্যানালিটিক্স বা ক্র্যাশ রিপোর্টিং সার্ভিস ব্যবহার করতে পারে "
              "(যেমন Google/Firebase বা অনুরূপ সার্ভিস), "
              "যারা তাদের নিজস্ব প্রাইভেসি নীতিমালা অনুযায়ী ডাটা প্রক্রিয়াজাত করতে পারে। "
              "এই সার্ভিসগুলো সাধারণত অ্যাপের স্থিতিশীলতা ও উন্নয়নের জন্য ব্যবহৃত হয়।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৭. শিশুদের গোপনীয়তা"),
        _SectionText(
          "মেধা চ্যালেঞ্জ একটি জ্ঞানভিত্তিক কুইজ অ্যাপ। "
              "১৩ বছরের কম বয়সী ব্যবহারকারীর তথ্য সংগ্রহের ক্ষেত্রে অভিভাবকের তত্ত্বাবধান কাম্য। "
              "আপনি যদি মনে করেন কোনো শিশু অনিচ্ছাকৃতভাবে ব্যক্তিগত তথ্য দিয়েছে, "
              "অনুগ্রহ করে আমাদের সাথে যোগাযোগ করুন—আমরা প্রয়োজনীয় ব্যবস্থা নেব।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৮. আপনার অধিকার"),
        _SectionText(
          "আপনি চাইলে আপনার অ্যাকাউন্ট/ডাটা সম্পর্কে তথ্য জানতে, সংশোধন করতে বা "
              "সেশন/অ্যাকাউন্ট সম্পর্কিত অনুরোধ জানাতে পারেন। "
              "অ্যাপের ‘লগ আউট’ অপশন ব্যবহার করলে আপনার ডিভাইস থেকে সেশন ক্লিয়ার হতে পারে।",
        ),

        SizedBox(height: 14),

        _SectionTitle("৯. পরিবর্তন"),
        _SectionText(
          "আমরা প্রয়োজন অনুযায়ী এই প্রাইভেসি পলিসি আপডেট করতে পারি। "
              "গুরুত্বপূর্ণ পরিবর্তন হলে অ্যাপের মাধ্যমে বা এই স্ক্রিনে আপডেট দেখানো হবে।",
        ),

        SizedBox(height: 14),

        _SectionTitle("১০. যোগাযোগ"),
        _SectionText(
          "এই প্রাইভেসি পলিসি সম্পর্কে কোনো প্রশ্ন থাকলে ‘সাপোর্ট’ অপশন থেকে আমাদের সাথে যোগাযোগ করুন।",
        ),

        SizedBox(height: 20),

        Text(
          "শেষ আপডেট: ${DateTime.now().year}",
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}


class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 26,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _SectionText extends StatelessWidget {
  final String text;
  const _SectionText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withOpacity(0.85),
        fontSize: 13,
        height: 1.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
