import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/messages_screen.dart';
import 'screens/calls_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/create_post_screen.dart';
import 'screens/post_detail_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/colleagues_screen.dart';

class BraveApp extends StatelessWidget {
  const BraveApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider.mock()),
      ],
      child: MaterialApp(
        title: 'Brave',
        debugShowCheckedModeBanner: false,
        theme: BraveTheme.lightTheme,
        darkTheme: BraveTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          LoginScreen.routeName: (_) => const LoginScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          MessagesScreen.routeName: (_) => const MessagesScreen(),
          CallsScreen.routeName: (_) => const CallsScreen(),
          NotificationsScreen.routeName: (_) => const NotificationsScreen(),
          ProfileScreen.routeName: (_) => const ProfileScreen(),
          CreatePostScreen.routeName: (_) => const CreatePostScreen(),
          PostDetailScreen.routeName: (_) => const PostDetailScreen(),
          ChatScreen.routeName: (_) => const ChatScreen(),
          ColleaguesScreen.routeName: (_) => const ColleaguesScreen(),
        },
      ),
    );
  }
}
