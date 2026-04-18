class UserModel {
  final String id;
  final String name;
  final String mobile;
  final String email;
  final String? profileImage;
  final String? vehicleNumber;

  const UserModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    this.profileImage,
    this.vehicleNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id']?.toString() ?? '',
    name: json['name'] as String? ?? '',
    mobile: json['mobile'] as String? ?? '',
    email: json['email'] as String? ?? '',
    profileImage: json['profile_image'] as String?,
    vehicleNumber: json['vehicle_number'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'mobile': mobile,
    'email': email,
    'profile_image': profileImage,
    'vehicle_number': vehicleNumber,
  };
}
