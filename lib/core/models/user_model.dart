class UserModel {
  static final UserModel _instance = UserModel._internal();
  factory UserModel() => _instance;
  UserModel._internal();
  String? name;
  String? email;
  String? phone;
  String? discount;
  bool? answer;

  void reset() {
    name = '';
    email = '';
    phone = '';
    discount = '';
    answer = false;
  }

  @override
  String toString() {
    return 'name : $name phone : $phone email: $email discount: $discount answer: $answer';
  }
}
