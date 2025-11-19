extension ArabicNumberFix on String {
  String toEnglishNumbers() {
    const arabic = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
    const english = ['0','1','2','3','4','5','6','7','8','9'];

    String text = this;
    for (int i = 0; i < arabic.length; i++) {
      text = text.replaceAll(arabic[i], english[i]);
    }
    return text;
  }
}
