boolean userTurn = false;
boolean gameOver = false;
int[] spacesToFill = new int[9];

boolean spaceEmpty(int i){
  
  return spacesToFill[i] == 0;
  
}

int findX(int i, int spot){
  int remainder = i % 3;
  
  return spot + (remainder * GRID_SIZE);

}

int findY(int i, int spot){
  if(i <= 2){
    
    return spot;
  
  }
  else if((i > 2) && i <= 5){ 
    
    return spot + GRID_SIZE;
    
  }
  else{
     
    return spot + (GRID_SIZE * 2);
    
  }

}

void addToBoard(int gridSpace, int xOrO){
  
  switch(xOrO){
  
    case 0:
      spacesToFill[gridSpace] = 1;
      
    case 1:
      spacesToFill[gridSpace] = 2;
      
    println(spacesToFill);
    
  }

}

void endGame(int endCommands){

  switch(endCommands){
    
    case 0:
      println("You lost? Don't give up! Try again...");
      gameOver = true;
      
      break;
      
    case 1:
      println("And so the human won over the computer! Good job!");
      gameOver = true;
      
      break;
      
    case 2:
      println("You lost, but the computer did not win? How could this happen?!");
      gameOver = true;
      
      break;
      
  
  }

}  

void checkFullGrid(int first, int second, int third){

  if((first == 1) && (first == second) && (second == third)){
    
    endGame(0);
  
  }
  
  else if((first == 2) && (first == second) && (second == third)){
    
    endGame(1);
  
  }
  
  else if((first == 0) || (second == 0) || (third == 0) || (first != second) || (second != third) || (third != first) && (gameOver == false)){
    
    println("Not yet, User! It's not over yet!");
  
  }
  
  else{
  
    endGame(2);
  
  }
      

}

void checkGame(int input){

  if((input >= 0) && (input <= 2)){
  
    if(gameOver == false);{
    
      checkFullGrid(0, 1, 2);
      checkFullGrid(0, 3, 6);
      checkFullGrid(1, 4, 7);
      checkFullGrid(2, 5, 8);
      checkFullGrid(0, 4, 8);
      checkFullGrid(2, 4, 6);
      
    }
  }
  else if((input >= 3) && (input <= 5)){
    
    if(gameOver == false){
    
      checkFullGrid(0, 3, 6);
      checkFullGrid(1, 4, 7);
      checkFullGrid(2, 5, 8);
      checkFullGrid(0, 4, 8);
      checkFullGrid(2, 4, 6);
      checkFullGrid(3, 4, 5);
    
    }
    
  }
  else{
    
    if(gameOver == false){
    
      checkFullGrid(0, 3, 6);
      checkFullGrid(1, 4, 7);
      checkFullGrid(2, 5, 8);
      checkFullGrid(0, 4, 8);
      checkFullGrid(2, 4, 6);
      checkFullGrid(6, 7, 8);
      
    }
  
  }

}

void computerTurn(){

  int turn = (int) random(0,8);
  if(spaceEmpty(turn)){
  
    addToBoard(turn, 0);
    checkGame(turn);
    if (gameOver == false){
    
      userTurn = true;
    
    }
  
  }
  else{
  
    while(!spaceEmpty(turn)){
    
      turn = (int) random(0,8);
    
    }
    if(spaceEmpty(turn)){
  
    addToBoard(turn, 0);
    userTurn = true;
    checkGame(turn);
    if (gameOver == false){
    
      userTurn = true;
    
    }
  
  }

}

void keyPressed() {
  int userKey = 0;
  if((userTurn == true) && (gameOver == false)){
    if ((key >= '0') && (key <= '8')) {
      userKey = ((int) key - '0');
      if (spaceEmpty(userKey)){
        
        addToBoard(userKey, 1);
        userTurn = false;
        checkGame(userKey);
        
        if(gameOver == false){
          
          computerMove();
        
        }
        
      }
      else{
      
        println("This space is already taken. Enter a different number between 0 and 8");
      
      }
      
    }
    else{
    
      println("You have not pressed a correct key");
    
    }
    
  }
  
  else if (gameOver == true){
  
    println("The game has ended. Please restart to enter a proper key");
    
  }

}  
