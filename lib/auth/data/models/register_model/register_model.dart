import 'data.dart';

class RegisterModel {
	bool? success;
	String? message;
	Data? data;

	RegisterModel({this.success, this.message, this.data});

	factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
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
