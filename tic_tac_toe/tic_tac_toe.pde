void setup() {
  size(500, 500);
  startGame();
}

void draw() {
  background(BACKGROUND_SHADE);
  drawBoard();
  drawMarks();
}

void keyPressed() {
  takeUserTurn(key);
}
