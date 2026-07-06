import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/bulletin_model.dart';
import '../../../data/apis/api_models/contact_model.dart';
import '../../../data/apis/api_models/document_model.dart';
import '../../../data/apis/api_models/incident_model.dart';

enum SearchCategory { all, bulletins, contacts, methodStatements, policies, coshh, incidents }

class SearchScreenController extends GetxController {
  final searchController = TextEditingController();
  final selectedCategory = SearchCategory.all.obs;
  final isLoading = false.obs;
  final query = ''.obs;

  // ─── Result lists ─────────────────────────────────────────────────────────
  final bulletins = <BulletinModel>[].obs;
  final contacts = <ContactModel>[].obs;
  final methodStatements = <DocumentModel>[].obs;
  final policies = <DocumentModel>[].obs;
  final coshh = <DocumentModel>[].obs;
  final incidents = <IncidentModel>[].obs;

  // ─── Total count across all categories ───────────────────────────────────
  int get totalResults =>
      bulletins.length +
      contacts.length +
      methodStatements.length +
      policies.length +
      coshh.length +
      incidents.length;

  @override
  void onInit() {
    super.onInit();
    // Debounce search so we don't fire on every keystroke
    debounce(
      query,
      (_) => _fetchAll(),
      time: const Duration(milliseconds: 500),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void onSearchChanged(String value) {
    query.value = value.trim();
  }

  void onCategoryChanged(SearchCategory cat) {
    selectedCategory.value = cat;
    if (query.value.isNotEmpty) _fetchAll();
  }

  void clearSearch() {
    searchController.clear();
    query.value = '';
    _clearResults();
  }

  void _clearResults() {
    bulletins.clear();
    contacts.clear();
    methodStatements.clear();
    policies.clear();
    coshh.clear();
    incidents.clear();
  }

  Future<void> _fetchAll() async {
    if (query.value.isEmpty) {
      _clearResults();
      return;
    }
    isLoading.value = true;
    _clearResults();

    final cat = selectedCategory.value;

    await Future.wait([
      if (cat == SearchCategory.all || cat == SearchCategory.bulletins)
        _fetchBulletins(),
      if (cat == SearchCategory.all || cat == SearchCategory.contacts)
        _fetchContacts(),
      if (cat == SearchCategory.all || cat == SearchCategory.methodStatements)
        _fetchMethodStatements(),
      if (cat == SearchCategory.all || cat == SearchCategory.policies)
        _fetchPolicies(),
      if (cat == SearchCategory.all || cat == SearchCategory.coshh)
        _fetchCoshh(),
      if (cat == SearchCategory.all || cat == SearchCategory.incidents)
        _fetchIncidents(),
    ]);

    isLoading.value = false;
  }

  Future<void> _fetchBulletins() async {
    final result = await ApiMethods.getBulletins();
    if (result != null) {
      bulletins.value = result.data
          .where((b) =>
              b.title.toLowerCase().contains(query.value.toLowerCase()) ||
              b.ref.toLowerCase().contains(query.value.toLowerCase()))
          .toList();
    }
  }

  Future<void> _fetchContacts() async {
    final result = await ApiMethods.getContacts(search: query.value);
    if (result != null) contacts.value = result.data;
  }

  Future<void> _fetchMethodStatements() async {
    final result = await ApiMethods.getMethodStatements(search: query.value);
    if (result != null) methodStatements.value = result.data;
  }

  Future<void> _fetchPolicies() async {
    final result = await ApiMethods.getPolicies(search: query.value);
    if (result != null) policies.value = result.data;
  }

  Future<void> _fetchCoshh() async {
    final result = await ApiMethods.getCoshh(search: query.value);
    if (result != null) coshh.value = result.data;
  }

  Future<void> _fetchIncidents() async {
    final result = await ApiMethods.getIncidents(search: query.value);
    if (result != null) incidents.value = result.data;
  }
}
