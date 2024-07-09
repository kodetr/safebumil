import 'dart:math';

class RandomId {
  static int random() {
    var rng = Random();
    int randomNumber = rng.nextInt(10000);
    return randomNumber;
  }
}
