import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class StatCard extends StatelessWidget {
  final String label, value; final IconData icon; final Color tint;
  const StatCard({super.key, required this.label, required this.value, required this.icon, required this.tint});
  @override
  Widget build(BuildContext context) => SizedBox(width: 220, child: Card(
    elevation: 0, color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: AppColors.line)),
    child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: AppColors.blue)),
      const SizedBox(width: 14),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: AppColors.navy)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      ]),
    ])),
  ));
}

class CardSection extends StatelessWidget {
  final String title; final Widget? trailing;
  const CardSection({super.key, required this.title, this.trailing});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(10)),
    child: Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.navy))), if (trailing != null) trailing!]),
  );
}

class StatusPill extends StatelessWidget {
  final String text; final bool positive;
  const StatusPill({super.key, required this.text, this.positive = true});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: positive ? const Color(0xFFECFDF5) : const Color(0xFFFFF7ED), borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: positive ? AppColors.green : AppColors.amber)),
  );
}

class InfoRow extends StatelessWidget {
  final IconData icon; final Color color; final String title, subtitle;
  const InfoRow({super.key, required this.icon, required this.color, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(9)),
    child: Row(children: [Icon(icon, color: color), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
    ]))]),
  );
}

class DetailLine extends StatelessWidget {
  final String label, value;
  const DetailLine({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
    decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppColors.line))),
    child: Row(children: [Expanded(child: Text(label, style: const TextStyle(color: AppColors.muted))), Text(value, style: const TextStyle(fontWeight: FontWeight.w600))]),
  );
}

class Bullet extends StatelessWidget {
  final String text; const Bullet(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 7), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Icon(Icons.circle, size: 7, color: AppColors.blue), const SizedBox(width: 10), Expanded(child: Text(text, style: const TextStyle(color: AppColors.muted))),
  ]));
}
