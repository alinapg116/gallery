import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery/core/auth/auth_service.dart';
import 'package:gallery/features/gallery/data/repository/photo_repository.dart';
import 'package:gallery/features/gallery/presentation/gallery_page.dart';
import 'package:gallery/features/gallery/presentation/new/new_page.dart';
import 'package:gallery/features/gallery/presentation/popular/popular_page.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  final authService = AuthService();
  await authService.login(); 

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthService>.value(
          value: authService,
        ),
        RepositoryProvider<PhotoRepository>(
          create: (context) => PhotoRepository(
            context.read<AuthService>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/gallery',
      routes: {
        '/new': (context) => const NewPage(),
        '/popular': (context) => const PopularPage(),
        '/gallery': (context) => const GalleryPage(),
      },
    );
  }
}
