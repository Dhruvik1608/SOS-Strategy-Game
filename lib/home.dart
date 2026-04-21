import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sos/animation.dart';
import 'package:sos/controller.dart';
import 'package:sos/player.dart';

class Home extends StatelessWidget {
  final String player1;
  final String player2;

  const Home({super.key, required this.player1, required this.player2});

  @override
  Widget build(BuildContext context) {
    Detail controller = Get.put(Detail());
    return Scaffold(
      backgroundColor: const Color(0xffFFF3E4),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: Get.height * 0.04,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(12),
                    child: Obx(
                      () => AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.065,
                        width: Get.width * 0.33,
                        decoration: BoxDecoration(
                            color: controller.turn.value
                                ? const Color(0xff483434)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12)),
                        child: FittedBox(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Text(
                                player1,
                                style: const TextStyle(
                                  color: Color(0xffC68B59),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Obx(
                    () => Material(
                      elevation: 8,
                      borderRadius: BorderRadius.circular(12),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.065,
                        width: Get.width * 0.15,
                        decoration: BoxDecoration(
                            color: controller.turn.value
                                ? const Color(0xff483434)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12)),
                        child: FittedBox(
                          child: Center(
                              child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(
                              controller.value1.value.toString(),
                              style: const TextStyle(
                                color: Color(0xffC68B59),
                              ),
                            ),
                          )),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child: Row(
              children: [
                SizedBox(
                  width: Get.width * 0.377,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Obx(
                    () => Material(
                      elevation: 8,
                      borderRadius: BorderRadius.circular(12),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.065,
                        width: Get.width * 0.15,
                        decoration: BoxDecoration(
                            color: controller.turn.value
                                ? Colors.transparent
                                : const Color(0xff483434),
                            borderRadius: BorderRadius.circular(12)),
                        child: FittedBox(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Text(
                                controller.value2.value.toString(),
                                style: const TextStyle(
                                  color: Color(0xffC68B59),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(12),
                    child: Obx(
                      () => AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.065,
                        width: Get.width * 0.33,
                        decoration: BoxDecoration(
                            color: controller.turn.value
                                ? Colors.transparent
                                : const Color(0xff483434),
                            borderRadius: BorderRadius.circular(12)),
                        child: FittedBox(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Text(
                                player2,
                                style: const TextStyle(
                                  color: Color(0xffC68B59),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 2),
            child: Divider(
              indent: 15,
              endIndent: 15,
              thickness: 3,
            ),
          ),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 0.0, horizontal: 8.0),
                  child: InkWell(
                    onTap: () {
                      controller.change.value = false;
                      controller.change.value
                          ? controller.choice.value = "O"
                          : controller.choice.value = "S";
                    },
                    child: Material(
                      elevation: controller.change.value ? 0 : 8,
                      borderRadius: BorderRadius.circular(12),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.06,
                        width: Get.width * 0.13,
                        decoration: BoxDecoration(
                            color: controller.change.value
                                ? const Color(0xffFFF3E4)
                                : const Color(0xff483434),
                            borderRadius: BorderRadius.circular(12)),
                        child: const FittedBox(
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.all(2.0),
                              child: Text(
                                "S",
                                style: TextStyle(
                                  color: Color(0xffC68B59),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 0.0, horizontal: 3.0),
                  child: Material(
                    elevation: controller.change.value ? 8 : 0,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: () {
                        controller.change.value = true;
                        controller.change.value
                            ? controller.choice.value = "O"
                            : controller.choice.value = "S";
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: Get.height * 0.06,
                        width: Get.width * 0.13,
                        decoration: BoxDecoration(
                            color: controller.change.value
                                ? const Color(0xff483434)
                                : const Color(0xffFFF3E4),
                            borderRadius: BorderRadius.circular(12)),
                        child: const FittedBox(
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.all(2.0),
                              child: Text(
                                "O",
                                style: TextStyle(
                                  color: Color(0xffC68B59),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
              ),
              itemCount: 42,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Obx(
                    () => InkWell(
                      onTap: () {
                        if (controller.gridstate[index] == '') {
                          controller.gridstate[index] = controller.choice.value;
                          controller.checkForSOS(index);
                        }
                        if (controller.value1.value == 10) {
                          Get.offAll(AnimationPage(winner: player1));
                        }
                        if (controller.value2.value == 10) {
                          Get.offAll(AnimationPage(winner: player2));
                        }
                      },
                      child: Material(
                        elevation: 1.5,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          height: Get.height * 0.1,
                          decoration: BoxDecoration(
                              color: const Color(0xffFFE7CC),
                              borderRadius: BorderRadius.circular(8)),
                          child: Center(
                            child: Text(
                              controller.gridstate[index],
                              style: const TextStyle(
                                  color: Color(0xff6B4F4F), fontSize: 30),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: () {
                        controller.change.value = false;
                        controller.choice.value = "S";
                        controller.gridstate.value = List.filled(42, '');
                        controller.turn.value = true;
                        controller.value1.value = 0;
                        controller.value2.value = 0;
                      },
                      child: Container(
                        height: Get.height * 0.06,
                        width: Get.width * 0.23,
                        decoration: BoxDecoration(
                            color: const Color(0xffAC7088),
                            borderRadius: BorderRadius.circular(12)),
                        child: const Center(
                          child: Text(
                            "Clear",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      Get.offAll(Player());
                      controller.change.value = false;
                      controller.choice.value = "S";
                      controller.gridstate.value = List.filled(42, '');
                      controller.turn.value = true;
                      controller.value1.value = 0;
                      controller.value2.value = 0;
                    },
                    child: Material(
                      elevation: 8,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: Get.height * 0.06,
                        width: Get.width * 0.23,
                        decoration: BoxDecoration(
                            color: const Color(0xffAC7088),
                            borderRadius: BorderRadius.circular(12)),
                        child: const Center(
                          child: Text(
                            "Exit",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
