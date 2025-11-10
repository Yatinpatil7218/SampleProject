import 'package:flight_app/paymentsuccefullpage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PasscodePage extends StatefulWidget {
  const PasscodePage({super.key});

  @override
  State<PasscodePage> createState() => _PasscodePageState();
}

class _PasscodePageState extends State<PasscodePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 70, left: 25, right: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.black,
                size: 30,
              ),
            ),
            const SizedBox(
              height: 80,
            ),
            Text(
              "Passcode",
              style: GoogleFonts.inter(
                  fontSize: 40,
                  fontWeight: FontWeight.w500,
                  color: Colors.black),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "Enter Your Passcode to Proceed the Payment",
              style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(37, 40, 49, 0.7)),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "Forgot passcode?",
              style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue),
            ),
            const SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                ),
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                ),
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                ),
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                ),
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                ),
                Container(
                  width: 50,
                  height: 35,
                  padding:
                      EdgeInsets.only(left: 15, top: 2, right: 5, bottom: 5),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(244, 244, 244, 1),
                  ),
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "__",
                        hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                );

                Future.delayed(Duration(seconds: 2), () {
                  Navigator.of(context).pop();

                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => PaymentSuccesfullPage()));
                });
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blue,
                ),
                child: Text(
                  "Enter",
                  style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
