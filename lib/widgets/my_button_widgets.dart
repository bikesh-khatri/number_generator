import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = 130,
    this.height = 60,
    this.fontSize = 20,
  });

  final String text;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          elevation: 5,
          textStyle: TextStyle(fontSize: fontSize, fontWeight: .bold),
          shape: RoundedRectangleBorder(borderRadius: .circular(50)),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
