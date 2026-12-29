import 'package:intl/intl.dart';

class Formatters {
  static final _currency = NumberFormat.currency(locale: 'fr_FR', symbol: 'MAD', decimalDigits: 2);

  static String price(double amount) => _currency.format(amount);

  static String date(DateTime dateTime) => DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
}
