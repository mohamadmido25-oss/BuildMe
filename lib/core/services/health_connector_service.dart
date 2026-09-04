import 'dart:io';
import 'package:health_connector/health_connector.dart';

class HealthConnectorService {
  static HealthConnector? _connectorInstance;

  static Future<HealthConnector> _getConnector() async {
    if (_connectorInstance != null) return _connectorInstance!;
    _connectorInstance = await HealthConnector.create();
    return _connectorInstance!;
  }

  static Future<bool> isAvailable() async {
    final status = await HealthConnector.getHealthPlatformStatus();
    return status == HealthPlatformStatus.available;
  }

  static Future<bool> requestPermissions() async {
    try {
      if (!(await isAvailable())) return false;
      final connector = await _getConnector();
      
      final permissions = <dynamic>[
        ...HealthDataType.steps.permissions,
        if (Platform.isAndroid) ...HealthDataType.heartRateSeries.permissions else ...HealthDataType.heartRate.permissions,
        ...HealthDataType.sleepSession.permissions,
      ];
      
      final results = await connector.requestPermissions(List.from(permissions));
      return results.every((r) => r.status == PermissionStatus.granted);
    } catch (e) {
      return false;
    }
  }

  static Future<Map<String, dynamic>> fetchDailyStats() async {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    try {
      if (!(await isAvailable())) return {};
      final connector = await _getConnector();

      // Fetch Steps
      final stepsResponse = await connector.readRecords<StepsRecord>(
        HealthDataType.steps.readInTimeRange(
          startTime: todayStart,
          endTime: now,
        ),
      );
      
      int totalSteps = 0;
      for (var record in stepsResponse.records) {
        totalSteps += record.count.value.toInt();
      }

      double? latestHR;
      if (Platform.isAndroid) {
        // Android uses HeartRateSeriesRecord
        final hrResponse = await connector.readRecords<HeartRateSeriesRecord>(
          HealthDataType.heartRateSeries.readInTimeRange(
            startTime: todayStart,
            endTime: now,
          ),
        );
        if (hrResponse.records.isNotEmpty) {
          final lastRecord = hrResponse.records.last;
          if (lastRecord.samples.isNotEmpty) {
            latestHR = lastRecord.samples.last.rate.inPerMinute;
          }
        }
      } else {
        // iOS uses HeartRateRecord (Instant)
        final hrResponse = await connector.readRecords<HeartRateRecord>(
          HealthDataType.heartRate.readInTimeRange(
            startTime: todayStart,
            endTime: now,
          ),
        );
        if (hrResponse.records.isNotEmpty) {
          latestHR = hrResponse.records.last.rate.inPerMinute;
        }
      }

      return {
        'steps': totalSteps,
        'heartRate': latestHR,
        'syncDate': now.toIso8601String(),
      };
    } catch (e) {
      return {};
    }
  }

  static Future<List<SleepSessionRecord>> fetchSleepSessions(DateTime start, DateTime end) async {
    try {
      if (!(await isAvailable())) return [];
      final connector = await _getConnector();
      final response = await connector.readRecords<SleepSessionRecord>(
        HealthDataType.sleepSession.readInTimeRange(
          startTime: start,
          endTime: end,
        ),
      );
      return response.records;
    } catch (e) {
      return [];
    }
  }
}
