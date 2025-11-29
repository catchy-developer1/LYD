import 'package:get/get.dart';
import 'package:locate_your_dentist/modules/auth/register_page/register_page.dart';
import 'package:locate_your_dentist/modules/dashboard/dental_clinic_dashboard.dart';
import 'package:locate_your_dentist/modules/dashboard/jobseekers_dashboard.dart';
import 'package:locate_your_dentist/modules/dashboard/patient_dashboard.dart';
import 'package:locate_your_dentist/modules/dashboard/superAdmin.dart';
import 'package:locate_your_dentist/modules/dashboard/userType_list.dart';
import 'package:locate_your_dentist/modules/job_pages/create_job_admin.dart';
import 'package:locate_your_dentist/modules/job_pages/view_job_webinar_posts.dart';
import 'package:locate_your_dentist/modules/job_pages/view_webinar_page.dart';
import 'package:locate_your_dentist/modules/landing_page/onboard_page.dart';
import 'package:locate_your_dentist/modules/notification_page/view_notifications.dart';
import 'package:locate_your_dentist/modules/plans/view_plan.dart';
import 'package:locate_your_dentist/modules/privacy_policy_texteditor/manual_texteditor_privacyPolicy.dart';
import 'package:locate_your_dentist/modules/product_services/add-products.dart';
import 'package:locate_your_dentist/modules/product_services/view_product_services.dart';
import 'package:locate_your_dentist/modules/profiles/about_us_page.dart';
import 'package:locate_your_dentist/modules/profiles/clinic_edit_profile.dart';
import 'package:locate_your_dentist/modules/profiles/clinic_profile.dart';
import 'package:locate_your_dentist/modules/profiles/contact_form.dart';
import 'package:locate_your_dentist/modules/profiles/filter-resultPage.dart';
import 'package:locate_your_dentist/modules/profiles/filter_page.dart';
import 'package:locate_your_dentist/modules/profiles/job_detail_viewPage.dart';
import 'package:locate_your_dentist/modules/profiles/jobseeker_edit_profile.dart';
import 'package:locate_your_dentist/modules/profiles/jobseeker_filter_page.dart';
import 'package:locate_your_dentist/modules/profiles/jobseeker_viewprofile.dart';
import 'package:locate_your_dentist/modules/profiles/lab_shop_profile.dart';
import 'package:locate_your_dentist/modules/profiles/setting_page.dart';
import 'package:locate_your_dentist/modules/profiles/view_image.dart';
import 'package:locate_your_dentist/modules/splash_screen/splash_screen.dart';
import 'package:locate_your_dentist/routes/app_pages.dart';
import '../modules/auth/login_screen/login_screen.dart';
import '../modules/plans/create_plan.dart';
import '../modules/profiles/clinic_web_view.dart';

class AppPages {
  static final List<GetPage> page = [
  GetPage(
      name: AppRoutes.splashScreen,
      page:()=>SplashScreen()
    ),
    GetPage(
    name: AppRoutes.loginPage,
    page: () => const LoginPage(),
     ),
    GetPage(
      name: AppRoutes.registerPage,
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.patientDashboard,
      page: () => const PatientDashboard(),
    ),
    GetPage(
      name: AppRoutes.clinicProfilePage,
      page: () => const ClinicProfile(),
    ),
    GetPage(
      name: AppRoutes.webViewProfilePage,
      page: () => const ClinicWeb(),
    ),
    GetPage(
        name: AppRoutes.clinicEditProfile,
        page:()=> const ClinicEditProfile()),
    GetPage(
        name: AppRoutes.settingPage,
        page:()=>  SettingsPage()
    ),
    GetPage(
        name: AppRoutes.labProfilePage,
        page:()=> const LabProfile()
    ),
    GetPage(
        name: AppRoutes.labContactForm,
        page: ()=> const ContactForm()
    ),
    GetPage(
        name: AppRoutes.viewImagePage,
        page: ()=> const ViewImage()
    ),
    GetPage(
        name: AppRoutes.viewPlanPage,
        page:()=> const ViewPlan()
    ),
    GetPage(
        name: AppRoutes.createPlanPage,
        page: ()=>const CreatePlan()
    ),
    GetPage(
        name: AppRoutes.addProfileDetailsPage,
        page: ()=>const AddProduct()
    ),
    GetPage(
        name: AppRoutes.viewServiceList,
        page: ()=>const ViewListServices()
    ),
    // GetPage(
    //     name: AppRoutes.addProfileDetailsPage,
    //     page: ()=>const FilterPage()
    // ),
    GetPage(
        name: AppRoutes.notificationPage,
        page: ()=> const ViewNotification()
    ),
    GetPage(
        name: AppRoutes.filterResultPage,
        page:   ()=> const FilterResultPage()
    ),
    GetPage(
        name: AppRoutes.onBoardScreen,
        page:   ()=> const OnBoardPage()
    ),
    GetPage(
        name: AppRoutes.superAdminDashboard,
        page: ()=> const SuperAdminDashboardPage()
    ),
    GetPage(
        name: AppRoutes.userTypeListPage,
        page:()=> const userTypeList()
    ),
    GetPage(
        name: AppRoutes.dentalClinicDashboard,
        page: ()=> const DentalClinicDashboard()
    ),
    GetPage(
        name: AppRoutes.jobSeekerDashboard,
        page: ()=> const JobSeekerDashboard()
    ),
    GetPage(
        name: AppRoutes.jobViewProfilePage,
        page: ()=> const ViewJobPage()
    ),
    GetPage(
        name: AppRoutes.jobSeekerViewProfilePage,
        page: ()=> const JobSeekerProfilePage()
    ),
    GetPage(
        name: AppRoutes.filterPageJobSeekersPage,
        page: ()=> const JobSeekerFilter()
    ),
    GetPage(
        name: AppRoutes.aboutUsPage,
        page: ()=> const AboutUsPage()
    ),
    GetPage(
        name: AppRoutes.createJobAdminPage,
        page: ()=> const CreateJobPost()
    ),
    GetPage(
        name: AppRoutes.jobSeekerEditProfilePage,
        page: ()=> const EditProfilePage()
    ),
    GetPage(
        name: AppRoutes.viewJobWebinarPage,
        page: ()=> const ViewJobWebinar()
    ),
    GetPage(
        name: AppRoutes.viewWebinarPage,
        page: ()=>  WebinarViewPage()
    )
  ];
}