class ConfigAnimation {
  const ConfigAnimation({
    required this.assetPath,
    required this.artboardName,
    required this.instanceId,
    required this.stateMachine,
  });

  final String assetPath;
  final String artboardName;
  final String instanceId;
  final String stateMachine;

  @override
  int get hashCode =>
      Object.hash(assetPath, artboardName, instanceId, stateMachine);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ConfigAnimation &&
            runtimeType == other.runtimeType &&
            assetPath == other.assetPath &&
            artboardName == other.artboardName &&
            instanceId == other.instanceId &&
            stateMachine == other.stateMachine;
  }
}
