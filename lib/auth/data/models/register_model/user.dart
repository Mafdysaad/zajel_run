class User {
	int? id;
	String? name;
	String? phone;
	String? email;
	String? role;
	String? roleLabel;
	dynamic nationalId;
	bool? isActive;
	dynamic emailVerifiedAt;
	DateTime? createdAt;
	DateTime? updatedAt;

	User({
		this.id, 
		this.name, 
		this.phone, 
		this.email, 
		this.role, 
		this.roleLabel, 
		this.nationalId, 
		this.isActive, 
		this.emailVerifiedAt, 
		this.createdAt, 
		this.updatedAt, 
	});

	factory User.fromJson(Map<String, dynamic> json) => User(
				id: json['id'] as int?,
				name: json['name'] as String?,
				phone: json['phone'] as String?,
				email: json['email'] as String?,
				role: json['role'] as String?,
				roleLabel: json['role_label'] as String?,
				nationalId: json['national_id'] as dynamic,
				isActive: json['is_active'] as bool?,
				emailVerifiedAt: json['email_verified_at'] as dynamic,
				createdAt: json['created_at'] == null
						? null
						: DateTime.parse(json['created_at'] as String),
				updatedAt: json['updated_at'] == null
						? null
						: DateTime.parse(json['updated_at'] as String),
			);

	Map<String, dynamic> toJson() => {
				'id': id,
				'name': name,
				'phone': phone,
				'email': email,
				'role': role,
				'role_label': roleLabel,
				'national_id': nationalId,
				'is_active': isActive,
				'email_verified_at': emailVerifiedAt,
				'created_at': createdAt?.toIso8601String(),
				'updated_at': updatedAt?.toIso8601String(),
			};
}
