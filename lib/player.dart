import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sos/home.dart';

class Player extends StatelessWidget {
  TextEditingController player1 = TextEditingController();
  TextEditingController player2 = TextEditingController();
  Player({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF3E4),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.07,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Hey,",
                  style: TextStyle(
                      fontSize: 26,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      height: 1),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "You want",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "to play, SOS",
                  style: TextStyle(
                      fontSize: 30,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      height: 1),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Divider(
                  thickness: 3,
                  color: Colors.purple,
                ),
              ),
              SizedBox(
                height: Get.height * 0.1,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xff483434)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        style: const TextStyle(color: Color(0xffC68B59)),
                        controller: player1,
                        decoration: const InputDecoration(
                            hintText: "Enter Player 1",
                            hintStyle: TextStyle(color: Colors.white),
                            fillColor: Colors.transparent,
                            border: InputBorder.none,
                            filled: true),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xff6B4F4F)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: player2,
                        style: const TextStyle(color: Color(0xffC68B59)),
                        decoration: const InputDecoration(
                            hintText: "Enter Player 2",
                            hintStyle: TextStyle(color: Colors.white),
                            fillColor: Colors.transparent,
                            border: InputBorder.none,
                            filled: true),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.06,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                    child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: () {
                      if (player1.text.isNotEmpty && player2.text.isNotEmpty) {
                        Get.offAll(
                            Home(player1: player1.text, player2: player2.text));
                      } else {
                        Get.snackbar("Alert!!", "Please!!, Enter player name");
                      }
                    },
                    child: Container(
                      height: Get.height * 0.06,
                      width: Get.width * 0.3,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xffEED6C4)),
                      child: const Center(
                        child: Text(
                          "Start",
                          style: TextStyle(color: Colors.black, fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                )),
              ),
              Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(20)),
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
