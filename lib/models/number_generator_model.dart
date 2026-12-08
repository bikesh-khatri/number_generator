import 'dart:math';

class NumberGeneratorModel {
  //variables declare
  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;
  final Random random = Random();

  //first two numbers
  NumberGeneratorModel() {
    generateNumbers();
  }

  //game finished after 10 clicks
  bool get isFinished => rounds == 10;

  
  bool get isWin => correct > 5;

  //two different random numbers from 1 to 100
  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;
    rightNumber = random.nextInt(100) + 1;

    while (leftNumber == rightNumber) {
      rightNumber = random.nextInt(100) + 1;
    }
  }

  //check the clicked number
  void checkAnswer(int selectedNumber) {
    int biggestNumber = rightNumber;
    if (leftNumber > rightNumber) {
      biggestNumber = leftNumber;
    }

    if (selectedNumber == biggestNumber) {
      correct = correct + 1;
    } else {
      incorrect = incorrect + 1;
    }

    rounds = rounds + 1;
  }

  //start again from the beginning
  void reset() {
    correct = 0;
    incorrect = 0;
    rounds = 0;
    generateNumbers();
  }
}