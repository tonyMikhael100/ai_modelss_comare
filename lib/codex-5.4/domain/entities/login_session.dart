class LoginSession {
  const LoginSession({
    required this.message,
    required this.user,
    required this.token,
    required this.firebaseChatToken,
  });

  final String message;
  final AuthUser user;
  final String token;
  final String firebaseChatToken;
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.emailVerifiedAt,
    required this.isActive,
    required this.acceptedTerms,
    required this.providerName,
    required this.providerId,
    required this.planLimitBuildings,
    required this.planLimitUnits,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.governmentId,
    required this.planType,
    required this.extraBuildingsBought,
    required this.extraUnitsBought,
    required this.planExpiresAt,
    required this.role,
    required this.nationality,
    required this.preferredLocale,
    required this.photo,
    required this.idPhoto,
    required this.isOnboarded,
    required this.iban,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final DateTime? emailVerifiedAt;
  final bool isActive;
  final bool acceptedTerms;
  final String? providerName;
  final String? providerId;
  final int planLimitBuildings;
  final int planLimitUnits;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String governmentId;
  final String planType;
  final int extraBuildingsBought;
  final int extraUnitsBought;
  final DateTime? planExpiresAt;
  final String role;
  final String nationality;
  final String preferredLocale;
  final String? photo;
  final String? idPhoto;
  final bool isOnboarded;
  final String? iban;

  String get displayName {
    final parts = [
      firstName.trim(),
      lastName.trim(),
    ].where((item) => item.isNotEmpty);
    return parts.join(' ');
  }
}
