LimitTypeEnum limitTypeFromJson(String? value) {
  if (value == null) return LimitTypeEnum.cooldown;
  for (LimitTypeEnum status in LimitTypeEnum.values) {
    if (status.key == value) {
      return status;
    }
  }
  return LimitTypeEnum.cooldown;
}

String limitTypeToJson(LimitTypeEnum status) {
  return status.toString().split('.').last;
}

enum LimitTypeEnum {
  cooldown(0),
  dailyLimit(1);

  final int type;

  const LimitTypeEnum(this.type);

  String get key {
    return switch (this) {
      LimitTypeEnum.cooldown => 'cooldown',
      LimitTypeEnum.dailyLimit => 'dailyLimit',
    };
  }
}

