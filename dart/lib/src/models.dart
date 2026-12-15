/// Response models for the Unicode Character Lookup API.

/// API Response wrapper.
class UnicodelookupResponse {
  final String status;
  final dynamic error;
  final UnicodelookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UnicodelookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UnicodelookupResponse.fromJson(Map<String, dynamic> json) => UnicodelookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UnicodelookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Unicode Character Lookup API.

class UnicodelookupData {
  String? character;
  String? codepoint;
  num? decimal;
  String? hex;
  String? utf16;
  String? category;
  String? name;
  String? unicodeName;
  String? cldrName;
  String? generalCategory;
  String? block;
  String? utf8;

  UnicodelookupData({
    this.character,
    this.codepoint,
    this.decimal,
    this.hex,
    this.utf16,
    this.category,
    this.name,
    this.unicodeName,
    this.cldrName,
    this.generalCategory,
    this.block,
    this.utf8,
  });

  factory UnicodelookupData.fromJson(Map<String, dynamic> json) => UnicodelookupData(
      character: json['character'],
      codepoint: json['codepoint'],
      decimal: json['decimal'],
      hex: json['hex'],
      utf16: json['utf16'],
      category: json['category'],
      name: json['name'],
      unicodeName: json['unicodeName'],
      cldrName: json['cldrName'],
      generalCategory: json['generalCategory'],
      block: json['block'],
      utf8: json['utf8'],
    );
}

class UnicodelookupRequest {
  String? character;
  String? codepoint;

  UnicodelookupRequest({
    this.character,
    this.codepoint,
  });

  Map<String, dynamic> toJson() => {
      if (character != null) 'character': character,
      if (codepoint != null) 'codepoint': codepoint,
    };
}
