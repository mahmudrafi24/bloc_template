/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/app_bloc_observer.dart';
import 'package:mygarage/config/dependency/dependency_injection.dart';
import 'package:mygarage/my_app..dart';

  

void main() async {
  Bloc.observer = AppBlocObserver();

  ErrorWidget.builder = (FlutterErrorDetails details) {
    debugPrint('Flutter error: ${details.exception}');
    return const Center(child: Text('Oops, something went wrong'));
  };

  WidgetsFlutterBinding.ensureInitialized();

  await init();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

Future<void> init() async {
  _diInit();
  // await Future.wait([dotenv.load()]);
}

void _diInit() {
  final dI = DependencyInjection();
  dI.dependencies();
}
