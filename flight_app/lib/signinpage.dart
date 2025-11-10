

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flight_app/homepage.dart';
import 'package:flight_app/signuppage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {

  TextEditingController Email=new TextEditingController();
  TextEditingController Pass=new TextEditingController();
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
          
              Text("Sign In",style: GoogleFonts.inter(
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
                height: 35,
              ),
          
              Text("EMAIL",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
              TextField(
                controller: Email,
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
                height: 30,
              ),
          
               Text("PASSWORD",style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                 color: Color.fromRGBO(128, 128, 128, 1)
          
              ),),
          
               TextField(
                controller: Pass,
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
                height: 35,
              ),
          
              GestureDetector(
                onTap: ()async{
                  if(Email.text.trim().isNotEmpty && Pass.text.trim().isNotEmpty){
                    bool check=true;
                    try{

                     await FirebaseAuth.instance.signInWithEmailAndPassword(email: Email.text.trim(), password: Pass.text.trim());
                     
                     } on FirebaseAuthException catch(e){
                      check=false;

                      ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text(e.toString())));
                     }

                     Email.clear();
                     Pass.clear();

                    if(check){

                       ScaffoldMessenger.of(context).showSnackBar( SnackBar(
                      content:Text("Sign In Successfully",style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(),
                       ));

                       Navigator.of(context).push(MaterialPageRoute(builder: (context){
                        return HomePage();
                       }));
                    }
                    else{

                        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
                      content:Text("Not Succefully log in ",style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(),
                       ));


                    }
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
                      Text("Sign in",style: GoogleFonts.inter(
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
                child: Text("Or Sign In With",style: GoogleFonts.inter(
                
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
                  Text("Don’t Have an Account?",style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black
              
                  ),),
          
                  const SizedBox(
                    width: 5,
                  ),
          
                  GestureDetector(
                    onTap: (){

                      Navigator.of(context).push(MaterialPageRoute(builder: (context){
                        return const SignUpPage();
                      }));
                    },
                    child: Text("Sign Up",style: GoogleFonts.inter(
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