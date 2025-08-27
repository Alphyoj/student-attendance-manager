import 'package:intl/intl.dart';


class AppDateUtils {
static final _formatter = DateFormat('yyyy-MM-dd');
static final _displayFormatter = DateFormat('EEE, d MMM yyyy');


static String toKey(DateTime dt) => _formatter.format(dt);
static String pretty(DateTime dt) => _displayFormatter.format(dt);
static String dayShort(DateTime dt) => DateFormat('EEE').format(dt); 
}