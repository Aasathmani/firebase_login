import 'package:macro_global/src/data/home/home_service.dart';

class HomeRepository {
  static HomeRepository? instance;
  final HomeService homeService;
  HomeRepository({required this.homeService});
}
