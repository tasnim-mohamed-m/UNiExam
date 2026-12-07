import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_shell.dart';
import '../../../../core/widgets/ui_components.dart';

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({super.key});
  @override State<StudentProfilePage> createState() => _StudentProfilePageState();
}
class _StudentProfilePageState extends State<StudentProfilePage> {
  bool examReminders = true, gradeAlerts = true, editing = false;
  final name = TextEditingController(text: 'Eyad Saleh');
  final phone = TextEditingController(text: '+1 (555) 284-9104');
  @override void dispose() { name.dispose(); phone.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) => AppShell(title: 'Student Profile', active: 'My Profile', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(10)),
      child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, runSpacing: 16, children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          const CircleAvatar(radius: 31, backgroundColor: Color(0xFFEFF6FF), child: Text('ES', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.blue))),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
            Text('Eyad Saleh', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.navy)),
            SizedBox(height: 5), Text('eyad@northbridge.edu', style: TextStyle(color: AppColors.muted)),
            SizedBox(height: 5), StatusPill(text: 'Active Student'),
          ]),
        ]),
        OutlinedButton.icon(onPressed: () => setState(() => editing = !editing), icon: Icon(editing ? Icons.close : Icons.edit_outlined), label: Text(editing ? 'Cancel' : 'Edit Profile')),
      ]),
    ),
    const SizedBox(height: 20), const CardSection(title: 'Personal & Academic Details'), const SizedBox(height: 12),
    _field('Full Name', name, editing),
    _field('Student ID', 'STU-2026-4108', false),
    _field('University Email', 'eyad@northbridge.edu', false),
    _field('Phone Number', phone, editing),
    _field('Department', 'Department of Computer Science', false),
    _field('Academic Advisor', 'Dr. Elena Vance', false),
    if (editing) Align(alignment: Alignment.centerRight, child: FilledButton(onPressed: () => setState(() => editing = false), child: const Text('Save Changes'))),
    const SizedBox(height: 20), const CardSection(title: 'Security & Preferences'), const SizedBox(height: 10),
    _toggle('Exam Reminders', 'Receive notifications before scheduled exams.', examReminders, (v) => setState(() => examReminders = v)),
    _toggle('Grade Release Alerts', 'Get notified when exam grades are published.', gradeAlerts, (v) => setState(() => gradeAlerts = v)),
  ]));

  Widget _field(String label, dynamic value, bool enabled) {
    final controller = value is TextEditingController ? value : TextEditingController(text: value as String);
    return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(8)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
        const SizedBox(height: 7),
        TextField(controller: controller, enabled: enabled, decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.zero)),
      ]),
    );
  }

  Widget _toggle(String title, String subtitle, bool value, ValueChanged<bool> onChanged) => Container(
    margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(8)),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      ])),
      Switch(value: value, onChanged: onChanged),
    ]),
  );
}
