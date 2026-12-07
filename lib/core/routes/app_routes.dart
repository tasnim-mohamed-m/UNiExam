import 'package:material_ui/material_ui.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/exams/presentation/pages/exam_review_page.dart';
import '../../features/exams/presentation/pages/submission_success_page.dart';
import '../../features/exams/presentation/pages/automatic_grading_page.dart';
import '../../features/results/presentation/pages/exam_results_page.dart';
import '../../features/profile/presentation/pages/student_profile_page.dart';

class AppRoutes {
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const review = '/review';
  static const success = '/success';
  static const grading = '/grading';
  static const results = '/results';
  static const profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
    login: (_) => const LoginPage(),
    dashboard: (_) => const DashboardPage(),
    review: (_) => const ExamReviewPage(),
    success: (_) => const SubmissionSuccessPage(),
    grading: (_) => const AutomaticGradingPage(),
    results: (_) => const ExamResultsPage(),
    profile: (_) => const StudentProfilePage(),
  };
}
