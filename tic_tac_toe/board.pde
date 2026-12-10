int[] squares;
boolean gameHasEnded = false;

void startGame() {
  squares = new int[SQUARE_COUNT];

  println("You play circles and the computer plays X. The computer goes first.");
  println("Press 0 to 8 to choose a square, from 0 in the top left to 8 in the bottom right.");

  takeComputerTurn();
}

void takeUserTurn(char pressedKey) {
  int square = pressedKey - '0';

  if (gameHasEnded) {
    println("The game has ended.");
  } else if (pressedKey < '0' || pressedKey > '8') {
    println("Incorrect key. Press a number from 0 to 8 to choose a square.");
  } else if (squares[square] != EMPTY) {
    println("Square " + square + " is already taken. Choose a blank square.");
  } else {
    squares[square] = USER;
    println("You played a circle in square " + square + ".");

    if (!endGameIfOver()) {
      takeComputerTurn();

      if (!endGameIfOver()) {
        println("The game is still in play.");
      }
    }
  }
}

/*
 * The computer wins when it can, blocks the user when the user is one move
 * away from winning, and otherwise plays a random blank square.
 */
void takeComputerTurn() {
  int square = findWinningSquare(COMPUTER);

  if (square == NO_SQUARE) {
    square = findWinningSquare(USER);
  }

  if (square == NO_SQUARE) {
    square = pickRandomBlankSquare();
  }

  squares[square] = COMPUTER;
  println("The computer played an X in square " + square + ".");
}

int findWinningSquare(int player) {
  for (int square = 0; square < SQUARE_COUNT; square++) {
    if (squares[square] == EMPTY) {
      squares[square] = player;

      boolean isWinningSquare = hasWon(player);

      squares[square] = EMPTY;

      if (isWinningSquare) {
        return square;
      }
    }
  }

  return NO_SQUARE;
}

int pickRandomBlankSquare() {
  int square;

  do {
    square = (int) random(SQUARE_COUNT);
  } while (squares[square] != EMPTY);

  return square;
}

boolean hasWon(int player) {
  for (int[] winningLine : WINNING_LINES) {
    if (squares[winningLine[0]] == player
        && squares[winningLine[1]] == player
        && squares[winningLine[2]] == player) {
      return true;
    }
  }

  return false;
}

boolean boardIsFull() {
  for (int square = 0; square < SQUARE_COUNT; square++) {
    if (squares[square] == EMPTY) {
      return false;
    }
  }

  return true;
}

/*
 * Reports the result and ends the game when the most recent move either won
 * the game or filled the last blank square.
 */
boolean endGameIfOver() {
  if (hasWon(USER)) {
    println("You won!");
  } else if (hasWon(COMPUTER)) {
    println("The computer won.");
  } else if (boardIsFull()) {
    println("All squares have been played. No one has won.");
  } else {
    return false;
  }

  gameHasEnded = true;

  return true;
}
