class EbbinghausScheduler {
  static const List<int> _intervalDays = [
    1, 2, 4, 7, 15, 30
  ];

  /// 计算下一次复习时间
  static DateTime nextReviewTime({
    required DateTime baseTime,
    required int reviewIndex,
  }) {
    final idx = reviewIndex.clamp(0, _intervalDays.length - 1);
    return baseTime.add(Duration(days: _intervalDays[idx]));
  }
}
