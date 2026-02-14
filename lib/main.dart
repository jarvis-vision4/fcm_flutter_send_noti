import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:send_notification/config/messaging_config.dart';
import 'package:send_notification/ui/product_details_screen.dart';


import 'firebase_options.dart';
import 'services/send_notification_service.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  MessagingConfig.initFirebaseMessaging();
  FirebaseMessaging.onBackgroundMessage(MessagingConfig.messageHandler);
  runApp(const MyApp());
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FCM Example',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => HomeScreen(),
        '/product_details': (context) => ProductDetailsScreen(productId: ""),
      },

    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    FirebaseMessaging
        .instance
        .getToken()
        .then((value)=>print("Token : $value"));
    return Scaffold(
      appBar: AppBar(
        title: const Text('FCM Example'),
      ),
      body: Column(
        children: [
          Center(
            child: Text('Push Notifications with FCM'),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                sendNotification(
                    token: "fdatkvkQRzeCWB6R2uAd7z:APA91bFC9ScRRoHunoAs-A1lEHb22JNbsE_btTzwZq47hKzb5IMaqHlIoXBkZV9L5Q28fI9C2roSWmaL5XI32ZAQtNw-7J2CWoGlDRQQyZ5-qAejeM5kVIw",
                    title: 'Hello Abdallah!',
                    body: 'This is a new test notification.',
                    data: {
                      "route": "/product_details",
                      "id": "120",
                    });

              },
              child: Text('Send Notification'),
            ),
          )
        ],
      ),
    );
  }
}
