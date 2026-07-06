import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/search_screen_controller.dart';

class SearchScreenView extends GetView<SearchScreenController> {
  const SearchScreenView({super.key});

  static const Color _primary = Color(0xFF0057B8);
  static const Color _primaryLight = Color(0xFFE8F1FB);
  static const Color _accent = Color(0xFF00A3E0);
  static const Color _bg = Color(0xFFF4F7FC);
  static const Color _cardBg = Colors.white;
  static const Color _textDark = Color(0xFF1A1D23);
  static const Color _textMid = Color(0xFF5A6175);
  static const Color _textLight = Color(0xFF9BA3B5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Column(
        children: [
          _buildHeader(context),
          _buildCategoryChips(),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // HEADER
  // ──────────────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primary, _accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Search',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSearchField(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, color: _primary, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.onSearchChanged,
              style: const TextStyle(
                color: _textDark,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search bulletins, contacts, docs…',
                hintStyle: TextStyle(color: _textLight, fontSize: 14),
              ),
            ),
          ),
          Obx(() => controller.query.value.isNotEmpty
              ? GestureDetector(
                  onTap: controller.clearSearch,
                  child: const Padding(
                    padding: EdgeInsets.only(right: 14),
                    child: Icon(Icons.close, color: _textMid, size: 20),
                  ),
                )
              : const SizedBox(width: 14)),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // CATEGORY CHIPS
  // ──────────────────────────────────────────────────────────────────────────

  Widget _buildCategoryChips() {
    final cats = [
      (SearchCategory.all, 'All', Icons.apps_rounded),
      (SearchCategory.bulletins, 'Bulletins', Icons.campaign_outlined),
      (SearchCategory.contacts, 'Contacts', Icons.contacts_outlined),
      (SearchCategory.methodStatements, 'Methods', Icons.description_outlined),
      (SearchCategory.policies, 'Policies', Icons.policy_outlined),
      (SearchCategory.coshh, 'COSHH', Icons.science_outlined),
      (SearchCategory.incidents, 'Incidents', Icons.warning_amber_outlined),
    ];

    return SizedBox(
      height: 54,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final (cat, label, icon) = cats[i];
          return Obx(() {
            final selected = controller.selectedCategory.value == cat;
            return GestureDetector(
              onTap: () => controller.onCategoryChanged(cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: selected ? _primary : _cardBg,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: selected
                          ? _primary.withValues(alpha: 0.3)
                          : Colors.black.withValues(alpha: 0.06),
                      blurRadius: selected ? 8 : 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(icon,
                        size: 15,
                        color: selected ? Colors.white : _textMid),
                    const SizedBox(width: 5),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : _textMid,
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // RESULTS
  // ──────────────────────────────────────────────────────────────────────────

  Widget _buildResults() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: _primary, strokeWidth: 2.5),
        );
      }

      if (controller.query.value.isEmpty) {
        return _buildEmptyPrompt(
          icon: Icons.search,
          title: 'Start searching',
          subtitle: 'Type to search across bulletins, contacts, documents & incidents',
        );
      }

      if (controller.totalResults == 0) {
        return _buildEmptyPrompt(
          icon: Icons.sentiment_dissatisfied_outlined,
          title: 'No results found',
          subtitle: 'Try a different keyword or category',
        );
      }

      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          // Bulletins
          if (controller.bulletins.isNotEmpty)
            _buildSection(
              title: 'Bulletins',
              icon: Icons.campaign_outlined,
              count: controller.bulletins.length,
              child: Column(
                children: controller.bulletins
                    .map((b) => _BulletinTile(bulletin: b))
                    .toList(),
              ),
            ),

          // Contacts
          if (controller.contacts.isNotEmpty)
            _buildSection(
              title: 'Contacts',
              icon: Icons.contacts_outlined,
              count: controller.contacts.length,
              child: Column(
                children: controller.contacts
                    .map((c) => _ContactTile(contact: c))
                    .toList(),
              ),
            ),

          // Method Statements
          if (controller.methodStatements.isNotEmpty)
            _buildSection(
              title: 'Method Statements',
              icon: Icons.description_outlined,
              count: controller.methodStatements.length,
              child: Column(
                children: controller.methodStatements
                    .map((d) => _DocumentTile(doc: d))
                    .toList(),
              ),
            ),

          // Policies
          if (controller.policies.isNotEmpty)
            _buildSection(
              title: 'Policies',
              icon: Icons.policy_outlined,
              count: controller.policies.length,
              child: Column(
                children: controller.policies
                    .map((d) => _DocumentTile(doc: d))
                    .toList(),
              ),
            ),

          // COSHH
          if (controller.coshh.isNotEmpty)
            _buildSection(
              title: 'COSHH Documents',
              icon: Icons.science_outlined,
              count: controller.coshh.length,
              child: Column(
                children: controller.coshh
                    .map((d) => _DocumentTile(doc: d))
                    .toList(),
              ),
            ),

          // Incidents
          if (controller.incidents.isNotEmpty)
            _buildSection(
              title: 'Incidents',
              icon: Icons.warning_amber_outlined,
              count: controller.incidents.length,
              child: Column(
                children: controller.incidents
                    .map((i) => _IncidentTile(incident: i))
                    .toList(),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required int count,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: _primaryLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 16, color: _primary),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: _textDark,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }

  Widget _buildEmptyPrompt({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _primaryLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: _primary),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: _textMid),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TILE WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _BulletinTile extends StatelessWidget {
  final dynamic bulletin;
  const _BulletinTile({required this.bulletin});

  static const Color _primary = Color(0xFF0057B8);
  static const Color _textDark = Color(0xFF1A1D23);
  static const Color _textMid = Color(0xFF5A6175);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F1FB),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.campaign_outlined, color: _primary, size: 22),
        ),
        title: Text(
          bulletin.title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          bulletin.ref,
          style: const TextStyle(fontSize: 12, color: _textMid),
        ),
        trailing: bulletin.isRead
            ? const Icon(Icons.check_circle, color: Colors.green, size: 18)
            : const Icon(Icons.radio_button_unchecked,
                color: Color(0xFF9BA3B5), size: 18),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final dynamic contact;
  const _ContactTile({required this.contact});

  static const Color _primary = Color(0xFF0057B8);
  static const Color _textDark = Color(0xFF1A1D23);
  static const Color _textMid = Color(0xFF5A6175);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF0057B8),
          radius: 22,
          child: Text(
            contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
        title: Text(
          contact.name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
        ),
        subtitle: Text(
          contact.phone,
          style: const TextStyle(fontSize: 12, color: _textMid),
        ),
        trailing: GestureDetector(
          onTap: () async {
            final uri = Uri(scheme: 'tel', path: contact.phone);
            if (await canLaunchUrl(uri)) launchUrl(uri);
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F1FB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.phone, color: _primary, size: 18),
          ),
        ),
      ),
    );
  }
}

