import 'package:get_it/get_it.dart';
import '../api_client/api_client.dart';
import '../services/local_services.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Local Services
  final localServices = LocalServices();
  await localServices.init();
  getIt.registerSingleton<LocalServices>(localServices);

  // API Client
  getIt.registerSingleton<ApiClient>(ApiClient());
}
