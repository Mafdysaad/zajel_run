import 'package:flutter/material.dart';
import 'package:zajel_run/features/driver/pages/driver_home.dart';

import 'package:zajel_run/core/const/colors/colors_app.dart';

import 'package:zajel_run/l10n/app_localizations.dart';
import 'package:zajel_run/features/passenger/profile/myprofile.dart';

class DriverApp extends StatefulWidget {
  const DriverApp({super.key});

  @override
  State<DriverApp> createState() => _DriverAppState();
}

class _DriverAppState extends State<DriverApp> {
  int currentIndex = 0;
  void onpress() {
    setState(() {
      currentIndex = 0;
    });
  }

  late final List<Widget> pages = [const DriverHome(), const MyProfile()];
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        elevation: 20,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(ColorsApp.bodyColor),
        selectedItemColor: Color(ColorsApp.appBarColor),
        selectedFontSize: 14,
        selectedIconTheme: IconThemeData(size: 35),
        unselectedFontSize: 14,
        unselectedIconTheme: IconThemeData(size: 35),
        unselectedItemColor: Color(ColorsApp.grayColor),
        unselectedLabelStyle: TextStyle(color: Color(ColorsApp.grayColor)),
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: l10n.home,
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: l10n.myTicket,
          ),
        ],
      ),
    );
  }
}
