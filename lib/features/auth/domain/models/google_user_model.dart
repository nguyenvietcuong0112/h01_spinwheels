class GoogleUserModel {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final String? idToken;
  final String? accessToken;

  GoogleUserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.idToken,
    this.accessToken,
  });

  factory GoogleUserModel.fromGoogleSignInAccount(
    dynamic account, {
    String? idToken,
    String? accessToken,
  }) {
    return GoogleUserModel(
      id: account.id as String,
      email: account.email as String,
      displayName: account.displayName as String?,
      photoUrl: account.photoUrl as String?,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'idToken': idToken,
      'accessToken': accessToken,
    };
  }
}
