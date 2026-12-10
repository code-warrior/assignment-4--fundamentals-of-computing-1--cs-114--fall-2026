void drawBoard() {
  stroke(LINE_SHADE);
  strokeWeight(BOARD_LINE_WEIGHT);

  for (int divider = 1; divider < SQUARES_PER_ROW; divider++) {
    float position = divider * SQUARE_SIZE;

    line(position, 0, position, height);
    line(0, position, width, position);
  }
}

void drawMarks() {
  for (int square = 0; square < SQUARE_COUNT; square++) {
    if (squares[square] == USER) {
      drawCircle(square);
    } else if (squares[square] == COMPUTER) {
      drawX(square);
    }
  }
}

void drawCircle(int square) {
  float centerX = squareLeft(square) + (SQUARE_SIZE / 2);
  float centerY = squareTop(square) + (SQUARE_SIZE / 2);
  float diameter = SQUARE_SIZE - (2 * MARK_PADDING);

  noFill();
  stroke(LINE_SHADE);
  strokeWeight(MARK_LINE_WEIGHT);
  ellipse(centerX, centerY, diameter, diameter);
}

void drawX(int square) {
  float left = squareLeft(square) + MARK_PADDING;
  float top = squareTop(square) + MARK_PADDING;
  float right = squareLeft(square) + SQUARE_SIZE - MARK_PADDING;
  float bottom = squareTop(square) + SQUARE_SIZE - MARK_PADDING;

  stroke(LINE_SHADE);
  strokeWeight(MARK_LINE_WEIGHT);
  line(left, top, right, bottom);
  line(right, top, left, bottom);
}

/*
 * Squares are numbered 0 through 8, starting in the top left corner and moving
 * across each row, so a square's column is its remainder and its row is its
 * quotient when divided by the number of squares in a row.
 */
float squareLeft(int square) {
  return (square % SQUARES_PER_ROW) * SQUARE_SIZE;
}

float squareTop(int square) {
  return (square / SQUARES_PER_ROW) * SQUARE_SIZE;
}
