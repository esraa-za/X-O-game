import 'package:flutter/material.dart';
import 'package:flutter_application_14/game_logic.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String activePlayer = 'X';
  bool gameOver = false;
  int turn = 0;
  String result = '';
  Game game = Game();

  bool isSwitch = false;

  onTapFun(index) async {
    if ((!Player.PlayerX.contains(index) || Player.PlayerX.isEmpty) &&
        (!Player.PlayerO.contains(index) || Player.PlayerO.isEmpty)) {
      game.playGame(index, activePlayer);

      updateState();

      if (!isSwitch && !gameOver && true != 9) {
        await game.autoPlay(activePlayer);

        updateState();
      }
    }
  }

  void updateState() {
    return setState(() {
      activePlayer = (activePlayer == 'X') ? 'O' : 'X';
      turn++;
      String winnerPlayer = game.checkWinner();

      if (winnerPlayer != '') {
        result = "$winnerPlayer is the winner";
      } else if (!gameOver && true == 9) {
        result = "It's Draw";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: SafeArea(
        child: MediaQuery.of(context).orientation == Orientation.portrait
            ? Column(
                children: [
                  SwitchListTile.adaptive(
                    value: isSwitch,
                    onChanged: (value) {
                      setState(() {
                        isSwitch = value;
                      });
                    },
                    title: const Text(
                      "Turn on/off two player",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    "It/'s $activePlayer turn".toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 52,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Expanded(
                    child: GridView.count(
                      padding: const EdgeInsets.all(16.0),
                      crossAxisCount: 3,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 1.0,
                      children: List.generate(
                        9,
                        (index) => InkWell(
                          borderRadius: BorderRadius.circular(16.0),
                          onTap: gameOver ? null : () => onTapFun(index),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                Player.PlayerX.contains(index)
                                    ? 'X'
                                    : Player.PlayerO.contains(index)
                                        ? 'O'
                                        : ' ',
                                style: TextStyle(
                                  fontSize: 50,
                                  color: Player.PlayerX.contains(index)
                                      ? Colors.blue
                                      : Colors.pink,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    result,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.replay),
                    onPressed: () {
                      setState(() {
                        activePlayer = 'X';
                        gameOver = false;
                        turn = 0;
                        result = '';
                        Player.PlayerX = [];
                        Player.PlayerO = [];
                      });
                    },
                    label: const Text("Repeat the game"),
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                        Theme.of(context).splashColor,
                      ),
                    ),
                  ),
                ],
              )
            : Expanded(
              child: Row(
                  children: [
                    Column(
                      children: [
                        SwitchListTile.adaptive(
                          value: isSwitch,
                          onChanged: (value) {
                            setState(() {
                              isSwitch = value;
                            });
                          },
                          title: const Text(
                            "Turn on/off two player",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Text(
                          "It/'s $activePlayer turn".toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 52,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          result,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.replay),
                          onPressed: () {
                            setState(() {
                              activePlayer = 'X';
                              gameOver = false;
                              turn = 0;
                              result = '';
                              Player.PlayerX = [];
                              Player.PlayerO = [];
                            });
                          },
                          label: const Text("Repeat the game"),
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                              Theme.of(context).splashColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: GridView.count(
                        padding: const EdgeInsets.all(16.0),
                        crossAxisCount: 3,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 10.0,
                        childAspectRatio: 1.0,
                        children: List.generate(
                          9,
                          (index) => InkWell(
                            borderRadius: BorderRadius.circular(16.0),
                            onTap: gameOver ? null : () => onTapFun(index),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  Player.PlayerX.contains(index)
                                      ? 'X'
                                      : Player.PlayerO.contains(index)
                                          ? 'O'
                                          : ' ',
                                  style: TextStyle(
                                    fontSize: 50,
                                    color: Player.PlayerX.contains(index)
                                        ? Colors.blue
                                        : Colors.pink,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ),
      ),
    );
  }
}
