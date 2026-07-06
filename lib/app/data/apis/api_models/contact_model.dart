class ContactsResponseModel {
  final bool success;
  final List<ContactModel> data;

  ContactsResponseModel({required this.success, required this.data});

  factory ContactsResponseModel.fromJson(Map<String, dynamic> json) =>
      ContactsResponseModel(
        success: json['success'] ?? false,
        data: (json['data'] as List<dynamic>?)
                ?.map((e) => ContactModel.fromJson(e))
                .toList() ??
            [],
      );
}

class ContactModel {
  final int id;
  final String name;
  final String phone;
  final String email;
  final String company;

  ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.company,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    phone: json['phone'] ?? '',
    email: json['email'] ?? '',
    company: json['company'] ?? '',
  );
}
