import 'package:get/get.dart';

class Detail extends GetxController {
  RxInt value1 = 0.obs;
  RxInt value2 = 0.obs;
  RxBool change = false.obs;
  RxBool turn = true.obs;
  RxBool ani = false.obs;
  RxString choice = "S".obs;
  RxList<String> gridstate = List.filled(42, "").obs;
  RxList<List<int>> sosPairs = <List<int>>[].obs;

  void player1Inc() {
    value1.value++;
  }

  void player2Inc() {
    value2.value++;
  }

  void checkForSOS(int index) {
    bool sosFound = false;
    List<int> sosPair = [];

    if (index % 6 > 1) {
      if (gridstate[index - 2] == 'S' &&
          gridstate[index - 1] == 'O' &&
          gridstate[index] == 'S') {
        sosFound = true;
        sosPair = [index - 2, index - 1, index];
      }
    }
    if (index % 6 < 4) {
      if (gridstate[index] == 'S' &&
          gridstate[index + 1] == 'O' &&
          gridstate[index + 2] == 'S') {
        sosFound = true;
        sosPair = [index, index + 1, index + 2];
      }
    }
    if (index % 6 > 0 && index % 6 < 5) {
      if (gridstate[index - 1] == 'S' &&
          gridstate[index] == 'O' &&
          gridstate[index + 1] == 'S') {
        sosFound = true;
        sosPair = [index - 1, index, index + 1];
      }
    }

    if (index >= 12) {
      if (gridstate[index - 12] == 'S' &&
          gridstate[index - 6] == 'O' &&
          gridstate[index] == 'S') {
        sosFound = true;
        sosPair = [index - 12, index - 6, index];
      }
    }
    if (index <= 29) {
      if (gridstate[index] == 'S' &&
          gridstate[index + 6] == 'O' &&
          gridstate[index + 12] == 'S') {
        sosFound = true;
        sosPair = [index, index + 6, index + 12];
      }
    }
    if (index >= 6 && index <= 35) {
      if (gridstate[index - 6] == 'S' &&
          gridstate[index] == 'O' &&
          gridstate[index + 6] == 'S') {
        sosFound = true;
        sosPair = [index - 6, index, index + 6];
      }
    }

    if (index >= 14 && index % 6 > 1) {
      if (gridstate[index - 14] == 'S' &&
          gridstate[index - 7] == 'O' &&
          gridstate[index] == 'S') {
        sosFound = true;
        sosPair = [index - 14, index - 7, index];
      }
    }
    if (index <= 27 && index % 6 < 4) {
      if (gridstate[index] == 'S' &&
          gridstate[index + 7] == 'O' &&
          gridstate[index + 14] == 'S') {
        sosFound = true;
        sosPair = [index, index + 7, index + 14];
      }
    }
    if (index >= 7 && index <= 34 && index % 6 > 0 && index % 6 < 5) {
      if (gridstate[index - 7] == 'S' &&
          gridstate[index] == 'O' &&
          gridstate[index + 7] == 'S') {
        sosFound = true;
        sosPair = [index - 7, index, index + 7];
      }
    }

    if (index >= 10 && index % 6 < 4) {
      if (gridstate[index - 10] == 'S' &&
          gridstate[index - 5] == 'O' &&
          gridstate[index] == 'S') {
        sosFound = true;
        sosPair = [index - 10, index - 5, index];
      }
    }
    if (index <= 31 && index % 16 > 1) {
      if (gridstate[index] == 'S' &&
          gridstate[index + 5] == 'O' &&
          gridstate[index + 10] == 'S') {
        sosFound = true;
        sosPair = [index, index + 5, index + 10];
      }
    }
    if (index >= 5 && index <= 36 && index % 6 > 0 && index % 6 < 5) {
      if (gridstate[index - 5] == 'S' &&
          gridstate[index] == 'O' &&
          gridstate[index + 5] == 'S') {
        sosFound = true;
        sosPair = [index - 5, index, index + 5];
      }
    }

    if (sosFound) {
      if (turn.value) {
        player1Inc();
      } else {
        player2Inc();
      }
      sosPairs.add(sosPair);
    } else {
      turn.value = !turn.value;
    }
  }
}
