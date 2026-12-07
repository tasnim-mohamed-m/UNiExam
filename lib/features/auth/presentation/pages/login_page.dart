import 'package:material_ui/material_ui.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(text: 'eyad@northbridge.edu');
  final password = TextEditingController(text: 'demo1234');
  bool obscure = true;
  @override void dispose() { email.dispose(); password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Container(width: 446, padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.line), boxShadow: const [BoxShadow(color: Color(0x0B0F172A), blurRadius: 24, offset: Offset(0, 8))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Center(child: CircleAvatar(radius: 25, backgroundColor: AppColors.blue, child: Icon(Icons.school, color: Colors.white, size: 27))),
        const SizedBox(height: 18), const Text('Welcome back', textAlign: TextAlign.center, style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppColors.navy)),
        const SizedBox(height: 8), const Text('Sign in to your student account', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 28), const Text('University Email', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 8), TextField(controller: email, decoration: const InputDecoration(hintText: 'name@university.edu', prefixIcon: Icon(Icons.mail_outline), border: OutlineInputBorder())),
        const SizedBox(height: 18), const Text('Password', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 8), TextField(controller: password, obscureText: obscure, decoration: InputDecoration(prefixIcon: const Icon(Icons.lock_outline), border: const OutlineInputBorder(), suffixIcon: IconButton(onPressed: () => setState(() => obscure = !obscure), icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined)))),
        const SizedBox(height: 24),
        FilledButton(style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46)), onPressed: () {
          if (email.text.trim().isEmpty || password.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter your email and password.'))); return;
          }
          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (_) => false);
        }, child: const Text('Sign In')),
        const SizedBox(height: 18), const Text('Northbridge University · Student Examination Portal', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.muted)),
      ]),
    ),
  )));
}
