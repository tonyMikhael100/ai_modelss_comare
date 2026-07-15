import '../../domain/entities/login_session.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.message,
    required this.user,
    required this.token,
    required this.firebaseChatToken,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final body =
        (json['body'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final userJson =
        (body['user'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};

    return LoginResponseModel(
      message: json['message']?.toString() ?? '',
      user: LoginUserModel.fromJson(userJson),
      token: body['token']?.toString() ?? '',
      firebaseChatToken: body['firebase_chat_token']?.toString() ?? '',
    );
  }

  final String message;
  final LoginUserModel user;
  final String token;
  final String firebaseChatToken;

  LoginSession toEntity() {
    return LoginSession(
      message: message,
      user: user.toEntity(),
      token: token,
      firebaseChatToken: firebaseChatToken,
    );
  }
}

class LoginUserModel {
  const LoginUserModel({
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

  factory LoginUserModel.fromJson(Map<String, dynamic> json) {
    return LoginUserModel(
      id: _asInt(json['id']),
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      emailVerifiedAt: _asDateTime(json['email_verified_at']),
      isActive: _asBool(json['is_active']),
      acceptedTerms: _asBool(json['accepted_terms']),
      providerName: json['provider_name']?.toString(),
      providerId: json['provider_id']?.toString(),
      planLimitBuildings: _asInt(json['plan_limit_buildings']),
      planLimitUnits: _asInt(json['plan_limit_units']),
      createdAt: _asDateTime(json['created_at']),
      updatedAt: _asDateTime(json['updated_at']),
      deletedAt: _asDateTime(json['deleted_at']),
      governmentId: json['government_id']?.toString() ?? '',
      planType: json['plan_type']?.toString() ?? '',
      extraBuildingsBought: _asInt(json['extra_buildings_bought']),
      extraUnitsBought: _asInt(json['extra_units_bought']),
      planExpiresAt: _asDateTime(json['plan_expires_at']),
      role: json['role']?.toString() ?? '',
      nationality: json['nationality']?.toString() ?? '',
      preferredLocale: json['preferred_locale']?.toString() ?? '',
      photo: json['photo']?.toString(),
      idPhoto: json['id_photo']?.toString(),
      isOnboarded: _asBool(json['is_onboarded']),
      iban: json['iban']?.toString(),
    );
  }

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

  AuthUser toEntity() {
    return AuthUser(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      emailVerifiedAt: emailVerifiedAt,
      isActive: isActive,
      acceptedTerms: acceptedTerms,
      providerName: providerName,
      providerId: providerId,
      planLimitBuildings: planLimitBuildings,
      planLimitUnits: planLimitUnits,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deletedAt: deletedAt,
      governmentId: governmentId,
      planType: planType,
      extraBuildingsBought: extraBuildingsBought,
      extraUnitsBought: extraUnitsBought,
      planExpiresAt: planExpiresAt,
      role: role,
      nationality: nationality,
      preferredLocale: preferredLocale,
      photo: photo,
      idPhoto: idPhoto,
      isOnboarded: isOnboarded,
      iban: iban,
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static bool _asBool(Object? value) {
    if (value is bool) return value;
    final raw = value?.toString().toLowerCase();
    return raw == 'true' || raw == '1';
  }

  static DateTime? _asDateTime(Object? value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty || raw == 'null') {
      return null;
    }
    return DateTime.tryParse(raw);
  }
}
