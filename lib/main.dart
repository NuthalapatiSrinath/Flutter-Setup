import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/notification_provider.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/forgot_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/schedule_jobs_screen.dart';
import 'screens/payments_screen.dart';
import 'screens/onewash_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NotificationProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BCWCustomerApp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        WidgetBuilder builder;
        switch (settings.name) {
          case '/splash':
            builder = (context) => SplashScreen();
            break;
          case '/login':
            builder = (context) => LoginScreen();
            break;
          case '/forgot':
            builder = (context) => ForgotScreen();
            break;
          case '/dashboard':
            builder = (context) => DashboardScreen();
            break;
          case '/scheduleJobs':
            builder = (context) => ScheduleJobsScreen();
            break;
          case '/payments':
            builder = (context) => PaymentsScreen();
            break;
          case '/onewash':
            builder = (context) => OneWashScreen();
            break;
          case '/history':
            builder = (context) => HistoryScreen();
            break;
          case '/profile':
            builder = (context) => ProfileScreen();
            break;
          default:
            builder = (context) => LoginScreen();
        }
        return MaterialPageRoute(builder: builder, settings: settings);
      },
    );
  }
}
