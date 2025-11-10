import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flight_app/logindata.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {


  TextEditingController name=new TextEditingController();
  TextEditingController email=new TextEditingController();
  TextEditingController phone=new TextEditingController();
  TextEditingController pass=new TextEditingController();
  @override
  Widget build(BuildContext context) {
      return Scaffold(

      body: Padding(
        padding:  EdgeInsets.only(top: 100,left: 30,right: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          
            children: [
          
              Icon(Icons.arrow_back,size: 30,),
          
              const SizedBox(
                height: 30,
              ),
          
              Text("Sign Up",style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 40,
                color: Colors.black,
              ),),
          
          
              Text("Start Your Journey with affordable price",style: GoogleFonts.inter(
          
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(128, 128, 128, 1)
              ),),


              const SizedBox(
                height: 25,
              ),
          
               Text("Name",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
          
               TextField(
                controller: name,
                decoration: InputDecoration(
                  hintText: "Enter Your Name",
                  hintStyle: GoogleFonts.inter(
          
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black
          
                  )
                  
                ),
              ),
          
          
              const SizedBox(
                height: 25,
              ),
          
              Text("EMAIL",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
              TextField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Enter Your Email",
                  hintStyle: GoogleFonts.inter(
          
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black
          
                  )
                  
                ),
              ),
          
              const SizedBox(
                height: 25,
              ),
          
               Text("PASSWORD",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
          
               TextField(
                controller: pass,
                decoration: InputDecoration(
                  hintText: "Enter Your Password",
                  hintStyle: GoogleFonts.inter(
          
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black
          
                  )
                  
                ),
              ),


              const SizedBox(
                height: 25,
              ),
          
               Text("Phone Number ",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
          
               TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Enter Phone Number",
                  hintStyle: GoogleFonts.inter(
          
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black
          
                  )
                  
                ),
              ),
          
          
              const SizedBox(
                height: 35,
              ),


          
              GestureDetector(
                onTap: ()async{

                  if(email.text.trim().isNotEmpty && pass.text.trim().isNotEmpty){

                    try{

                      await  FirebaseAuth.instance.createUserWithEmailAndPassword(email: email.text.trim(), password: pass.text.trim());
                       log("vbriej fv fjkv jkv fjkv v");

                    } on FirebaseAuthException catch(e){
                        log("vbriej fv fjkv jkv fjkv v");
                      ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text(e.toString())));
                    }


                    //save the data
                    LoginData.loginSavedata(email: email.text.trim(), name: name.text.trim(), PhoneNumber: phone.text.trim(), ischeck: true);

                    log("data is :::::${LoginData.Name}");

                    log("uiebcuiebcubiaucbesaiucbaeubskcbaukcbukcbes");
                    email.clear();
                    pass.clear();

                    ScaffoldMessenger.of(context).showSnackBar( SnackBar( 
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(),
                      content: Text("Sign Up Successfully",style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),),
                      
                      ));

                      // Navigator.of(context).pop();
                  }

                },
                child: Container(
                          
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                 // alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blue
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Sign Up",style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white
                      ),),
                      
                      const SizedBox(
                        width: 10,
                      ),
                          
                      Icon(Icons.verified_rounded,color: Colors.white,),
                    ],
                  ),
                ),
              ),
          
              const SizedBox(
                height: 25,
              ),
          
              
              Center(
                child: Text("Or Sign Up With",style: GoogleFonts.inter(
                
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(37, 40, 49, 0.7)
                ),),
              ),
          
              const SizedBox(
                height: 25,
              ),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          
                children: [
          
                  Container(
                    width: 99,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color.fromRGBO(242, 243, 246, 1),
                    ),
                    child: Icon(Icons.facebook,size: 30,),
                  ),
          
                  // const SizedBox(
                  //   width: 10,
                  // ),
          
                  
                  Container(
                    width: 99,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color.fromRGBO(242, 243, 246, 1),
                    ),
                    child: Image.asset("assets/Group (2).png"),
                  ),
          
                   
                  Container(
                    width: 99,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color.fromRGBO(242, 243, 246, 1),
                    ),
                    child: Icon(Icons.apple,size:30 ,)
                  )
                ],
              ),
          
              const SizedBox(
                height: 25,
              ),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?",style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black
              
                  ),),
          
                  const SizedBox(
                    width: 5,
                  ),
          
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).pop();
                    },
                    child: Text("Sign in",style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.blue
                    
                    ),),
                  )
                ],
              )
          
          
          
              
            ],
          ),
        ),
      ),
    );
 
 
  }
}