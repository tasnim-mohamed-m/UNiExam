import 'package:material_ui/material_ui.dart';
import '../core/theme/app_theme.dart';
import '../core/routes/app_routes.dart';

class UniExamApp extends StatelessWidget {
  const UniExamApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'UNI Exam',
    theme: AppTheme.light,
    initialRoute: AppRoutes.login,
    routes: AppRoutes.routes,
  );
}
