/// Response models for the WARN Notices API.

/// API Response wrapper.
class WarnnoticesResponse {
  final String status;
  final dynamic error;
  final WarnnoticesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WarnnoticesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WarnnoticesResponse.fromJson(Map<String, dynamic> json) => WarnnoticesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WarnnoticesData.fromJson(json['data']) : null,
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

/// Response data for the WARN Notices API.

class WarnnoticesData {
  num? count;
  num? totalMatches;
  String? from;
  String? to;
  List<String>? statesSearched;
  List<WarnnoticesDataNoticesItem>? notices;

  WarnnoticesData({
    this.count,
    this.totalMatches,
    this.from,
    this.to,
    this.statesSearched,
    this.notices,
  });

  factory WarnnoticesData.fromJson(Map<String, dynamic> json) => WarnnoticesData(
      count: json['count'],
      totalMatches: json['totalMatches'],
      from: json['from'],
      to: json['to'],
      statesSearched: (json['statesSearched'] as List?)?.cast<String>(),
      notices: (json['notices'] as List?)?.map((e) => WarnnoticesDataNoticesItem.fromJson(e)).toList(),
    );
}

class WarnnoticesDataNoticesItem {
  String? company;
  String? state;
  String? city;
  String? noticeDate;
  String? noticeDatePrecision;
  String? effectiveDate;
  String? type;
  String? typeDetail;
  num? employeesAffected;
  String? address;
  String? county;
  String? zip;

  WarnnoticesDataNoticesItem({
    this.company,
    this.state,
    this.city,
    this.noticeDate,
    this.noticeDatePrecision,
    this.effectiveDate,
    this.type,
    this.typeDetail,
    this.employeesAffected,
    this.address,
    this.county,
    this.zip,
  });

  factory WarnnoticesDataNoticesItem.fromJson(Map<String, dynamic> json) => WarnnoticesDataNoticesItem(
      company: json['company'],
      state: json['state'],
      city: json['city'],
      noticeDate: json['noticeDate'],
      noticeDatePrecision: json['noticeDatePrecision'],
      effectiveDate: json['effectiveDate'],
      type: json['type'],
      typeDetail: json['typeDetail'],
      employeesAffected: json['employeesAffected'],
      address: json['address'],
      county: json['county'],
      zip: json['zip'],
    );
}

class WarnnoticesRequest {
  String? company;
  String? state;
  String? type;
  String? from;
  String? to;
  int? limit;

  WarnnoticesRequest({
    this.company,
    this.state,
    this.type,
    this.from,
    this.to,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (company != null) 'company': company,
      if (state != null) 'state': state,
      if (type != null) 'type': type,
      if (from != null) 'from': from,
      if (to != null) 'to': to,
      if (limit != null) 'limit': limit,
    };
}
