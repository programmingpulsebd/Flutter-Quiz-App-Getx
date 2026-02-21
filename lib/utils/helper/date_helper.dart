class DateHelper {

  static String formatBanglaDateTime(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "";
    }

    try {
      final dateTime = DateTime.parse(dateString);

      final months = [
        "জানুয়ারি","ফেব্রুয়ারি","মার্চ","এপ্রিল","মে","জুন",
        "জুলাই","আগস্ট","সেপ্টেম্বর","অক্টোবর","নভেম্বর","ডিসেম্বর"
      ];

      final day = toBanglaNumber(dateTime.day.toString());
      final month = months[dateTime.month - 1];
      final year = toBanglaNumber(dateTime.year.toString());

      final hour = toBanglaNumber(
        dateTime.hour.toString().padLeft(2, '0'),
      );

      final minute = toBanglaNumber(
        dateTime.minute.toString().padLeft(2, '0'),
      );

      return "$day $month $year তারিখ $hour:$minute মিনিটে";

    } catch (e) {
      return dateString;
    }
  }

  // ✅ Public method
  static String toBanglaNumber(String input) {
    const eng = ['0','1','2','3','4','5','6','7','8','9'];
    const ban = ['০','১','২','৩','৪','৫','৬','৭','৮','৯'];

    for (int i = 0; i < eng.length; i++) {
      input = input.replaceAll(eng[i], ban[i]);
    }
    return input;
  }
}
