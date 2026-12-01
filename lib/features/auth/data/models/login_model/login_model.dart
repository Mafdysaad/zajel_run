import 'data.dart';

class LoginModel {
	bool? success;
	String? message;
	Data? data;

	LoginModel({this.success, this.message, this.data});

	factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
				success: json['success'] as bool?,
				message: json['message'] as String?,
				data: json['data'] == null
						? null
						: Data.fromJson(json['data'] as Map<String, dynamic>),
			);

	Map<String, dynamic> toJson() => {
				'success': success,
				'message': message,
				'data': data?.toJson(),
			};
}
