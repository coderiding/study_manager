import 'package:go_router/go_router.dart';
import '../../ui/pages/home/home_page.dart';
import '../../ui/pages/tasks/task_list_page.dart';
import '../../ui/pages/tasks/create_task_page.dart';
import '../../ui/pages/daily_plan/daily_plan_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: '/daily',
        builder: (_, __) => const DailyPlanPage(),
      ),
      GoRoute(
        path: '/tasks',
        builder: (_, __) => const TaskListPage(),
      ),
      GoRoute(
        path: '/tasks/create',
        builder: (_, __) => CreateTaskPage(),
      ),
    ],
  );
}
