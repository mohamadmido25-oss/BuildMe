import 'package:native_geofence/native_geofence.dart';
import 'package:permission_handler/permission_handler.dart';
import 'notification_service.dart';

class GeofenceService {
  static Future<void> init() async {
    // Basic init if needed by the package
  }

  static Future<bool> requestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.location,
      Permission.locationAlways,
    ].request();

    return statuses[Permission.locationAlways] == PermissionStatus.granted;
  }

  @pragma('vm:entry-point')
  static Future<void> geofenceCallback(GeofenceCallbackParams params) async {
    // الحصول على أول ID تم تنشيطه عبر قائمة الكائنات
    String zoneName = params.geofences.isNotEmpty ? params.geofences.first.id : "Unknown";
    
    // Logic: If user enters Gym, mark Gym tasks as done
    // For now, we'll just send a notification from Asia
    await NotificationService.showNotification(
      id: 99,
      title: "عاش يا بطل! 💪",
      body: "أنا ملاحظة إنك دخلت $zoneName. هسجلك إنك بدأت المهمة، بالتوفيق!",
    );
  }

  static Future<void> registerZone({
    required String id,
    required double lat,
    required double lng,
    double radius = 200,
  }) async {
    final geofence = Geofence(
      id: id,
      location: Location(latitude: lat, longitude: lng),
      radiusMeters: radius,
      triggers: {GeofenceEvent.enter},
      iosSettings: const IosGeofenceSettings(),
      androidSettings: const AndroidGeofenceSettings(
        initialTriggers: {GeofenceEvent.enter},
      ),
    );

    await NativeGeofenceManager.instance.createGeofence(geofence, geofenceCallback);
  }
}
