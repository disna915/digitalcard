import 'dart:convert';

List<OrgTreeNode> organisationTreeFromJson(String str) =>
    List<OrgTreeNode>.from(
      json.decode(str).map((x) => OrgTreeNode.fromJson(x)),
    );

class OrgTreeNode {
  final OrgUser user;
  final List<OrgTreeNode> directReports;

  OrgTreeNode({
    required this.user,
    required this.directReports,
  });

  factory OrgTreeNode.fromJson(Map<String, dynamic> json) {
    return OrgTreeNode(
      user: OrgUser.fromJson(json['user']),
      directReports: json['directReports'] == null
          ? []
          : List<OrgTreeNode>.from(
        json['directReports'].map(
              (x) => OrgTreeNode.fromJson(x),
        ),
      ),
    );
  }
}

class OrgUser {
  final String userId;
  final String fullName;
  final String designation;
  final String email;
  final String? profilePhotoUrl;

  OrgUser({
    required this.userId,
    required this.fullName,
    required this.designation,
    required this.email,
    this.profilePhotoUrl,
  });

  factory OrgUser.fromJson(Map<String, dynamic> json) {
    return OrgUser(
      userId: json['userId'],
      fullName: json['fullName'],
      designation: json['designation'],
      email: json['email'],
      profilePhotoUrl: json['profilePhotoUrl'],
    );
  }
}
