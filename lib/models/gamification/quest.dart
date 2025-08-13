enum QuestType { daily, weekly }

class QuestDef {
  final String key;
  final String title;
  final int xp;
  final int coins;
  final QuestType type;
  final bool premiumOnly;

  const QuestDef({
    required this.key,
    required this.title,
    required this.xp,
    required this.coins,
    required this.type,
    required this.premiumOnly,
  });
}

class QuestCatalog {
  static const List<QuestDef> quests = [
    QuestDef(
      key: 'attend_today',
      title: 'Attend 1 hangout today',
      xp: 15,
      coins: 5,
      type: QuestType.daily,
      premiumOnly: false,
    ),
    QuestDef(
      key: 'post_memory',
      title: 'Post a memory photo',
      xp: 10,
      coins: 2,
      type: QuestType.daily,
      premiumOnly: false,
    ),
    QuestDef(
      key: 'plan_weekend',
      title: 'Plan a weekend event',
      xp: 25,
      coins: 10,
      type: QuestType.weekly,
      premiumOnly: true,
    ),
    QuestDef(
      key: 'send_gift',
      title: 'Send gift to a friend',
      xp: 5,
      coins: 0,
      type: QuestType.daily,
      premiumOnly: false,
    ),
    QuestDef(
      key: 'invite_old_friend',
      title: 'Invite someone not seen in 6mo',
      xp: 50,
      coins: 20,
      type: QuestType.weekly,
      premiumOnly: true,
    ),
  ];
}
