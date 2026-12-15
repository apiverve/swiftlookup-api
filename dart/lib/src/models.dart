/// Response models for the SWIFT Code Lookup API.

/// API Response wrapper.
class SwiftlookupResponse {
  final String status;
  final dynamic error;
  final SwiftlookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SwiftlookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SwiftlookupResponse.fromJson(Map<String, dynamic> json) => SwiftlookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SwiftlookupData.fromJson(json['data']) : null,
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

/// Response data for the SWIFT Code Lookup API.

class SwiftlookupData {
  num? count;
  num? totalMatches;
  List<SwiftlookupDataBanksItem>? banks;

  SwiftlookupData({
    this.count,
    this.totalMatches,
    this.banks,
  });

  factory SwiftlookupData.fromJson(Map<String, dynamic> json) => SwiftlookupData(
      count: json['count'],
      totalMatches: json['totalMatches'],
      banks: (json['banks'] as List?)?.map((e) => SwiftlookupDataBanksItem.fromJson(e)).toList(),
    );
}

class SwiftlookupDataBanksItem {
  String? bank;
  String? city;
  String? branch;
  String? swiftCode;
  String? country;
  String? countryCode;
  bool? isEu;
  bool? isEea;
  bool? isSepa;
  SwiftlookupDataBanksItemBicDetails? bicDetails;
  dynamic address;
  dynamic postalCode;
  dynamic formerName;

  SwiftlookupDataBanksItem({
    this.bank,
    this.city,
    this.branch,
    this.swiftCode,
    this.country,
    this.countryCode,
    this.isEu,
    this.isEea,
    this.isSepa,
    this.bicDetails,
    this.address,
    this.postalCode,
    this.formerName,
  });

  factory SwiftlookupDataBanksItem.fromJson(Map<String, dynamic> json) => SwiftlookupDataBanksItem(
      bank: json['bank'],
      city: json['city'],
      branch: json['branch'],
      swiftCode: json['swift_code'],
      country: json['country'],
      countryCode: json['country_code'],
      isEu: json['is_eu'],
      isEea: json['is_eea'],
      isSepa: json['is_sepa'],
      bicDetails: json['bic_details'] != null ? SwiftlookupDataBanksItemBicDetails.fromJson(json['bic_details']) : null,
      address: json['address'],
      postalCode: json['postal_code'],
      formerName: json['formerName'],
    );
}

class SwiftlookupDataBanksItemBicDetails {
  String? bankCode;
  String? countryCode;
  String? locationCode;
  String? branchCode;
  String? bic8;
  String? bic11;
  bool? isPrimaryOffice;
  bool? isTestBic;

  SwiftlookupDataBanksItemBicDetails({
    this.bankCode,
    this.countryCode,
    this.locationCode,
    this.branchCode,
    this.bic8,
    this.bic11,
    this.isPrimaryOffice,
    this.isTestBic,
  });

  factory SwiftlookupDataBanksItemBicDetails.fromJson(Map<String, dynamic> json) => SwiftlookupDataBanksItemBicDetails(
      bankCode: json['bank_code'],
      countryCode: json['country_code'],
      locationCode: json['location_code'],
      branchCode: json['branch_code'],
      bic8: json['bic8'],
      bic11: json['bic11'],
      isPrimaryOffice: json['is_primary_office'],
      isTestBic: json['is_test_bic'],
    );
}

class SwiftlookupRequest {
  String swift;
  String? country;

  SwiftlookupRequest({
    required this.swift,
    this.country,
  });

  Map<String, dynamic> toJson() => {
      'swift': swift,
      if (country != null) 'country': country,
    };
}
