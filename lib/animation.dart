import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sos/controller.dart';
import 'package:sos/player.dart';

class AnimationPage extends StatelessWidget {
  final String winner;
  const AnimationPage({super.key, required this.winner});

  @override
  Widget build(BuildContext context) {
    Detail controller = Get.put(Detail());
    return Scaffold(
      backgroundColor: const Color(0xffFFF3E4),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset("assets/animation/Animation - 1717079294240.json"),
          SizedBox(
            height: Get.height * 0.01,
          ),
          Text(
            "$winner is Winner",
            style: const TextStyle(color: Color(0xff483434), fontSize: 25),
          ),
          SizedBox(
            height: Get.height * 0.05,
          ),
          Obx(
            () => InkWell(
              onTap: () {
                Get.offAll(Player());
                controller.change.value = false;
                controller.choice.value = "S";
                controller.gridstate.value = List.filled(42, '');
                controller.turn.value = false;
                controller.value1.value = 0;
                controller.value2.value = 0;
                // controller.sosFound = false;
              },
              child: Material(
                elevation: 10,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: Get.height * 0.05,
                  width: Get.width * 0.25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0xff6B4F4F)),
                  child: const Center(
                    child: Text("New Game",
                        style: TextStyle(color: Colors.white, fontSize: 15)),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
