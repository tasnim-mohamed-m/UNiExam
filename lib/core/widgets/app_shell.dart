import 'package:material_ui/material_ui.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';

class AppShell extends StatelessWidget {
  final String title;
  final String active;
  final Widget child;
  const AppShell({super.key, required this.title, required this.active, required this.child});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final compact = constraints.maxWidth < 850;
    return Scaffold(
      drawer: compact ? Drawer(child: SafeArea(child: _sidebar(context, true))) : null,
      body: Row(children: [
        if (!compact) SizedBox(width: 240, child: _sidebar(context, false)),
        Expanded(child: Column(children: [
          Container(
            height: 64, padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppColors.line))),
            child: Row(children: [
              if (compact) Builder(builder: (ctx) => IconButton(onPressed: () => Scaffold.of(ctx).openDrawer(), icon: const Icon(Icons.menu))),
              Expanded(child: Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.navy))),
              if (!compact) const Icon(Icons.notifications_none, color: AppColors.muted),
              const SizedBox(width: 14),
              const CircleAvatar(radius: 16, backgroundColor: Color(0xFFEFF6FF), child: Text('ES', style: TextStyle(color: AppColors.blue, fontWeight: FontWeight.w700, fontSize: 12))),
              const SizedBox(width: 9),
              const Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Eyad Saleh', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppColors.ink)),
                Text('CS-2026-4108', style: TextStyle(fontSize: 11, color: AppColors.muted)),
              ]),
            ]),
          ),
          Expanded(child: SingleChildScrollView(
            padding: EdgeInsets.all(compact ? 16 : 32),
            child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 976), child: child)),
          )),
        ])),
      ]),
    );
  });

  Widget _sidebar(BuildContext context, bool inDrawer) {
    Widget item(String label, IconData icon, String route) {
      final selected = active == label;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          dense: true, selected: selected, selectedTileColor: const Color(0xFFEFF6FF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          leading: Icon(icon, size: 20, color: selected ? AppColors.blue : AppColors.muted),
          title: Text(label, style: TextStyle(fontSize: 13, fontWeight: selected ? FontWeight.w700 : FontWeight.w500, color: selected ? AppColors.blue : AppColors.muted)),
          onTap: () { if (inDrawer) Navigator.pop(context); Navigator.pushNamed(context, route); },
        ),
      );
    }
    return Container(
      decoration: const BoxDecoration(color: Colors.white, border: Border(right: BorderSide(color: AppColors.line))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(height: 64, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: Row(children: const [
          CircleAvatar(radius: 16, backgroundColor: AppColors.blue, child: Icon(Icons.school, color: Colors.white, size: 18)),
          SizedBox(width: 10), Text('UNI Exam', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.navy)),
        ]))),
        const Divider(height: 1, color: AppColors.line),
        const SizedBox(height: 12),
        item('Dashboard', Icons.grid_view_rounded, AppRoutes.dashboard),
        item('Exam Review', Icons.assignment_outlined, AppRoutes.review),
        item('Exam Results', Icons.bar_chart_rounded, AppRoutes.results),
        item('My Profile', Icons.person_outline, AppRoutes.profile),
        const Spacer(),
        Padding(padding: const EdgeInsets.all(16), child: OutlinedButton.icon(
          onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false),
          icon: const Icon(Icons.logout, size: 17), label: const Text('Sign out'),
        )),
      ]),
    );
  }
}
