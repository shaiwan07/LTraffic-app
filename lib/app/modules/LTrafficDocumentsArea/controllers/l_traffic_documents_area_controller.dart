import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class DocumentAreaItem {
  final String title;
  final String iconAsset;

  const DocumentAreaItem({
    required this.title,
    required this.iconAsset,
  });
}

class LTrafficDocumentsAreaController extends GetxController {
  final List<DocumentAreaItem> items = const [
    DocumentAreaItem(
      title: 'Policies',
      iconAsset: 'assets/icons/ic_policies.png',
    ),
    DocumentAreaItem(
      title: 'Method Statements',
      iconAsset: 'assets/icons/ic_method_statements.png',
    ),
    DocumentAreaItem(
      title: 'Processes',
      iconAsset: 'assets/icons/ic_processes.png',
    ),
    DocumentAreaItem(
      title: 'CoSHH',
      iconAsset: 'assets/icons/ic_coshh.png',
    ),
    DocumentAreaItem(
      title: 'Bulletins',
      iconAsset: 'assets/icons/ic_bulletins.png',
    ),
  ];

  void onItemTap(DocumentAreaItem item) {
    switch (item.title) {
      case 'Policies':
        Get.toNamed(Routes.POLICY_DOCUMENTS);
        break;

      case 'Method Statements':
        Get.toNamed(Routes.METHOD_STATEMENT_DOCUMENTS);
        break;

      case 'Processes':
        Get.toNamed(Routes.PROCESS_DOCUMENTS);
        break;

      case 'CoSHH':
        Get.toNamed(Routes.CO_S_H_H_DOCUMENTS);
        break;

      case 'Bulletins':
        Get.toNamed(Routes.L_TRAFFIC_BULLETINS);
        break;

      default:
        Get.toNamed(Routes.POLICY_DOCUMENTS);
    }
  }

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
}