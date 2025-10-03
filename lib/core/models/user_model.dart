class UserModel {
  static final UserModel _instance = UserModel._internal();
  factory UserModel() => _instance;
  UserModel._internal();
  String? name;
  String? email;
  String? phone;
  String? discount;
  bool? answer;
  String location = 'Madison Bottle hill';

  void reset() {
    name = '';
    email = '';
    phone = '';
    discount = '';
    answer = false;
    location = 'Madison Bottle hill';
  }

  @override
  String toString() {
    return 'name : $name phone : $phone email: $email discount: $discount answer: $answer location: $location';
  }
}
