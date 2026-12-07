import 'package:material_ui/material_ui.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class AutomaticGradingPage extends StatelessWidget {
  const AutomaticGradingPage({super.key});
  @override Widget build(BuildContext context) => AppShell(title: 'Automatic Grading', active: 'Exam Results', child: Center(child: Container(
    constraints: const BoxConstraints(maxWidth: 700), padding: const EdgeInsets.all(30),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(12)),
    child: Column(children: [
      const Icon(Icons.fact_check_outlined, size: 46, color: AppColors.blue),
      const SizedBox(height: 15), const Text('Your exam is being graded', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppColors.navy)),
      const SizedBox(height: 8), const Text('The automatic grading process is complete in this demo.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 24), const LinearProgressIndicator(value: 1, minHeight: 8, borderRadius: BorderRadius.all(Radius.circular(8))),
      const SizedBox(height: 22),
      const InfoRow(icon: Icons.check_circle, color: AppColors.green, title: 'Submission verified', subtitle: 'Your answers were received.'),
      const InfoRow(icon: Icons.check_circle, color: AppColors.green, title: 'Objective questions graded', subtitle: 'Multiple-choice answers evaluated.'),
      const InfoRow(icon: Icons.check_circle, color: AppColors.green, title: 'Results generated', subtitle: 'Your exam result is ready.'),
      const SizedBox(height: 12), FilledButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.results), child: const Text('View Exam Results')),
    ]),
  )));
}
