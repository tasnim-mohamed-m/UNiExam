import 'package:material_ui/material_ui.dart';
import '../../../../core/data/mock_exams.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override Widget build(BuildContext context) => AppShell(title: 'Student Dashboard', active: 'Dashboard', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Good afternoon, Eyad', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.navy)),
    const SizedBox(height: 6), const Text('Here is your examination overview.', style: TextStyle(color: AppColors.muted)),
    const SizedBox(height: 24),
    const Wrap(spacing: 16, runSpacing: 16, children: [
      StatCard(label: 'Total Exams', value: '08', icon: Icons.assignment_outlined, tint: Color(0xFFEFF6FF)),
      StatCard(label: 'Completed', value: '05', icon: Icons.check_circle_outline, tint: Color(0xFFECFDF5)),
      StatCard(label: 'Upcoming', value: '03', icon: Icons.schedule, tint: Color(0xFFFFF7ED)),
      StatCard(label: 'Average Score', value: '87%', icon: Icons.trending_up, tint: Color(0xFFF5F3FF)),
    ]),
    const SizedBox(height: 26),
    CardSection(title: 'Available Exams', trailing: TextButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.review), child: const Text('View all'))),
    const SizedBox(height: 10),
    ...mockExams.map((exam) => Container(
      margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(10)),
      child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 15, runSpacing: 12, children: [
        SizedBox(width: 320, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(exam.name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)),
          const SizedBox(height: 5), Text(exam.description, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
        ])),
        Text(exam.code, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        Text(exam.date, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        Text(exam.duration, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        StatusPill(text: exam.status, positive: exam.status == 'Available'),
        FilledButton.tonal(onPressed: () => Navigator.pushNamed(context, AppRoutes.review), child: const Text('Start')),
      ]),
    )),
    const SizedBox(height: 20), const CardSection(title: 'Recent Activity'), const SizedBox(height: 10),
    const InfoRow(icon: Icons.check_circle, color: AppColors.green, title: 'Programming Fundamentals submitted', subtitle: 'Your exam was submitted successfully · Dec 02, 2026'),
    const InfoRow(icon: Icons.grade_outlined, color: AppColors.blue, title: 'Discrete Mathematics result released', subtitle: 'You scored 91/100 · Nov 28, 2026'),
  ]));
}
