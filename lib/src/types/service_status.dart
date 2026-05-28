/// Defines the different states a service can be in.
enum ServiceStatus {
  /// The service for the permission is disabled.
  disabled,

  /// The service for the permission is enabled.
  enabled,

  /// The permission does not have an associated service on the current
  /// platform.
  notApplicable,
}

/// Utility getter extensions for the [ServiceStatus] type.
extension ServiceStatusGetters on ServiceStatus {
  /// If the service for the permission is disabled.
  bool get isDisabled => this == ServiceStatus.disabled;

  /// If the service for the permission is enabled.
  bool get isEnabled => this == ServiceStatus.enabled;

  /// If the permission does not have an associated service on the current
  /// platform.
  bool get isNotApplicable => this == ServiceStatus.notApplicable;
}
