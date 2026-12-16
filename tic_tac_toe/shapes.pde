void drawBoard() {
 stroke(0, 0, 0);
 strokeWeight(5);
 line((WIDTH_OF_CANVAS)/3, 0, (WIDTH_OF_CANVAS)/3, HEIGHT_OF_CANVAS);
 line(2*(WIDTH_OF_CANVAS)/3, 0, 2*(WIDTH_OF_CANVAS)/3, HEIGHT_OF_CANVAS);
 line(0, (HEIGHT_OF_CANVAS)/3, WIDTH_OF_CANVAS, (HEIGHT_OF_CANVAS)/3);
 line(0, 2*(HEIGHT_OF_CANVAS)/3, WIDTH_OF_CANVAS, 2*(HEIGHT_OF_CANVAS)/3);
}

void drawX(int xPos, int yPos) {
  text("X", xPos, yPos);
}

void drawCircle(int xPos, int yPos) {
  circle(xPos, yPos, CIRCLE_SIZE);
}
