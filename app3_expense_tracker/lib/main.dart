import 'package:material_ui/material_ui.dart';

import 'data/sample_transactions.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const ExpenseApp());

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      // Pass [] instead to start with an empty list.
      home: HomeScreen(initialTransactions: sampleTransactions(DateTime.now())),
    );
  }
}