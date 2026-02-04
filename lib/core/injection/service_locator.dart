import 'package:get_it/get_it.dart';
import 'package:landit/core/injection/common_di.dart';
import 'package:landit/features/on_boarding/di/home_injection.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  await CommonDi.init();
  OnBoardingDi.init();
}
