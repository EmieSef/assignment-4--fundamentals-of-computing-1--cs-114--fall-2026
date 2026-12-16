boolean userTurn = false;
boolean gameOver = false;
int[] spacesToFill = new int[9];

boolean spaceEmpty(int i){

  return spacesToFill[i] == 0;

}

int findX(int i, int space){
  
  int remainder = i % 3;

  return space + (remainder * GRID_SIZE);

}

int findY(int i, int space){
  
  if(i <= 2){

    return space;

  }
  
  else if(i > 2 && i <= 5){

    return space + GRID_SIZE;

  }
  
  else{

    return space + (GRID_SIZE * 2);

  }
}

void keyPressed(){
  
  int userKey = 0;
  
  if (userTurn == true &&  gameOver == false){
    
    if(key >= '0' && key <= '8'){
      
      userKey = ((int) key - '0');
      
        if(spaceEmpty(userKey)){
          
          addToBoard(userKey, 1);
          userTurn = false;
          checkGame(userKey);
          
          if (gameOver == false){
            
            computerTurn();
          
          }
          
        }
        
      else{
        
        println("This space is already taken. Enter a different number between 0 and 8");
        
      }
    }
    else{
      
      println("You have not pressed a correct key Please enter a number between 0-8.");

    }
  }
  else if (gameOver == true) {
    
    println("The game has ended. Please restart to enter a proper key");
  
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
}

void addToBoard(int gridSpace, int xOrO){
  
  switch(xOrO){
    
    case 0: 
      spacesToFill[gridSpace] = 1;

      break;

    case 1: 
      spacesToFill[gridSpace] = 2;
      
      break;
  }

  println(spacesToFill);

}

void scanFullGrid(int first, int second, int third){
  
  if (first == 1 && first == second && second == third){
    
    endGame(1);
    
  }
  else if (first == 2 && first == second && second == third){
    
    endGame(2);
    
  }
  else if (first == 0 || second == 0 || third == 0 || first != second || second != third || third != first && gameOver == false){
    
    println("Not yet, User! It's not over yet!");
    
  }
  else{
    
    endGame(0);
    
  }
}

void checkGame(int input){
  
  if(input >= 0 && input <= 2){
    
    if(gameOver == false){
      
      scanFullGrid(0,1,2);
      
    }
    
    if(gameOver == false){
      
      scanFullGrid(0,3,6);
      
    }
    if(gameOver == false){
      
      scanFullGrid(1,4,7);
      
    }
    if(gameOver == false){
      
      scanFullGrid(2,5,8);
      
    }
    if(gameOver == false){
      
      scanFullGrid(0,4,8);
      
    }
    if(gameOver == false){
      
      scanFullGrid(2,4,6);
      
    }
    
  }
  
  else if(input >= 3 && input <=5){
    
    if(gameOver == false){
      
      scanFullGrid(0,3,6);
      
    }
    if(gameOver == false){
      
      scanFullGrid(3,4,5);
      
    }
    if(gameOver == false){
      
      scanFullGrid(0,4,8);
      
    }
    if(gameOver == false){
      
      scanFullGrid(1,4,7);
      
    }
    if(gameOver == false){
      
      scanFullGrid(2,4,6);
      
    }
    if(gameOver == false){
      
      scanFullGrid(2,5,8);
      
    }
    
  }
  
  else if (input >= 6 && input <= 8) {
    
    if(gameOver == false){
      
      scanFullGrid(0,3,6);
      
    }
    if(gameOver == false){
      
      scanFullGrid(1,4,7);
      
    }
    if(gameOver == false){
      
      scanFullGrid(2,5,8);
      
    }
    
    if(gameOver == false){
      
      scanFullGrid(0,4,8);
      
    }
    
    if(gameOver == false){
      
      scanFullGrid(2,4,6);
      
    }
    
    if(gameOver == false){
      
      scanFullGrid(6,7,8);
      
    }
    
  }
  
}

void endGame(int endCode){ 
  
  switch(endCode){
    
    case 0:
      println("You lost, but the computer did not win? How could this happen?!");
      gameOver = true;

      break;

    case 1:
      println("You lost? Don't give up! Try again...");
      gameOver = true;

      break;

    case 2:
      println("And so the human won over the computer! Good job!");
      gameOver = true;
      
  }
  
}
