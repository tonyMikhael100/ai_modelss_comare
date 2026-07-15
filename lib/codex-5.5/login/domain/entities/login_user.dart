class LoginUser {
  const LoginUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.isActive,
    required this.acceptedTerms,
    required this.role,
    required this.isOnboarded,
    this.phone,
    this.emailVerifiedAt,
    this.providerName,
    this.providerId,
    this.planLimitBuildings,
    this.planLimitUnits,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.governmentId,
    this.planType,
    this.extraBuildingsBought,
    this.extraUnitsBought,
    this.planExpiresAt,
    this.nationality,
    this.preferredLocale,
    this.photo,
    this.idPhoto,
    this.iban,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phone;
  final String? emailVerifiedAt;
  final bool isActive;
  final bool acceptedTerms;
  final String? providerName;
  final String? providerId;
  final int? planLimitBuildings;
  final int? planLimitUnits;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? governmentId;
  final String? planType;
  final int? extraBuildingsBought;
  final int? extraUnitsBought;
  final String? planExpiresAt;
  final String role;
  final String? nationality;
  final String? preferredLocale;
  final String? photo;
  final String? idPhoto;
  final bool isOnboarded;
  final String? iban;

  String get fullName => '$firstName $lastName'.trim();
}
