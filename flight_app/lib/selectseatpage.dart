import 'package:flight_app/paymentdetailpage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slide_to_act/slide_to_act.dart';

class SelectSeatPage extends StatefulWidget {
  const SelectSeatPage({super.key});

  @override
  State createState() => _SelectSeatPage();
}

class _SelectSeatPage extends State {
  final GlobalKey<SlideActionState> _key = GlobalKey();
  List<List<bool>> seatSelected =
      List.generate(8, (row) => List.generate(7, (col) => false));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 70, left: 25, right: 25),
        child: SingleChildScrollView(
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
              const SizedBox(height: 30),
              Text(
                "Passenger Info",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                    color: Colors.black),
              ),
              const SizedBox(height: 20),

              // Flight info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Wed, OCT 26 2022",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Color.fromRGBO(37, 40, 49, 0.5)),
                      ),
                      Text(
                        "New York, USA",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      Text(
                        "(LCA)",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Color.fromRGBO(37, 40, 49, 0.5)),
                      ),
                    ],
                  ),
                  Container(
                    width: 70,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      color: Colors.blue,
                    ),
                    child: Image.asset("assets/airplanemode_active.png"),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "9.33 PM",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Color.fromRGBO(37, 40, 49, 0.5)),
                      ),
                      Text(
                        "Danang, VIE",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      Text(
                        "(DAD)",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Color.fromRGBO(37, 40, 49, 0.5)),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Container(
                height: 460,
                padding: EdgeInsets.only(
                  top: 10,
                  bottom: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color.fromRGBO(242, 243, 246, 1),
                ),
                child: Column(
                  children: [
                    // Seat column labels
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(7, (index) {
                        return Text(
                          String.fromCharCode(65 + index),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        );
                      }),
                    ),
                    //  const SizedBox(height: 10),

                    // Seat Grid
                    Container(
                      height: 380,
                      child: Flexible(
                        child: ListView.builder(
                          itemCount: 8,
                          itemBuilder: (context, rowIndex) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: List.generate(7, (seatIndex) {
                                  bool isSelected =
                                      seatSelected[rowIndex][seatIndex];

                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        seatSelected[rowIndex][seatIndex] =
                                            !seatSelected[rowIndex][seatIndex];
                                      });
                                    },
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? Colors.blue
                                            : Colors.transparent,
                                        border: Border.all(color: Colors.blue),
                                      ),
                                      child: isSelected
                                          ? Icon(Icons.check,
                                              size: 16, color: Colors.white)
                                          : null,
                                    ),
                                  );
                                }),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Seat legends
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text("SELECTED"),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.blue),
                              ),
                            ),
                            SizedBox(width: 5),
                            Text("AVAILABLE"),
                          ],
                        ),
                        const Row(
                          children: [
                            Icon(Icons.close, color: Colors.grey, size: 16),
                            SizedBox(width: 5),
                            Text("NOT AVAILABLE"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),

              // Selected Seat display
              const Text(
                "Selected Seat:",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (int row = 0; row < seatSelected.length; row++)
                    for (int col = 0; col < seatSelected[row].length; col++)
                      if (seatSelected[row][col])
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.person, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text(
                                "#${row + 1} ${String.fromCharCode(65 + col)}",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 6),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    seatSelected[row][col] = false;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: const BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.remove,
                                      color: Colors.white, size: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                ],
              ),

              const SizedBox(
                height: 30,
              ),

              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SlideAction(
                    key: _key,
                    outerColor: Colors.blue.shade100,
                    innerColor: Colors.blue,
                    sliderButtonIcon:
                        const Icon(Icons.double_arrow, color: Colors.white),
                    text: "Slide to Book",
                    textStyle: const TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    elevation: 2,
                    borderRadius: 50,
                    onSubmit: () {
                      // Add your booking logic here
                      showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context).viewInsets.bottom,
                                  left: 20,
                                  right: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Center(
                                    child: Container(
                                      width: 100,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                          color:
                                              Color.fromRGBO(218, 220, 226, 1)
                                          // color: Colors.black
                                          ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 35,
                                  ),
                                  Text(
                                    "Double Check Your\n Bookings",
                                    style: GoogleFonts.inter(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    "Please before you proceed to payment, make sure your data is correct.",
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(128, 128, 128, 1),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Container(
                                    height: 140,
                                    width: MediaQuery.of(context).size.width,
                                    padding: EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: const Color.fromRGBO(
                                                13, 22, 52, 0.05))),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "1. Matt Murdock",
                                              style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                  color: const Color.fromRGBO(
                                                      37, 40, 49, 0.5)),
                                            ),
                                            Spacer(),
                                            Text(
                                              "Rp 210.000",
                                              style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                  color: const Color.fromRGBO(
                                                      37, 40, 49, 0.5)),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 30,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "Total ",
                                              style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                  color: const Color.fromRGBO(
                                                      37, 40, 49, 0.5)),
                                            ),
                                            Spacer(),
                                            Text(
                                              "Rp 210.000",
                                              style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                  color: Colors.black),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 40,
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

                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    paymentDetailPage()));
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height: 50,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color: Colors.blue),
                                      child: Text(
                                        "Save Changes",
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          });
                      Future.delayed(const Duration(seconds: 1), () {
                        _key.currentState?.reset(); // Optional: reset slide
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
