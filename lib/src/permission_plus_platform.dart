import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'types/location_accuracy.dart';
import 'types/permission_type.dart';
import 'types/permission_status.dart';

/// The interface that all platform-specific implementations must implement.
///
/// Platform implementations should extend this class rather than implement it,
/// as it uses [PlatformInterface] token verification.
abstract class PermissionPlusPlatform extends PlatformInterface {
  /// Constructs a [PermissionPlusPlatform].
  PermissionPlusPlatform() : super(token: _token);

  static final Object _token = Object();

  static PermissionPlusPlatform _instance = _DefaultPermissionPlusPlatform();

  /// The current platform implementation.
  ///
  /// Set by platform-specific implementations via their `registerWith()` method.
  static PermissionPlusPlatform get instance => _instance;

  /// Sets the platform implementation.
  ///
  /// Platform implementations call this in their `registerWith()`.
  static set instance(PermissionPlusPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  // ── Core Permission Methods ────────────────────────────────────────────

  /// Checks the current status of [permission] without triggering a request.
  Future<PermissionStatus> checkPermission(PermissionType permission);

  /// Requests [permission] from the user.
  ///
  /// Returns the resulting [PermissionStatus] after the user responds.
  /// If the permission was already granted, returns [PermissionStatus.granted].
  /// If the permission is not supported on this platform, implementations
  /// should return [PermissionStatus.granted] or throw an [UnsupportedError].
  Future<PermissionStatus> requestPermission(PermissionType permission);

  /// Requests multiple [permissions] at once.
  ///
  /// Returns a map of each [PermissionType] to its resulting [PermissionStatus].
  /// Platforms that support batch requests (Android) will show a single dialog.
  Future<Map<PermissionType, PermissionStatus>> requestPermissions(
    List<PermissionType> permissions,
  );

  // ── Settings ───────────────────────────────────────────────────────────

  /// Opens the platform's app settings page.
  ///
  /// Returns `true` if the settings page was successfully opened.
  Future<bool> openSettings();

  // ── Status Stream ──────────────────────────────────────────────────────

  /// Returns a stream that emits [PermissionStatus] changes for [permission].
  ///
  /// Not all platforms or permissions support real-time status updates.
  /// Unsupported combinations may return an empty stream or throw.
  Stream<PermissionStatus> permissionStatusStream(PermissionType permission);

  // ── Rationale Support ──────────────────────────────────────────────────

  /// Whether the platform recommends showing a rationale to the user before
  /// requesting [permission].
  ///
  /// - **Android**: Returns `true` if `shouldShowRequestPermissionRationale()`
  ///   returns true (user denied once but didn't check "Don't ask again").
  /// - **Other platforms**: Returns `false`.
  Future<bool> shouldShowRationale(PermissionType permission);

  // ── Location Accuracy ──────────────────────────────────────────────────

  /// Gets the current location accuracy level.
  ///
  /// - **iOS 14+**: Returns whether the user chose precise or approximate.
  /// - **Android**: Returns [LocationAccuracy.precise] if ACCESS_FINE_LOCATION
  ///   is granted, [LocationAccuracy.reduced] if only ACCESS_COARSE_LOCATION.
  /// - **Other**: Returns [LocationAccuracy.precise] by default.
  Future<LocationAccuracy> getLocationAccuracy();

  /// Requests temporary precise location access (iOS 14+ only).
  ///
  /// [purposeKey] must match a key in the app's
  /// `NSLocationTemporaryUsageDescriptionDictionary` Info.plist entry.
  ///
  /// On non-iOS platforms, returns the current location permission status.
  Future<PermissionStatus> requestTemporaryPreciseLocation({
    required String purposeKey,
  });
}

/// Default implementation that throws [UnimplementedError] for all methods.
///
/// This ensures that if no platform implementation registers itself, callers
/// get helpful error messages instead of silent failures.
class _DefaultPermissionPlusPlatform extends PermissionPlusPlatform {
  @override
  Future<PermissionStatus> checkPermission(PermissionType permission) {
    throw UnimplementedError(
      'checkPermission() has not been implemented for this platform. '
      'Make sure the platform-specific permission_plus package is included '
      'in your pubspec.yaml.',
    );
  }

  @override
  Future<PermissionStatus> requestPermission(PermissionType permission) {
    throw UnimplementedError(
      'requestPermission() has not been implemented for this platform.',
    );
  }

  @override
  Future<Map<PermissionType, PermissionStatus>> requestPermissions(
    List<PermissionType> permissions,
  ) {
    throw UnimplementedError(
      'requestPermissions() has not been implemented for this platform.',
    );
  }

  @override
  Future<bool> openSettings() {
    throw UnimplementedError(
      'openSettings() has not been implemented for this platform.',
    );
  }

  @override
  Stream<PermissionStatus> permissionStatusStream(PermissionType permission) {
    throw UnimplementedError(
      'permissionStatusStream() has not been implemented for this platform.',
    );
  }

  @override
  Future<bool> shouldShowRationale(PermissionType permission) {
    throw UnimplementedError(
      'shouldShowRationale() has not been implemented for this platform.',
    );
  }

  @override
  Future<LocationAccuracy> getLocationAccuracy() {
    throw UnimplementedError(
      'getLocationAccuracy() has not been implemented for this platform.',
    );
  }

  @override
  Future<PermissionStatus> requestTemporaryPreciseLocation({
    required String purposeKey,
  }) {
    throw UnimplementedError(
      'requestTemporaryPreciseLocation() has not been implemented for this platform.',
    );
  }
}