class _DocumentTile extends StatelessWidget {
  final dynamic doc;
  const _DocumentTile({required this.doc});

  static const Color _primary = Color(0xFF0057B8);
  static const Color _textDark = Color(0xFF1A1D23);
  static const Color _textMid = Color(0xFF5A6175);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3E0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.picture_as_pdf, color: Color(0xFFE65100), size: 22),
        ),
        title: Text(
          doc.title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${doc.reference} • v${doc.version}',
          style: const TextStyle(fontSize: 12, color: _textMid),
        ),
        trailing: GestureDetector(
          onTap: () async {
            final url = doc.downloadUrl as String;
            if (url.isNotEmpty) {
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) launchUrl(uri);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F1FB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.download_outlined, color: _primary, size: 18),
          ),
        ),
      ),
    );
  }
}

class _IncidentTile extends StatelessWidget {
  final dynamic incident;
  const _IncidentTile({required this.incident});

  static const Color _textDark = Color(0xFF1A1D23);
  static const Color _textMid = Color(0xFF5A6175);

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return const Color(0xFFE53935);
      case 'closed':
        return const Color(0xFF43A047);
      default:
        return const Color(0xFF9BA3B5);
    }
  }

  Color _typeColor(String type) {
    switch (type.toLowerCase()) {
      case 'accident':
        return const Color(0xFFE53935);
      case 'near miss':
        return const Color(0xFFFB8C00);
      case 'incident':
        return const Color(0xFF1E88E5);
      default:
        return const Color(0xFF8E24AA);
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(incident.status);
    final typeColor = _typeColor(incident.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: typeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    incident.type,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: typeColor,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    incident.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              incident.location,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _textDark,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.person_outline, size: 13, color: _textMid),
                const SizedBox(width: 4),
                Text(
                  incident.operativesname,
                  style: const TextStyle(fontSize: 12, color: _textMid),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.calendar_today_outlined, size: 13, color: _textMid),
                const SizedBox(width: 4),
                Text(
                  incident.arrivalDatetime.length >= 10
                      ? incident.arrivalDatetime.substring(0, 10)
                      : incident.arrivalDatetime,
                  style: const TextStyle(fontSize: 12, color: _textMid),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
