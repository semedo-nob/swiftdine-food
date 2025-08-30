enum UserRole { customer, kitchen, rider }

class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final UserRole role;
  final bool? isOnline;
  final String? vehicleType; // For Rider
  final String? businessName; // For Kitchen

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.isOnline,
    this.vehicleType,
    this.businessName,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'role': role.toString(),
    'isOnline': isOnline,
    'vehicleType': vehicleType,
    'businessName': businessName,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    phone: json['phone'] as String?,
    role: UserRole.values.firstWhere((r) => r.toString() == json['role']),
    isOnline: json['isOnline'] as bool?,
    vehicleType: json['vehicleType'] as String?,
    businessName: json['businessName'] as String?,
  );
}
