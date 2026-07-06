import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:country_code_picker/country_code_picker.dart';
import '../../../common/colors.dart';
import '../controllers/account_profile_controller.dart';


class AccountProfileView extends GetView<AccountProfileController> {
  const AccountProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.chevron_left,
                color: headingBlack, size: 24),
          ),
        ),
        title: Text(
          'Account Profile',
          style: TextStyle(
            color: headingBlack,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 24),

                  // ── Avatar ────────────────────────────────────────────
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Obx(() {
                          return Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0xFFE5E7EB),
                              image: controller.profileImage.value != null
                                  ? DecorationImage(
                                image: FileImage(
                                    controller.profileImage.value!),
                                fit: BoxFit.cover,
                              )
                                  : const DecorationImage(
                                image: NetworkImage(
                                  'https://randomuser.me/api/portraits/men/45.jpg',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }),
                        Positioned(
                          bottom: -8,
                          right: -8,
                          child: GestureDetector(
                            onTap: controller.pickImage,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: const BoxDecoration(
                                color: primaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ── First Name ────────────────────────────────────────
                  _buildTextField(
                    label: 'First Name',
                    controller: controller.firstNameController,
                  ),
                  const SizedBox(height: 16),

                  // ── Last Name ─────────────────────────────────────────
                  _buildTextField(
                    label: 'Last Name',
                    controller: controller.lastNameController,
                  ),
                  const SizedBox(height: 16),

                  // ── Email ─────────────────────────────────────────────
                  _buildTextField(
                    label: 'Email',
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  // ── Phone Number ──────────────────────────────────────
                  _buildPhoneField(),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // ── Update Button ─────────────────────────────────────────────
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: controller.updateProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Update',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 40,)
        ],
      ),
    );
  }

  // ── Reusable text field ────────────────────────────────────────────────────
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: greyColor,
          fontSize: 13,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: textFieldBorderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 1.5),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  // ── Phone field with CountryCodePicker ────────────────────────────────────
  Widget _buildPhoneField() {
    return TextFormField(
      controller: controller.phoneController,
      keyboardType: TextInputType.phone,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: 'Phone Number',
        labelStyle: const TextStyle(
          color: greyColor,
          fontSize: 13,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: textFieldBorderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 1.5),
        ),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonWidgets.countryCodePicker(
              onChanged: (code) {
                controller.selectedCountryCode.value =
                    code.dialCode ?? '+1';
              },
              initialSelection: 'US',
            ),
            Container(
              width: 1,
              height: 24,
              color: textFieldBorderColor,
              margin: const EdgeInsets.symmetric(horizontal: 4),
            ),
          ],
        ),
      ),
    );
  }
}

// ── CommonWidgets (referenced from your existing code) ────────────────────────
class CommonWidgets {
  static Widget countryCodePicker({
    ValueChanged<CountryCode>? onChanged,
    String? initialSelection,
  }) {
    return CountryCodePicker(
      boxDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: primaryColor,
          width: 0.8,
        ),
      ),
      searchDecoration: InputDecoration(
        contentPadding: EdgeInsets.zero,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(width: 0.8, color: primaryColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(width: 0.8, color: primaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(width: 0.8, color: primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
          const BorderSide(width: 0.8, color: textFieldBorderColor),
        ),
      ),
      padding: EdgeInsets.zero,
      showFlagMain: true,
      onChanged: onChanged,
      initialSelection: initialSelection ?? 'US',
      showCountryOnly: false,
      showDropDownButton: true,
      showOnlyCountryWhenClosed: false,
      alignLeft: false,
      textStyle: const TextStyle(
        fontSize: 14,
        color: headingBlack,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}