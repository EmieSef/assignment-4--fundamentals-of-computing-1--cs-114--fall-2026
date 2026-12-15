boolean userTurn = false;
boolean gameOver = false;
int[] spacesToFill = new int[9];

boolean spaceEmpty(int index){
  
  return spacesToFill[index] == 0;
  
}

int findX(int i, int spot){
  int remainder = i % 3;
  
  return spot + (remainder * GRID_SIZE);

}

void numPressed() {
  int keyIndex = -1;
  if ((key >= '0') && (key <= '8')) {
    keyIndex = key - '0';
  }
  if (keyIndex == -1) {
    System.out.println("You have not pressed a correct key");
  }
}
