import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'routes.dart';
import 'screens/login_page.dart';
import 'screens/dashboard_page.dart';
import 'screens/notifications_page.dart';
import 'screens/leads_page.dart';
import 'screens/lead_details_page.dart';
import 'screens/change_status_page.dart';
import 'screens/add_note_page.dart';
import 'screens/create_lead_page.dart';
import 'screens/follow_up_page.dart';
import 'screens/search_expanded_page.dart';
import 'screens/payment_completed_page.dart';
import 'screens/sale_closed_page.dart';
import 'screens/privacy_page.dart';
import 'screens/change_password_page.dart';

void main() {
  runApp(const InmakesApp());
}

class InmakesApp extends StatelessWidget {
  const InmakesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inmakes Learning Hub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: Routes.login,
      routes: {
        Routes.login: (_) => const LoginPage(),
        Routes.dashboard: (_) => const DashboardPage(),
        Routes.notifications: (_) => const NotificationsPage(),
        Routes.leads: (_) => const LeadsPage(),
        Routes.leadDetails: (_) => const LeadDetailsPage(),
        Routes.changeStatus: (_) => const ChangeStatusPage(),
        Routes.addNote: (_) => const AddNotePage(),
        Routes.createLead: (_) => const CreateLeadPage(),
        Routes.followUp: (_) => const FollowUpPage(),
        Routes.searchExpanded: (_) => const SearchExpandedPage(),
        Routes.paymentCompleted: (_) => const PaymentCompletedPage(),
        Routes.saleClosed: (_) => const SaleClosedPage(),
        Routes.privacy: (_) => const PrivacyPage(),
        Routes.changePassword: (_) => const ChangePasswordPage(),
      },
    );
  }
}
