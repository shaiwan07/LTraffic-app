import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class ProjectMenuItemModel {
  final String title;
  final String iconAsset;
  final int? badgeCount; // null = no badge (e.g. "Add Civils Job")
  final bool isAddAction; // first item special styling

  const ProjectMenuItemModel({
    required this.title,
    required this.iconAsset,
    this.badgeCount,
    this.isAddAction = false,
  });
}

class LTrafficProjectWildanetController extends GetxController {
  final List<ProjectMenuItemModel> menuItems = const [
    ProjectMenuItemModel(
      title: 'Add Civils Job',
      iconAsset: 'assets/icons/ic_add_civils_job.png',
      badgeCount: null,
      isAddAction: true,
    ),
    ProjectMenuItemModel(
      title: 'LTraffic Project Wildanet',
      iconAsset: 'assets/icons/ic_project_wildanet.png',
      badgeCount: 2,
    ),
    ProjectMenuItemModel(
      title: 'Work Records Pending',
      iconAsset: 'assets/icons/ic_work_records.png',
      badgeCount: 10,
    ),
    ProjectMenuItemModel(
      title: 'Live Site Inspections',
      iconAsset: 'assets/icons/ic_site_inspections.png',
      badgeCount: 5,
    ),
    ProjectMenuItemModel(
      title: 'Live Risk Assessments',
      iconAsset: 'assets/icons/ic_risk_assessments.png',
      badgeCount: 7,
    ),
    ProjectMenuItemModel(
      title: 'Equipment / Plant PUWER Register',
      iconAsset: 'assets/icons/ic_equipment_plant.png',
      badgeCount: 2,
    ),
    ProjectMenuItemModel(
      title: 'Completed Clegg Testing Results',
      iconAsset: 'assets/icons/ic_clegg_testing.png',
      badgeCount: 50,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void onMenuItemTap(ProjectMenuItemModel item) {
    switch (item.title) {
      case 'Add Civils Job':
        Get.toNamed(Routes.ADD_CIVILS_JOB);
        break;

      case 'LTraffic Project Wildanet':
       // Get.toNamed(Routes.projectWildanet);
        break;

      case 'Work Records Pending':
        // Get.toNamed(Routes.workRecordsPending);
        break;

      case 'Live Site Inspections':
       // Get.toNamed(Routes.siteInspections);
        break;

      case 'Live Risk Assessments':
       // Get.toNamed(Routes.riskAssessments);
        break;

      case 'Equipment / Plant PUWER Register':
      //  Get.toNamed(Routes.equipmentPlant);
        break;

      case 'Completed Clegg Testing Results':
      //  Get.toNamed(Routes.cleggTesting);
        break;

      default:
      //  Get.toNamed(Routes.home);
    }
  }
}
