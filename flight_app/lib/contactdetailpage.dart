import 'dart:developer';

import 'package:flight_app/contactdetil.dart';
import 'package:flight_app/passengerdetail.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactDetailPage extends StatefulWidget {
  const ContactDetailPage({super.key});

  @override
  State<ContactDetailPage> createState() => _ContactDetailPageState();
}

class _ContactDetailPageState extends State<ContactDetailPage> {
 
 
  TextEditingController name = new TextEditingController();
  TextEditingController email = new TextEditingController();
  TextEditingController country = new TextEditingController();
  TextEditingController phone = new TextEditingController();
  TextEditingController Id = new TextEditingController();



  //Contact obj=new Contact();

  String select = "Oneway";

 // bool savedata = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(top: 80, left: 25, right: 25),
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
              const SizedBox(
                height: 30,
              ),
              Text(
                "Contact Person Details",
                style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                //mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio(
                      value: "Male",
                      groupValue: select,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          select = value!;
                        });
                      }),
                  const Text("Male"),
                  const SizedBox(
                    width: 10,
                  ),
                  Radio(
                      value: "Female",
                      groupValue: select,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          select = value!;
                        });
                      }),
                  const Text("Female")
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 70,
                padding: EdgeInsets.all(10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Color.fromRGBO(13, 22, 52, 0.05))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Full Name",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(37, 40, 49, 0.5)),
                    ),
                    (Contact.savedata)
                        ? Container(
                            height: 29,
                            child: TextField(
                              controller: name,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintStyle: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  )),
                            ),
                          )
                        : Padding(
                          padding:  EdgeInsets.only(top: 2),
                          child: Text(
                              Contact.Name,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                              ),
                            ),
                        )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 70,
                padding: EdgeInsets.all(10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Color.fromRGBO(13, 22, 52, 0.05))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Email Address",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(37, 40, 49, 0.5)),
                    ),
                  (Contact.savedata)?  Container(
                      height: 29,
                      child: TextField(
                        controller: email,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )),
                      ),
                    ):Padding(
                          padding:  EdgeInsets.only(top: 2),
                          child: Text(
                              Contact.Email,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                              ),
                            ),
                        )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 70,
                padding: EdgeInsets.all(10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Color.fromRGBO(13, 22, 52, 0.05))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Country code",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(37, 40, 49, 0.5)),
                    ),
                   (Contact.savedata)? Container(
                      height: 29,
                      child: TextField(
                        controller: country,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )),
                      ),
                    ):Padding(
                          padding:  EdgeInsets.only(top: 2),
                          child: Text(
                              Contact.code,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                              ),
                            ),
                        )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 70,
                padding: EdgeInsets.all(10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Color.fromRGBO(13, 22, 52, 0.05))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 
                    Text(
                      "Phone number",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(37, 40, 49, 0.5)),
                    ),
                    
                 (Contact.savedata)?   Container(
                      height: 29,
                      child: TextField(
                        controller: phone,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )),
                      ),
                    ):Padding(
                          padding:  EdgeInsets.only(top: 2),
                          child: Text(
                              Contact.PhoneNumber,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                              ),
                            ),
                        )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 70,
                padding: EdgeInsets.all(10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Color.fromRGBO(13, 22, 52, 0.05))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ID card number",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(37, 40, 49, 0.5)),
                    ),
                  (Contact.savedata)?  Container(
                      height: 29,
                      child: TextField(
                        controller: Id,
                       keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintStyle: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )),
                      ),
                    ):Padding(
                          padding:  EdgeInsets.only(top: 2),
                          child: Text(
                              Contact.idCard,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                              ),
                            ),
                        )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                "This contact is for e-ticket and refund/rescheduling",
                style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color.fromRGBO(128, 128, 128, 1)),
              ),
              const SizedBox(
                height: 25,
              ),
              GestureDetector(
                onTap: () {
                  
                  Contact.svaeData(name: name.text.trim(),email: email.text.trim(),Code: country.text.trim(),phonenumber: phone.text.trim(),IdCard: Id.text.trim(),Savedata: false);

                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(),
                      content: Text(
                        "Data is Saved !",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      )));
                  setState(() {

                    
                  });

                   showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      },
                    );


                    Future.delayed
                    (Duration(seconds: 2),(){
                      
                     Navigator.of(context).pop();

                     Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Passengerpage()));
                    
                      
                    
                    });

                  // log("Name :${obj.Name}");
                  //  log("Email :${obj.Email}");
                  //   log("Code :${obj.code}");
                  //    log("Phone :${obj.PhoneNumber}");
                  //     log("IdCard :${obj.idCard}");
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
                    "Save changes",
                    style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white),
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
