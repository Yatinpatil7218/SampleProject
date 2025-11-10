import 'dart:developer';

import 'package:flight_app/contactdetailpage.dart';
import 'package:flutter/material.dart';

class Demo extends StatefulWidget {
  const Demo({super.key});

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 100,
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

                // Simulate a delay, then navigate (or do your actual logic)
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pop(context); // Close the loading dialog

                  // Then navigate or do your action
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const ContactDetailPage(),
                  ));
                });
              },
              child: Container(
                width: 100,
                height: 100,
                color: Colors.amber,
                child: Text("Click"),
              )),
        ],
      ),
    );
  }
}
