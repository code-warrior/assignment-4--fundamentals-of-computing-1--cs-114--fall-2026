final int SQUARES_PER_ROW = 3;
final int SQUARE_COUNT = SQUARES_PER_ROW * SQUARES_PER_ROW;
final float SQUARE_SIZE = 500.0 / SQUARES_PER_ROW;

final int EMPTY = 0;
final int USER = 1;
final int COMPUTER = 2;
final int NO_SQUARE = -1;

final int[][] WINNING_LINES = {
  {0, 1, 2},
  {3, 4, 5},
  {6, 7, 8},
  {0, 3, 6},
  {1, 4, 7},
  {2, 5, 8},
  {0, 4, 8},
  {2, 4, 6}
};

final int BACKGROUND_SHADE = 255;
final int LINE_SHADE = 0;
final int BOARD_LINE_WEIGHT = 4;
final int MARK_LINE_WEIGHT = 8;
final int MARK_PADDING = 35;
