import 'user.dart';

class Data {
	User? user;
	String? token;
	String? tokenType;

	Data({this.user, this.token, this.tokenType});

	factory Data.fromJson(Map<String, dynamic> json) => Data(
				user: json['user'] == null
						? null
						: User.fromJson(json['user'] as Map<String, dynamic>),
				token: json['token'] as String?,
				tokenType: json['token_type'] as String?,
			);

	Map<String, dynamic> toJson() => {
				'user': user?.toJson(),
				'token': token,
				'token_type': tokenType,
			};
}
