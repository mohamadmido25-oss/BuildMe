import 'package:adhan/adhan.dart';

class PrayerService {
  static final cairoCoordinates = Coordinates(30.0444, 31.2357);

  static List<Map<String, dynamic>> getTodayPrayers() {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.shafi;

    final prayerTimes = PrayerTimes.today(cairoCoordinates, params);

    return [
      {'name': 'صلاة الفجر', 'time': prayerTimes.fajr},
      {'name': 'صلاة الظهر', 'time': prayerTimes.dhuhr},
      {'name': 'صلاة العصر', 'time': prayerTimes.asr},
      {'name': 'صلاة المغرب', 'time': prayerTimes.maghrib},
      {'name': 'صلاة العشاء', 'time': prayerTimes.isha},
    ];
  }
}
