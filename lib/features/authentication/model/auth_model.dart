class AuthDataModel {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? role;
  String? profilePicture;
  bool? allNotifications;
  bool? chatNotifications;

  AuthDataModel({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.role,
    this.profilePicture,
    this.allNotifications,
    this.chatNotifications,
  });

  AuthDataModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    role = json['role'];
    profilePicture = json['profilePicture'];
    allNotifications = json['allNotifications'] ?? false;
    chatNotifications = json['chatNotifications'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['role'] = this.role;
    data['profilePicture'] = this.profilePicture;
    data['allNotifications'] = this.allNotifications;
    data['chatNotifications'] = this.chatNotifications;
    return data;
  }
}
