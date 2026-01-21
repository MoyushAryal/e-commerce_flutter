class Format {
  static String price(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }

  static String rating(double rating) {
    return rating.toStringAsFixed(1);
  }
}