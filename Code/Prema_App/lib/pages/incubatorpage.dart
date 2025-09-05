import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:incubator_mqtt/cards/profilecard.dart';
import 'package:incubator_mqtt/theme/colors.dart';
import 'package:intl/intl.dart';

class IncubatorPage extends StatefulWidget {
  const IncubatorPage({Key? key}) : super(key: key);

  @override
  State<IncubatorPage> createState() => _IncubatorPageState();
}

class _IncubatorPageState extends State<IncubatorPage> {
  String dateData = DateFormat("yyyy-MM-dd").format(DateTime.now());
  String timeData = DateFormat("HH:mm:ss").format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 5.0),
          child: Column(
            children: [
              ProfileCard(),
              Container(
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        "Incubator Environment Status",
                        style: GoogleFonts.dmSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: textGrey,
                        ),
                      ),
                    ),
                    Divider(
                      color: Colors.grey[300],
                      indent: 10,
                      endIndent: 10,
                      thickness: 3,
                      height: 20,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 165,
                          height: 95,
                          decoration: BoxDecoration(
                            color: secondary,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 0,
                                blurRadius: 2,
                                offset: Offset(0, 4),
                              )
                            ],
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 20, top: 8),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Incubator",
                                          style: GoogleFonts.dmSans(
                                              fontSize: 14,
                                              color: Colors.white,
                                              height: 0),
                                        ),
                                        Text(
                                          "Temperature",
                                          style: GoogleFonts.dmSans(
                                            height: 0,
                                            fontSize: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Image.asset(
                                      "lib/icons/heat.png",
                                      width: 35,
                                      height: 35,
                                      color: Colors.white,
                                    )
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "29.3",
                                    style: GoogleFonts.dmSans(
                                      fontSize: 38,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text(
                                    "\u2103",
                                    style: GoogleFonts.dmSans(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        Container(
                          width: 165,
                          height: 95,
                          decoration: BoxDecoration(
                            color: secondary,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 0,
                                blurRadius: 2,
                                offset: Offset(0, 4),
                              )
                            ],
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 25, top: 12),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Humidity",
                                          style: GoogleFonts.dmSans(
                                              fontSize: 18,
                                              color: Colors.white,
                                              height: 0),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Image.asset(
                                      "lib/icons/humidity.png",
                                      width: 30,
                                      height: 30,
                                      color: Colors.white,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 3,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "60",
                                    style: GoogleFonts.dmSans(
                                      fontSize: 38,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text(
                                    "%",
                                    style: GoogleFonts.dmSans(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: secondary,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 0,
                            blurRadius: 2,
                            offset: Offset(0, 4),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(7.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              "lib/icons/lamp.png",
                              width: 90,
                              height: 90,
                              color: Colors.white,
                            ),
                            Column(
                              children: [
                                Text(
                                  "Phototherapy Intensity",
                                  style: GoogleFonts.dmSans(
                                      fontSize: 16,
                                      color: Colors.white,
                                      height: 2),
                                ),
                                Text(
                                  "30.2",
                                  style: GoogleFonts.dmSans(
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      height: 1),
                                ),
                                Text(
                                  "Duration",
                                  style: GoogleFonts.dmSans(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "lib/icons/clockLogo.png",
                                      width: 15,
                                      height: 15,
                                      color: Colors.white,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      "23:59:59",
                                      style: GoogleFonts.dmSans(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
