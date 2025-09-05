import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:incubator_mqtt/pages/electricalpage.dart';
import 'package:incubator_mqtt/pages/incubatorpage.dart';
import 'package:incubator_mqtt/theme/colors.dart';

class MainHomePage extends StatefulWidget {
  const MainHomePage({Key? key}) : super(key: key);

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _pageIndex = 0;
  final _tabList = [
    IncubatorPage(),
    ElectricalPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _tabList.elementAt(_pageIndex),
          Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 20.0, horizontal: 95.0),
            child: Container(
              child: Align(
                alignment: const Alignment(0.0, 1.0),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(20),
                  ),
                  child: BottomNavigationBar(
                    backgroundColor: Colors.white,
                    currentIndex: _pageIndex,
                    onTap: (int index) {
                      setState(() {
                        _pageIndex = index;
                      });
                    },
                    iconSize: 25,
                    selectedItemColor: secondary,
                    unselectedItemColor: Colors.grey[300],
                    showSelectedLabels: true,
                    showUnselectedLabels: false,
                    selectedLabelStyle: GoogleFonts.dmSans(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    items: [
                      BottomNavigationBarItem(
                        icon: Image.asset('lib/icons/thermometer.png', color: _pageIndex == 0? secondary : Colors.grey, height: 25,),
                        label: "Incubator",
                      ),
                      BottomNavigationBarItem(
                        icon: Image.asset('lib/icons/bolt.png', color: _pageIndex != 0? secondary : Colors.grey, height: 25,),
                        label: "Electrical",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
