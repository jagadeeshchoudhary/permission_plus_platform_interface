enum PermissionType {
  /// Permission for accessing the device's camera.
  camera,

  /// Permission for accessing the device's microphone.
  microphone,

  /// Permission for accessing the device's photos ios and Android 13 (API level 33).
  photos,

  /// Permission for adding photos to the device's photo library (iOS only).
  photosAddOnly,

  /// Permission for accessing the device's location.
  location,
  locationAlways,
  locationWhenInUse,

  /// Permission for pushing notifications.
  notification,

  /// Permission for accessing the device's contacts.
  contacts,
  contactsReadOnly,
  contactsWriteOnly,

  /// Permission for accessing the device's calendar.
  calendar,
  calendarReadOnly,
  calendarWriteOnly,

  /// Permission for accessing the device's reminders (iOS only).
  reminders,

  /// Permission for accessing external storage iOS and Below Android 13 (API 33).
  storage,
  storageReadOnly,
  storageWriteOnly,

  /// Permission for accessing the device's bluetooth adapter state.
  bluetooth,

  /// Permission for accessing speech recognition.
  speech,

  /// Permission for accessing the device's media library (iOS 9.3+ only).
  mediaLibrary,

  /// Permission for accessing the device's sensors.
  sensors,

  /// Permission for accessing the device's phone state (Android only).
  phone,

  /// Permission for sending and reading SMS messages (Android only).
  sms,

  /// Permission for accessing the device's tracking state (iOS only).
  appTrackingTransparency,

  /// Permission for sending critical alerts (iOS only).
  criticalAlerts,

  /// Permission for accessing the device's video files from external storage. Android 13+ (API 33+)
  videos,

  /// Permission for accessing the device's audio files from external storage. Android 13+ (API 33+)
  audio,
}
