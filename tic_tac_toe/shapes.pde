void drawGrid() {
  stroke(0);
  strokeWeight(4);

  line(canvasSize / 3, 0, canvasSize / 3, canvasSize);
  line((canvasSize / 3) * 2, 0, (canvasSize / 3) * 2, canvasSize);

  line(0, canvasSize / 3, canvasSize, canvasSize / 3);
  line(0, (canvasSize / 3) * 2, canvasSize, (canvasSize / 3) * 2);
}

void drawX(float x, float y) {
  stroke(200, 0, 0);
  strokeWeight(6);
  float offset = 40;
  line(x - offset, y - offset, x + offset, y + offset);
  line(x + offset, y - offset, x - offset, y + offset);
}

void drawCircle(float x, float y) {
  stroke(0, 0, 200);
  strokeWeight(6);
  noFill();
  ellipse(x, y, 90, 90);
}

void drawBoard(char[] board) {
  for (int i = 0; i < 9; i++) {
    int row = i / 3;
    int col = i % 3;
    float x = col * cellSize + (cellSize / 2);
    float y = row * cellSize + (cellSize / 2);

    if (board[i] == 'X') {
      drawX(x, y);
    } else if (board[i] == 'O') {
      drawCircle(x, y);
    }
  }
}
