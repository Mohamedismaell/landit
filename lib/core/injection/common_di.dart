import 'package:dio/dio.dart';
import 'package:landit/core/database/api/dio_consumer.dart';
import 'package:landit/core/database/cache/cache_helper.dart';
import 'package:landit/core/injection/service_locator.dart';
import 'package:landit/core/theme/manager/theme_cubit.dart';
import 'package:landit/core/utils/validators/form_validators.dart';
import 'package:landit/core/utils/validators/user_validation.dart';

CacheHelper get cacheHelper => sl<CacheHelper>();

class CommonDi {
  CommonDi._();

  static Future<void> init() async {
    sl.registerLazySingleton(() => ThemeCubit());
    sl.registerLazySingleton(() => Dio());
    sl.registerLazySingleton(() => DioConsumer(dio: sl<Dio>()));

    //! Validators
    sl.registerLazySingleton(() => FormValidators());
    sl.registerLazySingleton(() => UserValidation());

    //! Local Storage
    final cacheHelper = CacheHelper();
    await cacheHelper.init();
    sl.registerSingleton<CacheHelper>(cacheHelper);
  }
}
