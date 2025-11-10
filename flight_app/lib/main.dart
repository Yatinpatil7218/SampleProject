
import "package:firebase_auth/firebase_auth.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flight_app/accountpage.dart";
import "package:flight_app/bookingdetailpage.dart";
import "package:flight_app/contactdetailpage.dart";
import "package:flight_app/demo.dart";
import "package:flight_app/homepage.dart";
import "package:flight_app/passcodepage.dart";
import "package:flight_app/passengerdetail.dart";
import "package:flight_app/paymentdetailpage.dart";
import "package:flight_app/paymentsuccefullpage.dart";
import "package:flight_app/searchflight.dart";
import "package:flight_app/selectseatpage.dart";
import "package:flight_app/signinpage.dart";
import "package:flight_app/signuppage.dart";
import "package:flight_app/transactiondetailpage.dart";
import "package:flight_app/transactionpage.dart";
import "package:flutter/material.dart";

void main()async{

  WidgetsFlutterBinding.ensureInitialized();

 await Firebase.initializeApp(

    options: const FirebaseOptions(apiKey: "AIzaSyD9jdb-uCpZMk2iEqiGXO0lEJVUOcZZ_q8", appId: "1:666617842939:android:1bb0d64c00c301afd7745e", messagingSenderId: "666617842939", projectId: "travelapp-753e9"),
  );
  runApp(const MyApp());

}
class MyApp extends StatelessWidget{

  const MyApp({super.key});

  @override
  Widget build(BuildContext context){

    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "FlightBookingApp",
      home:SignInPage()

      
    );


  }

}