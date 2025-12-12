import 'package:spendless_app/features/auth/domain/models/user.dart';
import 'package:spendless_app/features/auth/domain/repository/auth_repository.dart';

import '../../../../../core/services/secure_storage.dart';

class AuthRepositoryImpl extends AuthRepository {
  final SecureStorageService secureStorageService;

  AuthRepositoryImpl(this.secureStorageService);

  @override
  Future<bool> auth(String pinCode) async {
    final savedPinCode = await secureStorageService.getPinCode();
    if (savedPinCode == null) return false;
    return savedPinCode == pinCode;
  }

  @override
  Future<User?> login(String username, String password) async {
    final savedUser = await secureStorageService.getUser();
    final savedPassword = await secureStorageService.getPassword();
    try {
      if (savedUser == null || savedPassword == null) {
        throw Exception("Username or Password is null");
      }
      if (savedPassword.contains(password) &&
          savedUser.username!.contains(username)) {
        return savedUser;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<User> register(String username, String password) async {
    await secureStorageService.savePassword(password);
    final user = User(username: username);
    await secureStorageService.saveUser(user.toRawJson());
    return user;
  }

  @override
  Future<bool> setPinCode(String pinCode) async {
    try {
      await secureStorageService.savePinCode(pinCode);
      return true;
    } catch (e) {
      rethrow;
    }
  }
}
