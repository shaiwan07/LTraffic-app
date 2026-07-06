// ─── Shared document list model ────────────────────────────────────────────────

class DocumentsResponseModel {
  final bool success;
  final List<DocumentModel> data;

  DocumentsResponseModel({required this.success, required this.data});

  factory DocumentsResponseModel.fromJson(Map<String, dynamic> json) =>
      DocumentsResponseModel(
        success: json['success'] ?? false,
        data: (json['data'] as List<dynamic>?)
                ?.map((e) => DocumentModel.fromJson(e))
                .toList() ??
            [],
      );
}

class DocumentModel {
  final int id;
  final String reference;
  final String title;
  final String version;
  final String downloadUrl;
  final String? link; // only present in policy docs

  DocumentModel({
    required this.id,
    required this.reference,
    required this.title,
    required this.version,
    required this.downloadUrl,
    this.link,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) => DocumentModel(
    id: json['id'] ?? 0,
    reference: json['reference'] ?? '',
    title: json['title']?.toString().trim() ?? '',
    version: json['version']?.toString().trim() ?? '',
    downloadUrl: json['download_url'] ?? '',
    link: json['link'],
  );
}
