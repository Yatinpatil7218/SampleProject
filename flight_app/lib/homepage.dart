import 'package:flight_app/accountpage.dart';
import 'package:flight_app/searchflight.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String select = "Oneway";

  bool home=true;
  bool transaction=false;
  bool account=false;

  TextEditingController travle=new TextEditingController();
  TextEditingController date=new TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(0, 100, 210, 1),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                // color: Colors.amber,
              ),
              Positioned(
                left: 30,
                top: 80,
                child: Row(
                  //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(
                      width: 70,
                    ),
                    Text(
                      "Search Flights",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                  left: 30,
                  top: 180,
                  child: Text(
                    "Discover",
                    style: GoogleFonts.inter(
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                        color: Colors.white),
                  )),
              Positioned(
                  left: 30,
                  top: 220,
                  child: Text(
                    "a new world",
                    style: GoogleFonts.inter(
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                        color: Colors.white),
                  )),
              Positioned(
                  top: 300,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30)),
                        color: Colors.white),
                    child: Padding(
                      padding:
                          const EdgeInsets.only(top: 7, left: 20, right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            //mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Radio(
                                  value: "One way",
                                  groupValue: select,
                                  activeColor: Colors.blue,
                                  onChanged: (value) {
                                    setState(() {
                                      select = value!;
                                    });
                                  }),
                              const Text("One way"),
                              const SizedBox(
                                width: 10,
                              ),
                              Radio(
                                  value: "Round Trip",
                                  groupValue: select,
                                  activeColor: Colors.blue,
                                  onChanged: (value) {
                                    setState(() {
                                      select = value!;
                                    });
                                  }),
                              const Text("Round Trip")
                            ],
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "From",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                                const SizedBox(
                                  height: 7,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 55,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: const Color.fromRGBO(245, 246, 246, 1)),
                                  child: Row(
                                    children: [
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      const Icon(
                                        Icons.flight_takeoff,
                                        color: Colors.blue,
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Text(
                                        "New York, USA",
                                        style: GoogleFonts.inter(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 7,
                                ),
                                 Row(
                                  children: [
                                     Text( "To",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),

                                const Spacer(),
                                    const Icon(Icons.swap_vert_outlined),
                                  ],
                                ),

                                  const SizedBox(
                                  height: 7,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 55,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: const Color.fromRGBO(245, 246, 246, 1)),
                                  child: Row(
                                    children: [
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      const Icon(
                                        Icons.flight_land,
                                        color: Colors.blue,
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Text(
                                        "Da Nang, Vietnam",
                                        style: GoogleFonts.inter(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      )
                                    ],
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                  Text(
                                  "Departure Date",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                                const SizedBox(
                                  height: 7,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 55,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: const Color.fromRGBO(245, 246, 246, 1)),
                                  child:TextField(
                                    controller: date,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(vertical: 16), 
                                      
                                      prefixIcon: GestureDetector(
                                        onTap: ()async{
                                      DateTime? pickedDate   =await showDatePicker(context: context, firstDate: DateTime(2010), lastDate: DateTime(2012));

                                      String realDate= DateFormat('d MMMM y').format(pickedDate!);
                                      date.text=realDate;

                                        },
                                        child: Icon(Icons.calendar_month_sharp,color: Colors.blue,size: 30,)),
                                      
                                    hintStyle: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black
                                    )
                                    ),
                                  )
                                ),


                                 const SizedBox(
                                  height: 10,
                                ),

                                  Text(
                                  " Travelers",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                                const SizedBox(
                                  height: 7,
                                ),
                                GestureDetector(
                                  onTap: (){

                                    String str=travle.text;
                                    travle.text=str;
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 55,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromRGBO(245, 246, 246, 1)),
                                    child:  TextField(
                                      controller: travle,
                                     decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(vertical: 16), 
                                      border: InputBorder.none,
                                      prefixIcon: Icon(Icons.person_rounded,size: 30,  color: Colors.blue,),
                                  
                                      hintStyle: GoogleFonts.inter(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black
                                      ),
                                     ),
                                      
                                    )
                                  ),
                                ),
                                const SizedBox(
                                  height: 22,
                                ),


                                GestureDetector(
                                  onTap: (){

                                    Navigator.of(context).push(MaterialPageRoute(builder: (context){
                                      return SearchFlight();
                                    }));
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 55,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.blue,
                                    ),
                                  
                                    child: Text("Search flights",style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white
                                    ),),
                                  ),
                                ),

                                const SizedBox(
                                  height: 20,
                                ),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                
                                    Column(
                                      children: [
                                        GestureDetector(
                                          onTap: (){
                                            if(!home){
                                              home=true;
                                              transaction=false;
                                              account=false;
                                              setState(() {
                                                
                                              });
                                            }
                                          },
                                          child: Icon(Icons.home,color:(home)? Colors.blue:const Color.fromARGB(255, 235, 223, 223),size: 30,)),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                         (home)?  Text("Home",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black
                                        ),):Text("Home",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color:const Color.fromARGB(255, 235, 223, 223)
                                        ),)
                                      ],
                                    ),
                                
                                     Column(
                                      children: [
                                        GestureDetector(
                                          onTap: (){

                                            if(!transaction){
                                              transaction=true;
                                              home=false;
                                              account=false;
                                              setState(() {
                                                
                                              });
                                            }
                                          },
                                          child: Icon(Icons.wallet ,color:(transaction)? Colors.blue:const Color.fromARGB(255, 235, 223, 223),size: 30,)),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        (transaction)?  Text("Transaction",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black
                                        ),):Text("Transaction",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color:const Color.fromARGB(255, 235, 223, 223)
                                        ),)
                                      ],
                                    ),
                                
                                     Column(
                                      children: [
                                        GestureDetector(
                                          onTap: (){

                                            if(!account){
                                              account=true;
                                              home=false;
                                              transaction=false;

                                              setState(() {
                                                
                                              });

                                              Navigator.of(context).push(MaterialPageRoute(builder: (context){
                                                return AccountPage();
                                              }));
                                            }
                                          },
                                          child: Icon(Icons.person,color:(account)? Colors.blue :const Color.fromARGB(255, 235, 223, 223),size: 30,)),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                      (account)?  Text("Account",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black
                                        ),):Text("Account",style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color:const Color.fromARGB(255, 235, 223, 223)
                                        ),)
                                      ],
                                    )
                                  ],
                                )

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ))
            ],
          )
        ],
      ),
    );
  }
}
