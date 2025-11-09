// lib/models/login_response.dart

class LoginResponse {
  final String userName;
  final String token;
  final int userId;
  final int comId;
  final String email;
  final String companyName;
  final String roleName;
  final String? weightScaleBarcodeStartWith;
  final String? empImagePath;
  final List<CompanyUser> companyUserList;
  final List<ServerItem> serverList;
  final bool? isSerialSales;
  final int? decimalField;
  final String? businessTypeName;
  final int? defaultCurrencyId;
  final String? currencySymbol;
  final String? currencyShortName;
  final bool? isVatLogin;
  final List<dynamic>? printerIPAddress;

  LoginResponse({
    required this.userName,
    required this.token,
    required this.userId,
    required this.comId,
    required this.email,
    required this.companyName,
    required this.roleName,
    this.weightScaleBarcodeStartWith,
    this.empImagePath,
    this.companyUserList = const [],
    this.serverList = const [],
    this.isSerialSales,
    this.decimalField,
    this.businessTypeName,
    this.defaultCurrencyId,
    this.currencySymbol,
    this.currencyShortName,
    this.isVatLogin,
    this.printerIPAddress,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      userName: json['UserName']?.toString() ?? '',
      token: json['Token']?.toString() ?? '',
      userId: int.tryParse(json['UserId']?.toString() ?? '0') ?? 0,
      comId: int.tryParse(json['ComId']?.toString() ?? '0') ?? 0,
      email: json['Email']?.toString() ?? '',
      companyName: json['CompanyName']?.toString() ?? '',
      roleName: json['RoleName']?.toString() ?? '',
      weightScaleBarcodeStartWith: json['WeightScaleBarcodeStartWith']?.toString(),
      empImagePath: json['EmpImagePath']?.toString(),
      companyUserList: (json['CompanyUserList'] is List)
          ? (json['CompanyUserList'] as List).map((e) => CompanyUser.fromJson(Map<String, dynamic>.from(e))).toList()
          : [],
      serverList: (json['ServerList'] is List)
          ? (json['ServerList'] as List).map((e) => ServerItem.fromJson(Map<String, dynamic>.from(e))).toList()
          : [],
      isSerialSales: json.containsKey('IsSerialSales') ? (json['IsSerialSales'] == true || json['IsSerialSales']?.toString() == 'true') : null,
      decimalField: json.containsKey('DecimalField') ? int.tryParse(json['DecimalField']?.toString() ?? '') ?? null : null,
      businessTypeName: json['BusinessTypeName']?.toString(),
      defaultCurrencyId: json.containsKey('DefaultCurrencyId') ? int.tryParse(json['DefaultCurrencyId']?.toString() ?? '') ?? null : null,
      currencySymbol: json['CurrencySymbol']?.toString(),
      currencyShortName: json['CurrencyShortName']?.toString(),
      isVatLogin: json.containsKey('IsVatLogin') ? (json['IsVatLogin'] == true || json['IsVatLogin']?.toString() == 'true') : null,
      printerIPAddress: json['PrinterIPAddress'] is List ? List<dynamic>.from(json['PrinterIPAddress']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'UserName': userName,
      'Token': token,
      'UserId': userId,
      'ComId': comId,
      'Email': email,
      'CompanyName': companyName,
      'RoleName': roleName,
      'WeightScaleBarcodeStartWith': weightScaleBarcodeStartWith,
      'EmpImagePath': empImagePath,
      'CompanyUserList': companyUserList.map((e) => e.toJson()).toList(),
      'ServerList': serverList.map((e) => e.toJson()).toList(),
      'IsSerialSales': isSerialSales,
      'DecimalField': decimalField,
      'BusinessTypeName': businessTypeName,
      'DefaultCurrencyId': defaultCurrencyId,
      'CurrencySymbol': currencySymbol,
      'CurrencyShortName': currencyShortName,
      'IsVatLogin': isVatLogin,
      'PrinterIPAddress': printerIPAddress,
    };
  }

  String? fullEmpImageUrl({String imageBase = 'https://www.pqstec.com/InvoiceApps'}) {
    if (empImagePath == null || empImagePath!.isEmpty) return null;
    final path = empImagePath!.startsWith('/') ? empImagePath!.substring(1) : empImagePath!;
    return imageBase + '/' + path;
  }
}

class CompanyUser {
  final String text;
  final String value;
  final int? defaultCurrencyId;

  CompanyUser({required this.text, required this.value, this.defaultCurrencyId});

  factory CompanyUser.fromJson(Map<String, dynamic> json) {
    return CompanyUser(
      text: json['Text']?.toString() ?? '',
      value: json['Value']?.toString() ?? '',
      defaultCurrencyId: json.containsKey('DefaultCurrencyId') ? int.tryParse('${json['DefaultCurrencyId']}') : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'Text': text,
    'Value': value,
    'DefaultCurrencyId': defaultCurrencyId,
  };
}

class ServerItem {
  final String serverName;
  final String serverAddress;
  final bool isActive;
  final int id;
  ServerItem({required this.serverName, required this.serverAddress, required this.isActive, required this.id});

  factory ServerItem.fromJson(Map<String, dynamic> json) {
    return ServerItem(
      serverName: json['ServerName']?.toString() ?? '',
      serverAddress: json['ServerAddress']?.toString() ?? '',
      isActive: json.containsKey('IsActive') ? (json['IsActive'] == true || json['IsActive']?.toString() == 'true') : false,
      id: int.tryParse('${json['Id'] ?? 0}') ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'ServerName': serverName,
    'ServerAddress': serverAddress,
    'IsActive': isActive,
    'Id': id,
  };
}

