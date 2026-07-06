class BulletinsResponseModel {
  final bool success;
  final List<BulletinModel> data;

  BulletinsResponseModel({required this.success, required this.data});

  factory BulletinsResponseModel.fromJson(Map<String, dynamic> json) =>
      BulletinsResponseModel(
        success: json['success'] ?? false,
        data: (json['data'] as List<dynamic>?)
                ?.map((e) => BulletinModel.fromJson(e))
                .toList() ??
            [],
      );
}

class BulletinDetailResponseModel {
  final bool success;
  final BulletinModel? data;

  BulletinDetailResponseModel({required this.success, this.data});

  factory BulletinDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      BulletinDetailResponseModel(
        success: json['success'] ?? false,
        data: json['data'] != null
            ? BulletinModel.fromJson(json['data'])
            : null,
      );
}

class BulletinModel {
  final int id;
  final String image;
  final String title;
  final String ref;
  final String description;
  final String arrivalDatetime;
  final String download;
  final String newStatus;
  final String readby;
  final String imageUrl;
  final String downloadUrl;
  final bool isRead;

  BulletinModel({
    required this.id,
    required this.image,
    required this.title,
    required this.ref,
    required this.description,
    required this.arrivalDatetime,
    required this.download,
    required this.newStatus,
    required this.readby,
    required this.imageUrl,
    required this.downloadUrl,
    required this.isRead,
  });

  factory BulletinModel.fromJson(Map<String, dynamic> json) => BulletinModel(
    id: json['id'] ?? 0,
    image: json['image'] ?? '',
    title: json['title'] ?? '',
    ref: json['ref'] ?? '',
    description: json['description'] ?? '',
    arrivalDatetime: json['arrival_datetime'] ?? '',
    download: json['download'] ?? '',
    newStatus: json['new']?.toString() ?? '0',
    readby: json['readby'] ?? '',
    imageUrl: json['image_url'] ?? '',
    downloadUrl: json['download_url'] ?? '',
    isRead: json['is_read'] ?? false,
  );
}

class AcknowledgeResponseModel {
  final bool success;
  final String message;

  AcknowledgeResponseModel({required this.success, required this.message});

  factory AcknowledgeResponseModel.fromJson(Map<String, dynamic> json) =>
      AcknowledgeResponseModel(
        success: json['success'] ?? false,
        message: json['message'] ?? '',
      );
}
