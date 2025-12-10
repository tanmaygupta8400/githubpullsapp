

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  dynamic error;
  dynamic errorDetails;
  MetaData? metaData;
  bool? status;

  LoginModel({
    this.error,
    this.errorDetails,
    this.metaData,
    this.status,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    error: json["error"],
    errorDetails: json["errorDetails"],
    metaData: json["metaData"] == null ? null : MetaData.fromJson(json["metaData"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "errorDetails": errorDetails,
    "metaData": metaData?.toJson(),
    "status": status,
  };
}

class MetaData {
  AccessTokenInformation? accessTokenInformation;
  String? message;
  UserDetails? userDetails;

  MetaData({
    this.accessTokenInformation,
    this.message,
    this.userDetails,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) => MetaData(
    accessTokenInformation: json["accessTokenInformation"] == null ? null : AccessTokenInformation.fromJson(json["accessTokenInformation"]),
    message: json["message"],
    userDetails: json["userDetails"] == null ? null : UserDetails.fromJson(json["userDetails"]),
  );

  Map<String, dynamic> toJson() => {
    "accessTokenInformation": accessTokenInformation?.toJson(),
    "message": message,
    "userDetails": userDetails?.toJson(),
  };
}

class AccessTokenInformation {
  String? accessToken;
  dynamic issueTime;

  AccessTokenInformation({
    this.accessToken,
    this.issueTime,
  });

  factory AccessTokenInformation.fromJson(Map<String, dynamic> json) => AccessTokenInformation(
    accessToken: json["accessToken"],
    issueTime: json["issueTime"],
  );

  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "issueTime": issueTime,
  };
}

class UserDetails {
  PermissionInformation? permissionInformation;
  PersonalInformation? personalInformation;
  UserInformation? userInformation;

  UserDetails({
    this.permissionInformation,
    this.personalInformation,
    this.userInformation,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => UserDetails(
    permissionInformation: json["permissionInformation"] == null ? null : PermissionInformation.fromJson(json["permissionInformation"]),
    personalInformation: json["personalInformation"] == null ? null : PersonalInformation.fromJson(json["personalInformation"]),
    userInformation: json["userInformation"] == null ? null : UserInformation.fromJson(json["userInformation"]),
  );

  Map<String, dynamic> toJson() => {
    "permissionInformation": permissionInformation?.toJson(),
    "personalInformation": personalInformation?.toJson(),
    "userInformation": userInformation?.toJson(),
  };
}

class PermissionInformation {
  String? accountId;
  String? companyId;
  String? description;
  ModuleLevelPermissions? moduleLevelPermissions;
  String? roleId;
  String? roleName;

  PermissionInformation({
    this.accountId,
    this.companyId,
    this.description,
    this.moduleLevelPermissions,
    this.roleId,
    this.roleName,
  });

  factory PermissionInformation.fromJson(Map<String, dynamic> json) => PermissionInformation(
    accountId: json["accountId"],
    companyId: json["companyId"],
    description: json["description"],
    moduleLevelPermissions: json["moduleLevelPermissions"] == null ? null : ModuleLevelPermissions.fromJson(json["moduleLevelPermissions"]),
    roleId: json["roleId"],
    roleName: json["roleName"],
  );

  Map<String, dynamic> toJson() => {
    "accountId": accountId,
    "companyId": companyId,
    "description": description,
    "moduleLevelPermissions": moduleLevelPermissions?.toJson(),
    "roleId": roleId,
    "roleName": roleName,
  };
}

class ModuleLevelPermissions {
  Dashboard? dashboard;
  Mobile? mobile;

  ModuleLevelPermissions({
    this.dashboard,
    this.mobile,
  });

  factory ModuleLevelPermissions.fromJson(Map<String, dynamic> json) => ModuleLevelPermissions(
    dashboard: json["dashboard"] == null ? null : Dashboard.fromJson(json["dashboard"]),
    mobile: json["mobile"] == null ? null : Mobile.fromJson(json["mobile"]),
  );

  Map<String, dynamic> toJson() => {
    "dashboard": dashboard?.toJson(),
    "mobile": mobile?.toJson(),
  };
}

class Dashboard {
  bool? access;
  List<Screen>? dashboardScreens;

  Dashboard({
    this.access,
    this.dashboardScreens,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
    access: json["access"],
    dashboardScreens: json["dashboardScreens"] == null ? [] : List<Screen>.from(json["dashboardScreens"]!.map((x) => Screen.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "access": access,
    "dashboardScreens": dashboardScreens == null ? [] : List<dynamic>.from(dashboardScreens!.map((x) => x.toJson())),
  };
}

class Screen {
  String? screenId;
  bool? viewStatus;

  Screen({
    this.screenId,
    this.viewStatus,
  });

  factory Screen.fromJson(Map<String, dynamic> json) => Screen(
    screenId: json["screenId"],
    viewStatus: json["viewStatus"],
  );

  Map<String, dynamic> toJson() => {
    "screenId": screenId,
    "viewStatus": viewStatus,
  };
}

class Mobile {
  bool? access;
  List<Screen>? mobileScreens;

  Mobile({
    this.access,
    this.mobileScreens,
  });

  factory Mobile.fromJson(Map<String, dynamic> json) => Mobile(
    access: json["access"],
    mobileScreens: json["mobileScreens"] == null ? [] : List<Screen>.from(json["mobileScreens"]!.map((x) => Screen.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "access": access,
    "mobileScreens": mobileScreens == null ? [] : List<dynamic>.from(mobileScreens!.map((x) => x.toJson())),
  };
}

class PersonalInformation {
  String? firstName;
  String? lastName;
  String? middleName;
  String? name;
  String? nameInitials;

  PersonalInformation({
    this.firstName,
    this.lastName,
    this.middleName,
    this.name,
    this.nameInitials,
  });

  factory PersonalInformation.fromJson(Map<String, dynamic> json) => PersonalInformation(
    firstName: json["firstName"],
    lastName: json["lastName"],
    middleName: json["middleName"],
    name: json["name"],
    nameInitials: json["nameInitials"],
  );

  Map<String, dynamic> toJson() => {
    "firstName": firstName,
    "lastName": lastName,
    "middleName": middleName,
    "name": name,
    "nameInitials": nameInitials,
  };
}

class UserInformation {
  String? accountId;
  String? companyId;
  String? creationDate;
  String? creatorsUserId;
  String? email;
  String? employeeId;
  bool? newUser;
  String? updationDate;
  List<UpdationDetail>? updationDetails;
  String? userId;
  String? userName;
  bool? userStatus;

  UserInformation({
    this.accountId,
    this.companyId,
    this.creationDate,
    this.creatorsUserId,
    this.email,
    this.employeeId,
    this.newUser,
    this.updationDate,
    this.updationDetails,
    this.userId,
    this.userName,
    this.userStatus,
  });

  factory UserInformation.fromJson(Map<String, dynamic> json) => UserInformation(
    accountId: json["accountId"],
    companyId: json["companyId"],
    creationDate: json["creationDate"],
    creatorsUserId: json["creatorsUserId"],
    email: json["email"],
    employeeId: json["employeeId"],
    newUser: json["newUser"],
    updationDate: json["updationDate"],
    updationDetails: json["updationDetails"] == null ? [] : List<UpdationDetail>.from(json["updationDetails"]!.map((x) => UpdationDetail.fromJson(x))),
    userId: json["userId"],
    userName: json["userName"],
    userStatus: json["userStatus"],
  );

  Map<String, dynamic> toJson() => {
    "accountId": accountId,
    "companyId": companyId,
    "creationDate": creationDate,
    "creatorsUserId": creatorsUserId,
    "email": email,
    "employeeId": employeeId,
    "newUser": newUser,
    "updationDate": updationDate,
    "updationDetails": updationDetails == null ? [] : List<dynamic>.from(updationDetails!.map((x) => x.toJson())),
    "userId": userId,
    "userName": userName,
    "userStatus": userStatus,
  };
}

class UpdationDetail {
  String? updatersUserId;
  String? updationDate;

  UpdationDetail({
    this.updatersUserId,
    this.updationDate,
  });

  factory UpdationDetail.fromJson(Map<String, dynamic> json) => UpdationDetail(
    updatersUserId: json["updatersUserId"],
    updationDate: json["updationDate"],
  );

  Map<String, dynamic> toJson() => {
    "updatersUserId": updatersUserId,
    "updationDate": updationDate,
  };
}
