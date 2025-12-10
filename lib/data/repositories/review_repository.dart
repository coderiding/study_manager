import 'package:hive_flutter/hive_flutter.dart';
import '../models/review_schedule_model.dart';

class ReviewRepository {
  final box = Hive.box('reviews');

  Future<void> addReviews(List<ReviewScheduleModel> reviews) async {
    for (var r in reviews) {
      await box.put(r.id, r.toJson());
    }
  }

  List<ReviewScheduleModel> getTodayReviews(DateTime now) {
    return box.values
        .map((e) => ReviewScheduleModel.fromJson(Map<String, dynamic>.from(e)))
        .where((r) =>
            r.reviewTime.year == now.year &&
            r.reviewTime.month == now.month &&
            r.reviewTime.day == now.day)
        .toList();
  }
}
