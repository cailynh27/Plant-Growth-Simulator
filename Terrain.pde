//Terrain class
class Terrain{
  //Fields
  float lheight; //height of the land
  
  //Color values for the soil and the sky
  color soilcol; 
  color currsoilcol;
  color skycol;
  color currskycol;
  
  //Arraylists to hold information of nutrients and moisture in the soil (holds positions and colors)
  ArrayList <PVector> moisturesoil;
  ArrayList <String> moisturesoilcol;
  ArrayList <PVector> moisturesoilsize;
  ArrayList <PVector> nutrientsoil;
  ArrayList <String> nutrientsoilcol;
  
  //Booleans to insure that the soil details are drawn at the start of the program before the GUI is changed
  boolean soilinitialised,tempinitialised;
  
  //Color values for the overlay on the screen based on the temperature
  color temperaturecol, coldcol, warmcol, currtempcol;
  
  //Constructor
  Terrain(){
    //Sets initial values for the soil and sky
    this.lheight = 425;
    this.soilcol = color(99,76,47);
    this.currsoilcol = soilcol;
    this.skycol = color(173,236,255);
    this.currskycol = skycol;
    
    //Creates arraylists to be filled for the soil details
    this.moisturesoil = new ArrayList();
    this.moisturesoilcol = new ArrayList();
    this.moisturesoilsize = new ArrayList();
    
    this.nutrientsoil = new ArrayList();
    this.nutrientsoilcol = new ArrayList();
      
    this.soilinitialised = false; //Sets status of soil initialisation
    
    //Creates temperature colors and sets status
    this.temperaturecol = color(255,255,255,0);
    this.warmcol = color(232, 155, 72, 26);
    this.coldcol = color(140, 201, 237, 26);
    this.currtempcol = temperaturecol;
    this.tempinitialised = false; //to prevent weird glitch at the stat
    
  }
  
  //Methods
  
  //Method to draw the terrain
  void drawTerrain(){
    //Draws the sky
    fill(this.currskycol);
    noStroke();
    rect(45,45,510,600);
    
    //Draws the soil
    fill(this.currsoilcol);
    noStroke();
    rect(45, this.lheight, 510, 225); 
    
    //Draws the soil nutrients
    for (int i = 0; i<this.nutrientsoil.size(); i++){
      fill(unhex(this.nutrientsoilcol.get(i)), 90);
      circle(this.nutrientsoil.get(i).x, this.nutrientsoil.get(i).y, 3);
    }
    
    //Draws the soil "moistures"
    for (int i = 0; i<this.moisturesoil.size(); i++){
      fill(unhex(this.moisturesoilcol.get(i)), 85);
      ellipse(this.moisturesoil.get(i).x, this.moisturesoil.get(i).y, this.moisturesoilsize.get(i).x, this.moisturesoilsize.get(i).y);
    }
    
    //Draws the temperature overlay
    if(tempinitialised){
      noStroke();
      fill(currtempcol);
      rect(45,45,510,600);
    }
  }
  
  
  //Method called if the temperature is adjusted in the GUI
  void tempchanged(){
    tempinitialised = true;
    float tempchange = (temp-17.5)/17.5; //Formula to find the variance of the current temperature from the middle (17.5 degrees)
    color targetcol = color(0,0,0,0); //Placeholder
    
    //If the current temperature is colder
    if (tempchange<0){
      tempchange = abs(tempchange);
      targetcol = this.coldcol;
    }  
    //If the current temperature is warmer
    else if(tempchange>=0){
      targetcol = this.warmcol;
    }
    //Determines and sets the current color to a color in the range depending on how warm or cold the temperature is
    currtempcol = lerpColor(temperaturecol,targetcol,tempchange);
  }
}
