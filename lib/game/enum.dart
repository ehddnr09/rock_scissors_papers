const assetPath = 'assets/images';

enum InputType {
  rock,
  scissors,
  paper;

  String get path => '$assetPath/$name.png';
}

enum GameResultValue {
  playerWin('Player win'),
  draw('Draw'),
  cpuWin('Player lose');

  const GameResultValue(this.displayString);

  final String displayString;
}
