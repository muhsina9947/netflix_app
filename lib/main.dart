import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:netflix_app/UI/loginpage.dart';
import 'package:netflix_app/bloc/bloc/get_languages_model_bloc.dart';
import 'package:netflix_app/bloc/get_search_model_bloc.dart';
import 'firebase_options.dart';

String basePath = "https://netflix54.p.rapidapi.com";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 898),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) =>
                  GetSearchModelBloc()
                    ..add(FetchGetSearchEvent(language: "en")),
            ),
            BlocProvider(
              create: (context) =>
                  GetLanguagesModelBloc()
                    ..add(FetchGetLanguagesEvent()),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Netflix App',
            theme: ThemeData.dark().copyWith(
              textTheme: GoogleFonts.montserratTextTheme(
                ThemeData.dark().textTheme,
              ),
              inputDecorationTheme: InputDecorationTheme(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colors.grey.shade700,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.white,
                    width: 1.5,
                  ),
                ),
                hintStyle: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),
            ),

           
            home: const LoginPage(),
          ),
        );
      },
    );
  }
}