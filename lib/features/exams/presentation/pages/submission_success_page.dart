import 'package:material_ui/material_ui.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class SubmissionSuccessPage extends StatelessWidget {
  const SubmissionSuccessPage({super.key});
  @override Widget build(BuildContext context) => AppShell(title: 'Exam Submission', active: 'Exam Review', child: Center(child: Container(
    constraints: const BoxConstraints(maxWidth: 620), padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(14)),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const CircleAvatar(radius: 34, backgroundColor: Color(0xFFECFDF5), child: Icon(Icons.check_rounded, color: AppColors.green, size: 38)),
      const SizedBox(height: 20), const Text('Exam Submitted Successfully!', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.navy)),
      const SizedBox(height: 10), const Text('Your answers have been received. The system is preparing your exam for automatic grading.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, height: 1.5)),
      const SizedBox(height: 24),
      const DetailLine(label: 'Exam', value: 'Data Structures Midterm'),
      const DetailLine(label: 'Course', value: 'CS 201'),
      const DetailLine(label: 'Submission status', value: 'Received'),
      const SizedBox(height: 24),
      FilledButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.grading), child: const Text('Continue to Grading')),
    ]),
  )));
}
