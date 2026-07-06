import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  MODEL
// ─────────────────────────────────────────────────────────────────────────────
class ContactModel {
  final int id;
  final String name;
  final String role;
  final String employeeId;
  final String contactNumber;
  final String emailAddress;
  final String workLocation;
  final String avatarUrl;

  const ContactModel({
    required this.id,
    required this.name,
    required this.role,
    required this.employeeId,
    required this.contactNumber,
    required this.emailAddress,
    required this.workLocation,
    required this.avatarUrl,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
//  CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────
class LTrafficContactsController extends GetxController {
  final searchCtrl = TextEditingController();
  final searchQuery = ''.obs;
  final isLoading = false.obs;

  final RxList<ContactModel> allContacts = <ContactModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
    searchCtrl.addListener(() => searchQuery.value = searchCtrl.text);
  }

  @override
  void onClose() {
    searchCtrl.dispose();
    super.onClose();
  }

  void _loadDummyData() {
    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      allContacts.assignAll([
        const ContactModel(
          id: 1,
          name: 'Anthony Louch',
          role: 'Director',
          employeeId: '250',
          contactNumber: '07979 120 992',
          emailAddress: 'al@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
        ),
        const ContactModel(
          id: 2,
          name: 'Ben Louch',
          role: 'Director',
          employeeId: '00002',
          contactNumber: '07730 689 710',
          emailAddress: 'bl@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/men/45.jpg',
        ),
        const ContactModel(
          id: 3,
          name: 'Daniel Louch',
          role: 'Ben Louch',
          employeeId: '00003',
          contactNumber: '07429 097 599',
          emailAddress: 'dl@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/men/52.jpg',
        ),
        const ContactModel(
          id: 4,
          name: 'Krzysztof Moleda',
          role: 'Director',
          employeeId: '00002',
          contactNumber: '07730 689 710',
          emailAddress: 'km@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
        ),
        const ContactModel(
          id: 5,
          name: 'Sarah Mitchell',
          role: 'Operations Manager',
          employeeId: '00005',
          contactNumber: '07812 345 678',
          emailAddress: 'sm@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
        ),
        const ContactModel(
          id: 6,
          name: 'James Turner',
          role: 'Site Supervisor',
          employeeId: '00006',
          contactNumber: '07923 456 789',
          emailAddress: 'jt@ltraffic.co.uk',
          workLocation: 'UK Based',
          avatarUrl: 'https://randomuser.me/api/portraits/men/78.jpg',
        ),
      ]);
      isLoading.value = false;
    });
  }

  List<ContactModel> get filteredContacts {
    final q = searchQuery.value.toLowerCase().trim();
    if (q.isEmpty) return allContacts;
    return allContacts.where((c) {
      return c.name.toLowerCase().contains(q) ||
          c.role.toLowerCase().contains(q) ||
          c.employeeId.toLowerCase().contains(q) ||
          c.contactNumber.toLowerCase().contains(q) ||
          c.emailAddress.toLowerCase().contains(q) ||
          c.workLocation.toLowerCase().contains(q);
    }).toList();
  }

  void clearSearch() {
    searchCtrl.clear();
    searchQuery.value = '';
  }
}
