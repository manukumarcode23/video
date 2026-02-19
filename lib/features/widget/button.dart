import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class PlayButton extends StatefulWidget {
  const PlayButton({super.key});

  @override
  State<PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<PlayButton> {
  bool isPlayPressed = false;
  bool isPastePressed = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Listener(
          onPointerDown: (event) => setState(() {
            isPlayPressed = true;
          }),
          onPointerUp: (event) => setState(() {
            isPlayPressed = false;
          }),
          child: AnimatedScale(
            curve: Curves.easeOut,
            scale: isPlayPressed ? 0.95 : 1.05,
            duration: Duration(milliseconds: 150),
            child: ElevatedButton.icon(
              onPressed: () {
                print('elevation button tapped!');
              },
              icon: Center(child: Icon(Icons.play_arrow_rounded, size: 20,)),
              label: Center(child: Text('Play', style: ThemeFont.buttonText)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: isPlayPressed ? 4 : 6,
                shadowColor: Colors.blueAccent,
                // button elevation
              ),
            ),
          ),
        ),
        SizedBox(width: 50),
        Listener(
          onPointerDown: (event) => setState(() {
            isPastePressed = true;
          }),
          onPointerUp: (event) => setState(() {
            isPastePressed = false;
          }),
          child: AnimatedScale(
            curve: Curves.easeOut,
            scale: isPastePressed ? 0.95 : 1.05,
            duration: Duration(milliseconds: 150),
            child: ElevatedButton.icon(
              onPressed: () {
                print('elevation button tapped!');
              },
              icon: Icon(Icons.paste),
              label: Text('Paste', style: ThemeFont.buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: isPastePressed ? 4 : 6,
                shadowColor: Colors.blueAccent, // button elevation
              ),
            ),
          ),
        ),
      ],
    );
  }
}
