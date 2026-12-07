import 'package:material_ui/material_ui.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class ExamResultsPage extends StatelessWidget {
  const ExamResultsPage({super.key});
  @override Widget build(BuildContext context) => AppShell(title: 'Exam Results', active: 'Exam Results', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Your Exam Results', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.navy)),
    const SizedBox(height: 6), const Text('Review your academic performance and recent grades.', style: TextStyle(color: AppColors.muted)),
    const SizedBox(height: 22),
    const Wrap(spacing: 16, runSpacing: 16, children: [
      StatCard(label: 'Overall Average', value: '87%', icon: Icons.trending_up, tint: Color(0xFFEFF6FF)),
      StatCard(label: 'Exams Completed', value: '05', icon: Icons.task_alt, tint: Color(0xFFECFDF5)),
      StatCard(label: 'Highest Score', value: '96%', icon: Icons.emoji_events_outlined, tint: Color(0xFFFFF7ED)),
    ]),
    const SizedBox(height: 24), const CardSection(title: 'Recent Results'), const SizedBox(height: 10),
    const _ResultRow(course: 'Discrete Mathematics', code: 'CS 204', score: '91 / 100', grade: 'A'),
    const _ResultRow(course: 'Programming Fundamentals', code: 'CS 101', score: '96 / 100', grade: 'A+'),
    const _ResultRow(course: 'Computer Organization', code: 'CS 220', score: '84 / 100', grade: 'B+'),
    const _ResultRow(course: 'Data Structures Practice', code: 'CS 201', score: '77 / 100', grade: 'B'),
    const SizedBox(height: 20),
    Align(alignment: Alignment.centerRight, child: OutlinedButton.icon(onPressed: () => Navigator.pushNamed(context, AppRoutes.dashboard), icon: const Icon(Icons.dashboard_outlined), label: const Text('Back to Dashboard'))),
  ]));
}

class _ResultRow extends StatelessWidget {
  final String course, code, score, grade;
  const _ResultRow({required this.course, required this.code, required this.score, required this.grade});
  @override Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(9)),
    child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 18, runSpacing: 8, children: [
      SizedBox(width: 260, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(course, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(code, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      ])),
      Text(score, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.navy)),
      StatusPill(text: grade),
    ]),
  );
}
