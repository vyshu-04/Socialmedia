import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia/providers/user_provider.dart';
import 'package:socialmedia/responsive/mobile_screen_layout.dart';
import 'package:socialmedia/responsive/responsive_layout_screen.dart';
import 'package:socialmedia/responsive/web_screen_layout.dart';
import 'package:socialmedia/screens/login_screen.dart';
import 'package:socialmedia/util/colors.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb){
       await Firebase.initializeApp(
        options:const FirebaseOptions(
          apiKey: 'AIzaSyCelJTv1A-yIfuOrvZkp5ETUjzurX-ACu0', 
          appId: '1:802075446027:web:ed534be237435c5830b00e', 
          messagingSenderId: '802075446027', 
          projectId: 'socialmedia-f9bc0',
          storageBucket: 'socialmedia-f9bc0.firebasestorage.app',
          ),
       );
  }
  else {
    await Firebase.initializeApp();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider(),),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'bubblo',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: mobileBackgroundColor,
        ),
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.active) {
          
              if (snapshot.hasData) {

                return const ResponsiveLayout(
                  mobileScreenLayout: MobileScreenLayout(),
                  webScreenLayout:  WebScreenLayout(),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text('${snapshot.error}'),
                );
              }
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return const LoginScreen();
          },
        ),
      ),
    );
  }
}
