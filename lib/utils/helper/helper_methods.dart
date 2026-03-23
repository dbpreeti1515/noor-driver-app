String maskPhoneNumber(String phone) {
  if (phone.length <= 4) return phone;

  final visibleDigits = phone.substring(phone.length - 3);
  final maskedPart = '*' * (phone.length - 9);

  return '$maskedPart$visibleDigits';
}
