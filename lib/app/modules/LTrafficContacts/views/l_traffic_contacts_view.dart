import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/l_traffic_contacts_controller.dart';
class LTrafficContactsScreen extends StatelessWidget {
  const LTrafficContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(LTrafficContactsController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: primary3Color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  _buildSearchBar(ctrl),
                  const SizedBox(height: 12),
                  Expanded(child: _buildList(ctrl)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Blue header ───────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primary3Color.withOpacity(0.07),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: primary3Color,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.chevron_left,
                      color: headingBlack,
                      size: 26,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'LTraffic Contacts',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primary3Color,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Search bar ────────────────────────────────────────────────────────────
  Widget _buildSearchBar(LTrafficContactsController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: primary3Color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: textFieldBorderColor),
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Obx(
              () => TextField(
            controller: ctrl.searchCtrl,
            style: const TextStyle(color: headingBlack, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Search Here...',
              hintStyle: const TextStyle(color: greyColor, fontSize: 14),
              prefixIcon:
              const Icon(Icons.search, color: greyColor, size: 20),
              suffixIcon: ctrl.searchQuery.value.isNotEmpty
                  ? GestureDetector(
                onTap: ctrl.clearSearch,
                child: const Icon(Icons.close,
                    color: greyColor, size: 18),
              )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
    );
  }

  // ── List ──────────────────────────────────────────────────────────────────
  Widget _buildList(LTrafficContactsController ctrl) {
    return Obx(() {
      if (ctrl.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: primaryColor),
        );
      }

      final contacts = ctrl.filteredContacts;

      if (contacts.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off_outlined, color: greyColor, size: 56),
              const SizedBox(height: 14),
              const Text(
                'No contacts found',
                style: TextStyle(
                  color: subHeadingBlack,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        itemCount: contacts.length,
        physics: const BouncingScrollPhysics(),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => _contactCard(contacts[i]),
      );
    });
  }

  // ── Card ──────────────────────────────────────────────────────────────────
  Widget _contactCard(ContactModel contact) {
    return Container(
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: textFieldBorderColor),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Top row: avatar + name + employee ID ──────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Network avatar with rounded corners
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    contact.avatarUrl,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: greyColor,
                        size: 30,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Name + role
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        contact.name,
                        style: const TextStyle(
                          color: welcomeSubTex,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        contact.role,
                        style: const TextStyle(
                          color: subHeadingBlack,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                // Employee ID
                Text(
                  'Employee ID: ${contact.employeeId}',
                  style: const TextStyle(
                    color: welcomeSubTex,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          // Divider
          const Divider(height: 1, thickness: 1, color: textFieldBorderColor),

          // ── Detail rows ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              children: [
                _detailRow('Contact Number:', contact.contactNumber),
                const SizedBox(height: 8),
                _detailRow('Email Address:', contact.emailAddress),
                const SizedBox(height: 8),
                _detailRow('Work Location:', contact.workLocation),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(
              color: welcomeSubTex,
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: subHeadingBlack,
              fontSize: 13.5,
            ),
          ),
        ),
      ],
    );
  }
}
 