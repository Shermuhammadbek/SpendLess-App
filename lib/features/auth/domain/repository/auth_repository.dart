import '../models/user.dart';

abstract class AuthRepository {
  Future<bool> auth(String pinCode);
  Future<bool> setPinCode(String pinCode);
  Future<User?> login(String username, String password);
  Future<User> register(String username, String password);
}
