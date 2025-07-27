import 'package:macro_global/src/data/auth/auth_repository.dart';
import 'package:macro_global/src/data/auth/auth_service.dart';
import 'package:macro_global/src/data/home/home_repository.dart';
import 'package:macro_global/src/data/home/home_service.dart';

AuthRepository provideAuthRepository() {
  return AuthRepository.instance ??= AuthRepository(
    authServices: AuthServices(),
  );
}

HomeRepository provideHomeRepository(){
  return HomeRepository.instance ??= HomeRepository(
    homeService: HomeService(),
  );
}
