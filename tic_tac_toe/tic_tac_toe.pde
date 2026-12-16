void setup() {
  size(500, 500);
  textSize(X_SIZE);
  strokeWeight(3);
  computerTurn();
}

void draw() {
  drawBoard();
  for(int i = 0; i < spacesToFill.length; i++){
  
    switch(spacesToFill[i]){
    
      case 1:
      
        drawX(findX(i, X_HORIZONTAL_SPACE), findY(i, X_VERTICAL_SPACE));
        
        break;
        
      case 2:
      
        drawCircle(findX(i, CIRCLE_SPACE), findY(i, CIRCLE_SPACE));
        
        break;
        
      case 0:
    
    }
  
  }
}
