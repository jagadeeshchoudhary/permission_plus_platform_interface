import 'package:flutter_test/flutter_test.dart';
import 'package:permission_plus_platform_interface/permission_plus_platform_interface.dart';
import 'package:permission_plus_platform_interface/src/utils/codec.dart';

void main() {
  group('PermissionStatus', () {
    test('isGranted returns true for granted and limited', () {
      expect(PermissionStatus.granted.isGranted, isTrue);
      expect(PermissionStatus.limited.isGranted, isTrue);
      expect(PermissionStatus.denied.isGranted, isFalse);
      expect(PermissionStatus.permanentlyDenied.isGranted, isFalse);
      expect(PermissionStatus.restricted.isGranted, isFalse);
      expect(PermissionStatus.notDetermined.isGranted, isFalse);
      expect(PermissionStatus.provisional.isGranted, isFalse);
    });

    test('isDenied returns true for denied and permanentlyDenied', () {
      expect(PermissionStatus.denied.isDenied, isTrue);
      expect(PermissionStatus.permanentlyDenied.isDenied, isTrue);
      expect(PermissionStatus.granted.isDenied, isFalse);
      expect(PermissionStatus.restricted.isDenied, isFalse);
    });

    test('isPermanentlyDenied only for permanentlyDenied', () {
      expect(PermissionStatus.permanentlyDenied.isPermanentlyDenied, isTrue);
      expect(PermissionStatus.denied.isPermanentlyDenied, isFalse);
      expect(PermissionStatus.granted.isPermanentlyDenied, isFalse);
    });

    test('isRestricted only for restricted', () {
      expect(PermissionStatus.restricted.isRestricted, isTrue);
      expect(PermissionStatus.denied.isRestricted, isFalse);
    });

    test('isLimited only for limited', () {
      expect(PermissionStatus.limited.isLimited, isTrue);
      expect(PermissionStatus.granted.isLimited, isFalse);
    });

    test('isProvisional only for provisional', () {
      expect(PermissionStatus.provisional.isProvisional, isTrue);
      expect(PermissionStatus.granted.isProvisional, isFalse);
    });

    test('isNotDetermined only for notDetermined', () {
      expect(PermissionStatus.notDetermined.isNotDetermined, isTrue);
      expect(PermissionStatus.granted.isNotDetermined, isFalse);
    });
  });

  group('ServiceStatus', () {
    test('isEnabled returns true only for enabled', () {
      expect(ServiceStatus.enabled.isEnabled, isTrue);
      expect(ServiceStatus.disabled.isEnabled, isFalse);
      expect(ServiceStatus.notApplicable.isEnabled, isFalse);
    });
    test('isDisabled returns true only for disabled', () {
      expect(ServiceStatus.enabled.isDisabled, isFalse);
      expect(ServiceStatus.disabled.isDisabled, isTrue);
      expect(ServiceStatus.notApplicable.isDisabled, isFalse);
    });
    test('isNotApplicable returns true only for notApplicable', () {
      expect(ServiceStatus.enabled.isNotApplicable, isFalse);
      expect(ServiceStatus.disabled.isNotApplicable, isFalse);
      expect(ServiceStatus.notApplicable.isNotApplicable, isTrue);
    });
  });

  group('PermissionCodec', () {
    test('encodePermission uses enum name', () {
      expect(PermissionCodec.encodePermission(PermissionType.camera), 'camera');
      expect(
        PermissionCodec.encodePermission(PermissionType.contactsReadOnly),
        'contactsReadOnly',
      );
      expect(
        PermissionCodec.encodePermission(PermissionType.storageWriteOnly),
        'storageWriteOnly',
      );
    });

    test('decodePermission converts string to Permission', () {
      expect(PermissionCodec.decodePermission('camera'), PermissionType.camera);
      expect(
        PermissionCodec.decodePermission('contactsReadOnly'),
        PermissionType.contactsReadOnly,
      );
    });

    test('decodePermission throws for unknown value', () {
      expect(
        () => PermissionCodec.decodePermission('unknownPermission'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('encodeStatus uses enum name', () {
      expect(PermissionCodec.encodeStatus(PermissionStatus.granted), 'granted');
      expect(
        PermissionCodec.encodeStatus(PermissionStatus.permanentlyDenied),
        'permanentlyDenied',
      );
    });

    test('decodeStatus converts string to PermissionStatus', () {
      expect(PermissionCodec.decodeStatus('granted'), PermissionStatus.granted);
      expect(
        PermissionCodec.decodeStatus('permanentlyDenied'),
        PermissionStatus.permanentlyDenied,
      );
    });

    test('decodeStatus throws for unknown value', () {
      expect(
        () => PermissionCodec.decodeStatus('unknownStatus'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('encodePermissions encodes a list', () {
      final encoded = PermissionCodec.encodePermissions([
        PermissionType.camera,
        PermissionType.microphone,
      ]);
      expect(encoded, ['camera', 'microphone']);
    });

    test('decodePermissionStatusMap decodes a map', () {
      final decoded = PermissionCodec.decodePermissionStatusMap({
        'camera': 'granted',
        'microphone': 'denied',
        'location': 'permanentlyDenied',
      });
      expect(decoded, {
        PermissionType.camera: PermissionStatus.granted,
        PermissionType.microphone: PermissionStatus.denied,
        PermissionType.location: PermissionStatus.permanentlyDenied,
      });
    });
  });

  group('LocationAccuracy', () {
    test('enum values exist', () {
      expect(LocationAccuracy.precise, isNotNull);
      expect(LocationAccuracy.reduced, isNotNull);
      expect(LocationAccuracy.values.length, 2);
    });
  });

  group('PermissionType enum', () {
    test('contains read/write variants for contacts', () {
      expect(PermissionType.values, contains(PermissionType.contacts));
      expect(PermissionType.values, contains(PermissionType.contactsReadOnly));
      expect(PermissionType.values, contains(PermissionType.contactsWriteOnly));
    });

    test('contains read/write variants for calendar', () {
      expect(PermissionType.values, contains(PermissionType.calendar));
      expect(PermissionType.values, contains(PermissionType.calendarReadOnly));
      expect(PermissionType.values, contains(PermissionType.calendarWriteOnly));
    });

    test('contains read/write variants for storage', () {
      expect(PermissionType.values, contains(PermissionType.storage));
      expect(PermissionType.values, contains(PermissionType.storageReadOnly));
      expect(PermissionType.values, contains(PermissionType.storageWriteOnly));
    });
  });

  group('CrossPermissionsPlatform', () {
    test('default instance throws UnimplementedError', () {
      final platform = PermissionPlusPlatform.instance;
      expect(
        () => platform.checkPermission(PermissionType.camera),
        throwsA(isA<UnimplementedError>()),
      );
      expect(
        () => platform.requestPermission(PermissionType.camera),
        throwsA(isA<UnimplementedError>()),
      );
      expect(
        () => platform.requestPermissions([PermissionType.camera]),
        throwsA(isA<UnimplementedError>()),
      );
      expect(() => platform.openSettings(), throwsA(isA<UnimplementedError>()));
      expect(
        () => platform.permissionStatusStream(PermissionType.camera),
        throwsA(isA<UnimplementedError>()),
      );
      expect(
        () => platform.shouldShowRationale(PermissionType.camera),
        throwsA(isA<UnimplementedError>()),
      );
      expect(
        () => platform.getLocationAccuracy(),
        throwsA(isA<UnimplementedError>()),
      );
      expect(
        () => platform.requestTemporaryPreciseLocation(purposeKey: 'test'),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('can set custom implementation', () {
      final mock = _MockPermissionPlusPlatform();
      PermissionPlusPlatform.instance = mock;
      expect(
        PermissionPlusPlatform.instance,
        isA<_MockPermissionPlusPlatform>(),
      );

      // Reset to default for other tests
      // (we can't easily reset since default is private, but for test isolation
      // this is acceptable)
    });
  });
}

/// A mock implementation for testing that the platform instance can be set.
class _MockPermissionPlusPlatform extends PermissionPlusPlatform {
  @override
  Future<PermissionStatus> checkPermission(PermissionType permission) async =>
      PermissionStatus.granted;

  @override
  Future<PermissionStatus> requestPermission(PermissionType permission) async =>
      PermissionStatus.granted;

  @override
  Future<Map<PermissionType, PermissionStatus>> requestPermissions(
    List<PermissionType> permissions,
  ) async => {for (final p in permissions) p: PermissionStatus.granted};

  @override
  Future<bool> openSettings() async => true;

  @override
  Stream<PermissionStatus> permissionStatusStream(PermissionType permission) =>
      const Stream.empty();

  @override
  Future<bool> shouldShowRationale(PermissionType permission) async => false;

  @override
  Future<LocationAccuracy> getLocationAccuracy() async =>
      LocationAccuracy.precise;

  @override
  Future<PermissionStatus> requestTemporaryPreciseLocation({
    required String purposeKey,
  }) async => PermissionStatus.granted;
}
