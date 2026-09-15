//Functions regarding mouse events

//Event handler for when the mouse is clicked
void mouseClicked(){
  mousepos = new PVector(mouseX, mouseY); //records the place the mouse was clicked
  
  //Plants the seed if the plant is currently in planting mode
  if (currplantingplant){
    Plant plantnum = plants.get(plants.size()-1); //takes the most recently added seed (just added when "add plant" was clicked)
    if (plantnum.planting && !plantnum.growing){ //ensures that it is still in planting mode and the plant is not currently growing
      //Sets the plant's and the program's overall planting status to false
      plantnum.planting = false;
      currplantingplant = false;
      
      //Records the date the plant was planted
      plantnum.plantdate = dayspassed;
    }
  }
  
  //If not currently planting something, to show plant information
  else{
    for (Plant p:plants){ //Goes through every plant to check
      if (PVector.dist(mousepos, p.pos)<7.5){ // If the mouse has clicked on the plant's seed
        showPlantInfo(p); //Shows the information for that specific plant
        selectedplant = p; //Currently that plant is selected
        break; //No need to go through whole list
      }
    }
  }
}

//Event handler for mouse being clicked on the tutorial window
public void mouseClickedTutorial(PApplet applet, GWinData data, processing.event.MouseEvent event){
  if (event.getAction() == processing.event.MouseEvent.CLICK){ //if mouse was clicked
    mousepos = new PVector(event.getX(), event.getY()); //obtains the mouse's position of the click
    
    //Checks if those positions are within the right button
    if (mousepos.x > 265 && mousepos.x < 265+34 && mousepos.y > 170 && mousepos.y < 170 + 24){
      if (tutpage != 9){ //if it is not the last page, move to the next page
        tutpage++;
      }
      else{
        tutpage = 0; // If it is the last page, close the tutorial and reset it for next open
        tutorialwindow.setVisible(false);
      }
    }
    
    //If the mouse was clicked within the left button
    else if (mousepos.x > 8 && mousepos.x < 8+24 && mousepos.y > 170 && mousepos.y < 170 + 24){
       if (tutpage != 0) //If it is not on the first page, move to the previous page
         tutpage--;
     }
    
    showtut(); //Adjusts which page is showing
  }
}


//Event handler when mouse is pressed
void mousePressed(){
  mousepos = new PVector(mouseX, mouseY);
  if (PVector.dist(mousepos,sunpos)<22.5){ //If the user presses on the sun image
    sunmoving = true; //Sun is set to moving
  }
}


//When the mouse is dragged
void mouseDragged(){
  
  //If the sun is moving (if the user is dragging the sun), adjusts position within the border according to the mouse's position
  if (sunmoving){ 
    if (mouseY < 300 && mouseX < 45){
      sunpos.y = mouseY;
      if (mouseY < 22.5){
        sunpos.y = 22.5;
      }
      sunpos.x = 22.5;
    }
    else if(mouseY <300 && mouseX > 555){
      sunpos.y = mouseY;
      if (mouseY < 22.5){
        sunpos.y = 22.5;
      }
      sunpos.x = 577.5;
    }
    
    if (mouseX > 45 && mouseX < 555 && mouseY < 45){
      sunpos.x = mouseX;
      sunpos.y = 22.5;
    }
  }
}


//As the mouse is released from dragging, the sun is no longer moving
void mouseReleased(){
  sunmoving = false;
}
