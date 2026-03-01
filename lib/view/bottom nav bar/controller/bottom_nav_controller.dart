import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/view/chat/view/chat_screen.dart';
import 'package:lokta/view/my%20products/view/show_my_products.dart';
import 'package:lokta/view/profile/view/profile_screen.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import '../../home/view/home_screen.dart';

class BottomNavBarController extends GetxController {
  int page = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    const ChatScreen(),
    ShowMyProducts(),
    ProfileScreen(),
  ];
  bool isConnected = false;
  final List<GlobalKey<NavigatorState>> navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  late PusherChannelsFlutter pusher;

  void onTap(int index) {
    if (index != page) {
      page = index;
      update();
    }
  }
}
