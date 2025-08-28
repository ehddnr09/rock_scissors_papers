import 'package:flutter/material.dart';
import 'package:rock_scissor_paper/game/enum.dart';
import 'package:rock_scissor_paper/game/widgets/input_card.dart';

class UserInput extends StatelessWidget {
  final bool isDone;
  final InputType? userInput;
  final Function(InputType) callback;

  const UserInput({
    super.key,
    this.userInput,
    required this.isDone,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    if (isDone) {
      return Row(
        children: [
          Expanded(
            child: SizedBox.shrink(),
          ),
          Expanded(
            child: InputCard(
              child: Image.asset(userInput!.path),
            ),
          ),
          Expanded(
            child: SizedBox.shrink(),
          ),
        ],
      );
    }

    return Row(
      children: _getInputs(callback),
    );
  }

  List<Widget> _getInputs(Function(InputType) callback) {
    return InputType.values
        .map(
          (type) => Builder(builder: (context) {
            return Expanded(
              child: InputCard(
                callback: () => callback.call(type),
                child: Image.asset(type.path),
              ),
            );
          }),
        )
        .toList();
  }
}
