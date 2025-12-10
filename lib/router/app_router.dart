import 'package:go_router/go_router.dart';
import '../ui/pages/home/home_page.dart';
import '../ui/pages/tasks/task_list_page.dart';
import '../ui/pages/tasks/create_task_page.dart';
import '../ui/pages/reviews/today_review_page.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => const HomePage(),
      ),
      GoRoute(
        path: '/tasks',
        builder: (context, _) => const TaskListPage(),
      ),
      GoRoute(
        path: '/tasks/create',
        builder: (context, _) => const CreateTaskPage(),
      ),
      GoRoute(
        path: '/reviews/today',
        builder: (context, _) => const TodayReviewPage(),
      ),
    ],
  );
}
