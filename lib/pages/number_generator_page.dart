import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/models/number_generator_model.dart';
import 'package:numbergenerator/widgets/my_button_widgets.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  //model
  final NumberGeneratorModel model = NumberGeneratorModel();

  void onNumberClick(int selectedNumber) {
    setState(() {
      model.checkAnswer(selectedNumber);

      //new numbers only if the game is not finished
      if (!model.isFinished) {
        model.generateNumbers();
      }
    });
  }

  //when restart is clicked
  void onRestart() {
    setState(() {
      model.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Number Generator"),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      //before 10 clicks show the buttons, after 10 clicks show the result
      body: model.isFinished ? resultView() : gameView(),
    );
  }

  //number buttons
  Widget gameView() {
    return Center(
      child: Row(
        mainAxisAlignment: .center,
        children: [
          MyButtonWidget(
            text: "${model.leftNumber}",
            width: 150,
            height: 150,
            fontSize: 40,
            onPressed: () => onNumberClick(model.leftNumber),
          ),
          const SizedBox(width: 20),
          MyButtonWidget(
            text: "${model.rightNumber}",
            width: 150,
            height: 150,
            fontSize: 40,
            onPressed: () => onNumberClick(model.rightNumber),
          ),
        ],
      ),
    );
  }

  //result in the center
  Widget resultView() {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(
            model.isWin ? "You Win!" : "You Lose!",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: model.isWin ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Correct : ${model.correct}",
            style: const TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 10),
          Text(
            "Incorrect : ${model.incorrect}",
            style: const TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 30),
          MyButtonWidget(text: "Restart", onPressed: onRestart),
        ],
      ),
    );
  }
}
