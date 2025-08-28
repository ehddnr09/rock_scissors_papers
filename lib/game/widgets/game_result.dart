import 'package:flutter/material.dart';
import 'package:rock_scissor_paper/game/enum.dart';

class GameResult extends StatelessWidget {
  final bool isDone;
  final GameResultValue? result;
  final VoidCallback callback;

  const GameResult({
    super.key,
    required this.isDone,
    this.result,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    if (isDone) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            result!.displayString,
            style: TextStyle(fontSize: 32),
          ),
          SizedBox(
            height: 8,
          ),
          TextButton(
            onPressed: () => callback.call(),
            child: Text(
              'Again',
              style: TextStyle(
                fontSize: 24,
              ),
            ),
          ),
        ],
      );
    }

    return Center(
      child: Text(
        '가위 바위 보 중에 하나를 선택해주세요.',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
