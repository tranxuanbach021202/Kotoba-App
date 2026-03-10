import 'package:go_router/go_router.dart';
import 'package:kotoba_app/core/ui/main_shell.dart';
import 'package:kotoba_app/feature/learn/learn_screen.dart';
import 'package:kotoba_app/feature/profile/profile_screen.dart';
import 'package:kotoba_app/feature/review/review_screen.dart';

class AppRoutes {
  static const learn = '/learn';
  static const review = '/review';
  static const profile = '/profile';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.learn,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.learn,
              builder: (context, state) => const LearnScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.review,
              builder: (context, state) => const ReviewScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
