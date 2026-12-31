/// Keys are local calendar months, matching existing payment records.
String billingMonth(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}';

bool validPayment(double amount, double fee) =>
    amount.isFinite && fee.isFinite && amount >= 0 && amount <= fee;

double? parsePayment(String input, double fee) {
  final text = input.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d+(?:\.\d{1,2})?$').hasMatch(text)) return null;
  final amount = double.tryParse(text);
  return amount != null && validPayment(amount, fee) ? amount : null;
}
