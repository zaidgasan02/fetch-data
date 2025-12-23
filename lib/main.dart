import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:taskk1/features/auth/screens/login_screen.dart';
import 'package:taskk1/features/auth/screens/register_screen.dart';
import 'package:taskk1/features/products/screens/add_product.dart';
import 'package:taskk1/features/products/screens/home_screen.dart';
import 'package:taskk1/features/profile/profile_screen.dart';
import 'package:taskk1/firebase_options.dart';
import 'package:taskk1/splash/splash_screen.dart/splash_screen.dart';

import 'package:taskk1/features/products/cubit/products_cubit.dart';
import 'package:taskk1/features/products/repository/products_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductsCubit>(
          create: (_) => ProductsCubit(ProductsRepository())..fetchProducts(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/splash',
        routes: {
          '/': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/home': (_) => const HomeScreen(),
          '/addProduct': (_) => const AddProductScreen(),
          '/profile': (_) => const ProfilePage(),
        },
      ),
    );
  }
}
