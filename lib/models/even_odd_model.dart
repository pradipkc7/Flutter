class OddEvenModel {
  int number;
  OddEvenModel({required this.number});

  bool isEven() {
    return number % 2 == 0;
  }
}
