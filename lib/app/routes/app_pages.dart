import 'package:get/get.dart';

import '../modules/AccountProfile/bindings/account_profile_binding.dart';
import '../modules/AccountProfile/views/account_profile_view.dart';
import '../modules/AddCivilsJob/bindings/add_civils_job_binding.dart';
import '../modules/AddCivilsJob/views/add_civils_job_view.dart';
import '../modules/AddTimesheet/bindings/add_timesheet_binding.dart';
import '../modules/AddTimesheet/views/add_timesheet_view.dart';
import '../modules/AddVehicle/bindings/add_vehicle_binding.dart';
import '../modules/AddVehicle/views/add_vehicle_view.dart';
import '../modules/CoSHHDocuments/bindings/co_s_h_h_documents_binding.dart';
import '../modules/CoSHHDocuments/views/co_s_h_h_documents_view.dart';
import '../modules/CompletedVehicleChecks/bindings/completed_vehicle_checks_binding.dart';
import '../modules/CompletedVehicleChecks/views/completed_vehicle_checks_view.dart';
import '../modules/EmployeeTimesheet/bindings/employee_timesheet_binding.dart';
import '../modules/EmployeeTimesheet/views/employee_timesheet_view.dart';
import '../modules/LTrafficBulletins/bindings/l_traffic_bulletins_binding.dart';
import '../modules/LTrafficBulletins/views/l_traffic_bulletins_view.dart';
import '../modules/LTrafficContacts/bindings/l_traffic_contacts_binding.dart';
import '../modules/LTrafficContacts/views/l_traffic_contacts_view.dart';
import '../modules/LTrafficDocumentsArea/bindings/l_traffic_documents_area_binding.dart';
import '../modules/LTrafficDocumentsArea/views/l_traffic_documents_area_view.dart';
import '../modules/LTrafficProjectWildanet/bindings/l_traffic_project_wildanet_binding.dart';
import '../modules/LTrafficProjectWildanet/views/l_traffic_project_wildanet_view.dart';
import '../modules/LoginScreen/bindings/login_screen_binding.dart';
import '../modules/LoginScreen/views/login_screen_view.dart';
import '../modules/MethodStatementDocuments/bindings/method_statement_documents_binding.dart';
import '../modules/MethodStatementDocuments/views/method_statement_documents_view.dart';
import '../modules/MyAccount/bindings/my_account_binding.dart';
import '../modules/MyAccount/views/my_account_view.dart';
import '../modules/NavBarScree/bindings/nav_bar_scree_binding.dart';
import '../modules/NavBarScree/views/nav_bar_scree_view.dart';
import '../modules/PolicyDocuments/bindings/policy_documents_binding.dart';
import '../modules/PolicyDocuments/views/policy_documents_view.dart';
import '../modules/ProcessDocuments/bindings/process_documents_binding.dart';
import '../modules/ProcessDocuments/views/process_documents_view.dart';
import '../modules/ReportIncident/bindings/report_incident_binding.dart';
import '../modules/ReportIncident/views/report_incident_view.dart';
import '../modules/SafetyProtocol/bindings/safety_protocol_binding.dart';
import '../modules/SafetyProtocol/views/safety_protocol_view.dart';
import '../modules/SplashScreen/bindings/splash_screen_binding.dart';
import '../modules/SplashScreen/views/splash_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/welcome_screen/bindings/welcome_screen_binding.dart';
import '../modules/welcome_screen/views/welcome_screen_view.dart';
import '../modules/SearchScreen/bindings/search_screen_binding.dart';
import '../modules/SearchScreen/views/search_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME_SCREEN,
      page: () => const WelcomeScreenView(),
      binding: WelcomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.NAV_BAR_SCREE,
      page: () => const NavBarScreeView(),
      binding: NavBarScreeBinding(),
    ),
    GetPage(
      name: _Paths.SAFETY_PROTOCOL,
      page: () => const SafetyProtocolView(),
      binding: SafetyProtocolBinding(),
    ),
    GetPage(
      name: _Paths.REPORT_INCIDENT,
      page: () => const ReportIncidentView(),
      binding: ReportIncidentBinding(),
    ),
    GetPage(
      name: _Paths.COMPLETED_VEHICLE_CHECKS,
      page: () => const CompletedVehicleChecksView(),
      binding: CompletedVehicleChecksBinding(),
    ),
    GetPage(
      name: _Paths.ADD_VEHICLE,
      page: () => const AddVehicleScreen(),
      binding: AddVehicleBinding(),
    ),
    GetPage(
      name: _Paths.EMPLOYEE_TIMESHEET,
      page: () => const EmployeeTimesheetScreen(),
      binding: EmployeeTimesheetBinding(),
    ),
    GetPage(
      name: _Paths.L_TRAFFIC_DOCUMENTS_AREA,
      page: () => const LTrafficDocumentsAreaView(),
      binding: LTrafficDocumentsAreaBinding(),
    ),
    GetPage(
      name: _Paths.ADD_TIMESHEET,
      page: () => const AddTimesheetScreen(),
      binding: AddTimesheetBinding(),
    ),
    GetPage(
      name: _Paths.METHOD_STATEMENT_DOCUMENTS,
      page: () => const MethodStatementDocumentsView(),
      binding: MethodStatementDocumentsBinding(),
    ),
    GetPage(
      name: _Paths.PROCESS_DOCUMENTS,
      page: () => const ProcessDocumentsView(),
      binding: ProcessDocumentsBinding(),
    ),
    GetPage(
      name: _Paths.CO_S_H_H_DOCUMENTS,
      page: () => const CoSHHDocumentsView(),
      binding: CoSHHDocumentsBinding(),
    ),
    GetPage(
      name: _Paths.L_TRAFFIC_BULLETINS,
      page: () => const LTrafficBulletinsView(),
      binding: LTrafficBulletinsBinding(),
    ),
    GetPage(
      name: _Paths.POLICY_DOCUMENTS,
      page: () => const PolicyDocumentsScreen(),
      binding: PolicyDocumentsBinding(),
    ),
    GetPage(
      name: _Paths.L_TRAFFIC_CONTACTS,
      page: () => const LTrafficContactsScreen(),
      binding: LTrafficContactsBinding(),
    ),
    GetPage(
      name: _Paths.L_TRAFFIC_PROJECT_WILDANET,
      page: () => const LTrafficProjectWildanetView(),
      binding: LTrafficProjectWildanetBinding(),
    ),
    GetPage(
      name: _Paths.ADD_CIVILS_JOB,
      page: () => const AddCivilsJobView(),
      binding: AddCivilsJobBinding(),
    ),
    GetPage(
      name: _Paths.MY_ACCOUNT,
      page: () => const MyAccountView(),
      binding: MyAccountBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_PROFILE,
      page: () => const AccountProfileView(),
      binding: AccountProfileBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_SCREEN,
      page: () => const SearchScreenView(),
      binding: SearchScreenBinding(),
    ),
  ];
}
