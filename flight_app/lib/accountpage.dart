import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {

  bool  isSwitched=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 240,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40)),
                    color: Colors.blue),
                child: Padding(
                  padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "My Profile",
                        style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/Ellipse 53.png",
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Jos Creative",
                                //  maxLines: 1,
                                style: GoogleFonts.inter(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "josphamdes@gmail.com",
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "+1 654 785 4462",
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          Icon(
                            Icons.edit_square,
                            color: Colors.white,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            
            
              Positioned(
                top: MediaQuery.of(context).size.height * 0.275,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/Navigation.png"),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "My Order",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                    ],
                  ),


                ),
              ),


                Positioned(
                top: MediaQuery.of(context).size.height * 0.35,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/Navigation2.png"),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "My Voucher",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),
                     
                    ],
                  ),


                ),
              ),


              //third


                Positioned(
                top: MediaQuery.of(context).size.height * 0.431,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.wallet_rounded,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Payment Methods",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                       Spacer(),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                     
                    ],
                  ),


                ),
              ),

              //fourth

              
                Positioned(
                top: MediaQuery.of(context).size.height * 0.51,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.person_add_alt_1,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Invite Friends",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                      const  Spacer(),
                     const  Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                     
                    ],
                  ),


                ),
              ),


              //fifth 
              Positioned(
                top: MediaQuery.of(context).size.height * 0.59,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.qr_code_scanner,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Quick Login",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                      const  Spacer(),
                     Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: isSwitched,
                        activeColor: Colors.white,
                        activeTrackColor: Colors.blue,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey[400],
                        onChanged: (value) {
                          setState(() {
                            isSwitched = value;
                          });
                        },
                      ),
                    )
                     
                    ],
                  ),


                ),
              ),


              //sixth

            Positioned(
                top: MediaQuery.of(context).size.height * 0.67,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.question_mark_outlined,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "My Order",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                      const  Spacer(),
                     const  Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                     
                    ],
                  ),


                ),
              ),

              
              //seventh
              Positioned(
                top: MediaQuery.of(context).size.height * 0.75,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.settings,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Setting ",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                      const  Spacer(),
                     const  Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                     
                    ],
                  ),


                ),
              ),



              //Eight


              Positioned(
                top: MediaQuery.of(context).size.height * 0.84,
                left: 30,
                right: 30,
                child: Container(
                  height: 80,
                  
                  decoration:const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey, // Or any color you prefer
                        width: 1.0, // Thickness of the border
                      ),
                    ),
                    
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.logout,color: Colors.blue,),
                      const SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Log Out",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),

                      const  Spacer(),
                     const  Icon(
                        Icons.arrow_forward_ios,
                        color: Color.fromRGBO(205, 212, 211, 1),
                      ),
                     
                    ],
                  ),


                ),
              ),






            ],
          ),

          
        ],
      ),
    );
  }
}
