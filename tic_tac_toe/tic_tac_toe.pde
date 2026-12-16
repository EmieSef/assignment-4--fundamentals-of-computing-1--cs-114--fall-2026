void setup() {
  size(500, 500);
  textSize(X_SIZE);
  fill(0, 0, 0);
  strokeWeight(3);
  computerMove();
}

void draw() {
  drawBoard();
  for(int i = 0; i < spacesToFill.length; i++){
  
    switch(spacesToFill[i]){
    
      case 0:
      
        drawX(findX(i, X_HORIZONTAL_SPACE), findY(i, X_VERTICAL_SPACE));
        
        break;
        
      case 1:
      
        drawCircle(findX(i, CIRCLE_SPACE), findY(i, CIRCLE_SPACE));
        
        break;
    
    }
  
  }
}
