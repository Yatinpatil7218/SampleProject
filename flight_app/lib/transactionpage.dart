import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  bool home = true;
  bool transaction = false;
  bool account = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 60, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
                onTap: (){
                        Navigator.of(context).pop();
                      },
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.black,
                size: 30,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "Transaction",
              style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.black),
            ),
            const SizedBox(
              height: 20,
            ),
            Center(child: Image.asset("assets/Group 11.png")),
            const SizedBox(
              height: 60,
            ),
            Center(
              child: Text(
                "Let’s go somewhere",
                style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Center(
              child: Text(
                "After book a trip you can manage orders and see E-ticket here.",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(80, 83, 83, 1)),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.blue,
              ),
              child: Text(
                "Book a trip",
                //  textAlign: TextAlign.center,

                style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white),
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    GestureDetector(
                        onTap: () {
                          if (!home) {
                            home = true;
                            transaction = false;
                            account = false;
                            setState(() {});
                          }
                        },
                        child: Icon(
                          Icons.home,
                          color: (home)
                              ? Colors.blue
                              : const Color.fromARGB(255, 235, 223, 223),
                          size: 30,
                        )),
                    const SizedBox(
                      height: 5,
                    ),
                    (home)
                        ? Text(
                            "Home",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          )
                        : Text(
                            "Home",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color:
                                    const Color.fromARGB(255, 235, 223, 223)),
                          )
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                        onTap: () {
                          if (!transaction) {
                            transaction = true;
                            home = false;
                            account = false;
                            setState(() {});
                          }
                        },
                        child: Icon(
                          Icons.wallet,
                          color: (transaction)
                              ? Colors.blue
                              : const Color.fromARGB(255, 235, 223, 223),
                          size: 30,
                        )),
                    const SizedBox(
                      height: 5,
                    ),
                    (transaction)
                        ? Text(
                            "Transaction",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          )
                        : Text(
                            "Transaction",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color:
                                    const Color.fromARGB(255, 235, 223, 223)),
                          )
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                        onTap: () {
                          if (!account) {
                            account = true;
                            home = false;
                            transaction = false;

                            setState(() {});
                          }
                        },
                        child: Icon(
                          Icons.person,
                          color: (account)
                              ? Colors.blue
                              : const Color.fromARGB(255, 235, 223, 223),
                          size: 30,
                        )),
                    const SizedBox(
                      height: 5,
                    ),
                    (account)
                        ? Text(
                            "Account",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          )
                        : Text(
                            "Account",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color:
                                    const Color.fromARGB(255, 235, 223, 223)),
                          )
                  ],
                )
              ],
            ),

            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
