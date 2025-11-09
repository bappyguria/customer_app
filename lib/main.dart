// main.dart
import 'package:customer_app/app/data/blocs/auth/auth_bloc.dart';
import 'package:customer_app/app/data/blocs/profile/profile_bloc.dart';
import 'package:customer_app/app/data/repositories/repositore.dart';
import 'package:customer_app/app/ui/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Hive initialize
  await Hive.initFlutter();
  await Hive.openBox('userBox');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LoginBloc(authRepository: AuthRepository()),
        ),
        BlocProvider(create: (_)=> ProfileBloc(authRepository: AuthRepository()))
      ],
      child: MaterialApp(
        title: 'Customer Manager',
        theme: ThemeData(primarySwatch: Colors.deepPurple),
        home: LoginScreen(),
      ),
    );
  }
}
