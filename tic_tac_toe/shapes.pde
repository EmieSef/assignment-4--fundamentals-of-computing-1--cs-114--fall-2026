public void drawBoard() {
 stroke(0, 0, 0);
 strokeWeight(5);
 line((WIDTH_OF_CANVAS)/3, 0, (WIDTH_OF_CANVAS)/3, HEIGHT_OF_CANVAS);
 line(2*(WIDTH_OF_CANVAS)/3, 0, 2*(WIDTH_OF_CANVAS)/3, HEIGHT_OF_CANVAS);
 line(0, (HEIGHT_OF_CANVAS)/3, WIDTH_OF_CANVAS, (HEIGHT_OF_CANVAS)/3);
 line(0, 2*(HEIGHT_OF_CANVAS)/3, WIDTH_OF_CANVAS, 2*(HEIGHT_OF_CANVAS)/3);
}

public void drawCircle() {
  stroke(42, 82, 190);
  strokeWeight(5);
  circle(xPos, yPos, CIRCLE_SIZE);
}

void drawX() {
  stroke(247, 2, 42);
  text("X", xPos, yPos);
}
