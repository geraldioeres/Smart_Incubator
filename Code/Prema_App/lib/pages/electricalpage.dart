import 'package:circle_progress_bar/circle_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:incubator_mqtt/cards/profilecard.dart';
import 'package:incubator_mqtt/theme/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class ElectricalPage extends StatefulWidget {
  const ElectricalPage({Key? key}) : super(key: key);

  @override
  State<ElectricalPage> createState() => _ElectricalPageState();
}

class _ElectricalPageState extends State<ElectricalPage> {
  double value = 0.82;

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
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Power Mode",
                                  style: GoogleFonts.dmSans(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(
                                  width: 3,
                                ),
                                Image.asset(
                                  "lib/icons/energy.png",
                                  width: 15,
                                  height: 15,
                                  color: Colors.white,
                                )
                              ],
                            ),
                            Text(
                              "Inverter",
                              style: GoogleFonts.dmSans(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 130,
                          height: 80,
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 31),
                                child: Row(
                                  children: [
                                    Text(
                                      "Battery",
                                      style: GoogleFonts.dmSans(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Image.asset(
                                      "lib/icons/batteryLogo.png",
                                      width: 12,
                                      height: 24,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 3,
                              ),
                              Text(
                                "82%",
                                style: GoogleFonts.dmSans(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    height: 1),
                              )
                            ],
                          ),
                        ),
                        Container(
                          width: 200,
                          height: 80,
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Battery Status",
                                style: GoogleFonts.dmSans(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(
                                height: 4,
                              ),
                              Text(
                                "Discharging",
                                style: GoogleFonts.dmSans(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    height: 1),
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
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Charging Mode",
                                  style: GoogleFonts.dmSans(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  "Float",
                                  style: GoogleFonts.dmSans(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      height: 1),
                                ),
                                Divider(
                                  height: 10,
                                  color: Colors.white,
                                  thickness: 2,
                                ),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Voltage",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Image.asset(
                                              "lib/icons/flash.png",
                                              width: 15,
                                              height: 13,
                                              color: Colors.white,
                                            )
                                          ],
                                        ),
                                        Text(
                                          "12.11" + " V",
                                          style: GoogleFonts.dmSans(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 40,
                                    ),
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Current",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Image.asset(
                                              "lib/icons/current.png",
                                              width: 15,
                                              height: 13,
                                              color: Colors.white,
                                            )
                                          ],
                                        ),
                                        Text(
                                          "1.64" + " A",
                                          style: GoogleFonts.dmSans(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Container(
                              width: 100,
                              height: 100,
                              child: CircleProgressBar(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.white.withOpacity(0.2),
                                value: value,
                                child: Center(
                                  child: AnimatedCount(
                                    count: value * 100,
                                    unit: "%",
                                    duration: Duration(milliseconds: 100),
                                    style: GoogleFonts.dmSans(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
