import 'package:material_ui/material_ui.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class ExamReviewPage extends StatelessWidget {
  const ExamReviewPage({super.key});
  @override Widget build(BuildContext context) => AppShell(title: 'Exam Review', active: 'Exam Review', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Data Structures Midterm', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E3A5F))),
    const SizedBox(height: 6), const Text('CS 201 · 50 Questions · 90 minutes', style: TextStyle(color: Color(0xFF64748B))),
    const SizedBox(height: 22),
    const InfoRow(icon: Icons.info_outline, color: Color(0xFF2563EB), title: 'Before you begin', subtitle: 'Review the exam information and make sure you are ready to start.'),
    const SizedBox(height: 12), const CardSection(title: 'Exam Instructions'), const SizedBox(height: 10),
    const Bullet('The exam contains multiple-choice and short-answer questions.'),
    const Bullet('You have 90 minutes to complete all questions.'),
    const Bullet('Your answers are saved locally in this demo session.'),
    const Bullet('Review your answers before submitting the exam.'),
    const SizedBox(height: 20), const CardSection(title: 'Exam Details'), const SizedBox(height: 10),
    const DetailLine(label: 'Course', value: 'Data Structures · CS 201'),
    const DetailLine(label: 'Instructor', value: 'Dr. Elena Vance'),
    const DetailLine(label: 'Questions', value: '50'),
    const DetailLine(label: 'Duration', value: '90 minutes'),
    const SizedBox(height: 24),
    Align(alignment: Alignment.centerRight, child: FilledButton.icon(onPressed: () => Navigator.pushNamed(context, AppRoutes.success), icon: const Icon(Icons.play_arrow), label: const Text('Begin Exam'))),
  ]));
}
