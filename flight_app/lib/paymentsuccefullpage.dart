import 'package:flight_app/transactiondetailpage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentSuccesfullPage extends StatefulWidget {
  const PaymentSuccesfullPage({super.key});

  @override
  State<PaymentSuccesfullPage> createState() => _PaymentSuccesfullPageState();
}

class _PaymentSuccesfullPageState extends State<PaymentSuccesfullPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(0, 100, 210, 1),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/Group 19 (1).png")),
          const SizedBox(
            height: 50,
          ),
          Text(
            "Order confirmed",
            style: GoogleFonts.inter(
                fontSize: 24, fontWeight: FontWeight.w500, color: Colors.white),
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            "Thank you for your order. You will receive \nemail confirmation shortly.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
          ),
          const SizedBox(
            height: 50,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: GestureDetector(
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
                      builder: (context) => TransactionDetailPage()));
                });
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
                child: Text(
                  "See Details",
                  style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
