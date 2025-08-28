import 'dart:math';

import 'package:flutter/material.dart';
import 'package:rock_scissor_paper/game/enum.dart';
import 'package:rock_scissor_paper/game/widgets/cpu_input.dart';
import 'package:rock_scissor_paper/game/widgets/game_result.dart';
import 'package:rock_scissor_paper/game/widgets/user_input.dart';

class GameBody extends StatefulWidget {
  const GameBody({super.key});

  @override
  State<GameBody> createState() => _GameBodyState();
}

class _GameBodyState extends State<GameBody> {
  late bool isDone;
  InputType? _userInput;
  late InputType _cpuInput;

  @override
  void initState() {
    super.initState();
    isDone = false;
    setCpuInput();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: CpuInput(
            isDone: isDone,
            cpuInput: _cpuInput,
          ),
        ),
        Expanded(
          child: GameResult(
            isDone: isDone,
            result: _getResult(),
            callback: reset,
          ),
        ),
        Expanded(
          child: UserInput(
            isDone: isDone,
            callback: setUserInput,
            userInput: _userInput,
          ),
        ),
      ],
    );
  }

  void setUserInput(InputType userInput) {
    setState(() {
      isDone = true;
      _userInput = userInput;
    });
  }

  void setCpuInput() {
    final random = Random();
    _cpuInput = InputType.values[random.nextInt(3)];
  }

  GameResultValue? _getResult() {
    if (_userInput == null) return null;

    switch (_userInput!) {
      case InputType.rock:
        switch (_cpuInput) {
          case InputType.rock:
            return GameResultValue.draw;
          case InputType.scissors:
            return GameResultValue.playerWin;
          case InputType.paper:
            return GameResultValue.cpuWin;
        }
      case InputType.scissors:
        switch (_cpuInput) {
          case InputType.rock:
            return GameResultValue.cpuWin;
          case InputType.scissors:
            return GameResultValue.draw;
          case InputType.paper:
            return GameResultValue.playerWin;
        }
      case InputType.paper:
        switch (_cpuInput) {
          case InputType.rock:
            return GameResultValue.playerWin;
          case InputType.scissors:
            return GameResultValue.cpuWin;
          case InputType.paper:
            return GameResultValue.draw;
        }
    }
  }

  void reset() {
    setState(() {
      isDone = false;
      setCpuInput();
    });
  }
}
