class UserInfo {
  final String id;
  final String account;
  final String mobile;
  final String token;
  final String avatar;
  final String nickname;
  final String gender;
  final String birthday;
  final String cityCode;
  final String provinceCode;
  final String profession;

  UserInfo({
    required this.id,
    required this.account,
    required this.mobile,
    required this.token,
    required this.avatar,
    required this.nickname,
    required this.gender,
    required this.birthday,
    required this.cityCode,
    required this.provinceCode,
    required this.profession,
  });

  // 工厂构造函数，带完整的判空处理
  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'] as String? ?? '',
      account: json['account'] as String? ?? '',
      mobile: json['mobile'] as String? ?? '',
      token: json['token'] as String? ?? '',
      avatar: json['avatar'] as String? ?? '',
      nickname: json['nickname'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      birthday: json['birthday'] as String? ?? '',
      cityCode: json['cityCode'] as String? ?? '',
      provinceCode: json['provinceCode'] as String? ?? '',
      profession: json['profession'] as String? ?? '',
    );
  }

  // 转换为JSON的方法
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'account': account,
      'mobile': mobile,
      'token': token,
      'avatar': avatar,
      'nickname': nickname,
      'gender': gender,
      'birthday': birthday,
      'cityCode': cityCode,
      'provinceCode': provinceCode,
      'profession': profession,
    };
  }
}