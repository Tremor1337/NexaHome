class AutomationRule {
  const AutomationRule({
    required this.name,
    required this.room,
    required this.device,
    required this.action,
    required this.time,
    required this.enabled,
  });

  final String name;
  final String room;
  final String device;
  final String action;
  final String time;
  final bool enabled;

  AutomationRule copyWith({
    String? name,
    String? room,
    String? device,
    String? action,
    String? time,
    bool? enabled,
  }) {
    return AutomationRule(
      name: name ?? this.name,
      room: room ?? this.room,
      device: device ?? this.device,
      action: action ?? this.action,
      time: time ?? this.time,
      enabled: enabled ?? this.enabled,
    );
  }
}
