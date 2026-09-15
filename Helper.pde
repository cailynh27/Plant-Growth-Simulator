// Other Helper functions

//Hides the main window (screen with simulation)
void hideMainWindow(){
  noLoop();
  surface.setVisible(false);
}

//Shows the main window
void showMainWindow(){
  surface.setVisible(true);
  loop();
}

//Function called when GUI related to the simulation time and speed are adjusted
void simtimevalueschanged(){
  if (!simgrowing){ // if the simulation is not running -- paused or reset
    simdayspersecond = 0; // 0 days are being simulated per second
  }
  
  else{ // otherwise, updates the value of days per second to the current GUI value
    simdayspersecond = simulationspeed.getValueF();
  }
}

//Function that reads the plant data from the plant data file and saves it to the plant when constructing it
void getPlantData(Plant s){
  String currplantdata = plantdata[s.species]; //extracts the correct line based on teh plant species
  String[] splitdata = currplantdata.split(","); // splits the values up
  
  // Assigns the species name and adult height based on the first two indices of the split data
  s.speciesname = splitdata[0];
  s.adultheight = float(splitdata[1]) + random(-12,12);
  
  // Extracts and assigns all of the plant's unique need's information
  int j = 2; // index of the splitdata
  for (int i = 0; i < s.needs.length; i++){ // Loops through all of the possible needs
    String[] splitneeds = splitdata[j].split("-");
    s.needs[i] = new Need(float(splitneeds[0]), float(splitneeds[1]), float(splitneeds[2]), splitneeds[3]); //Creates new Need objects based on the plant's data
    j++; //increments j
  }
  
  //Extracts and assigns other plant data
  s.type = splitdata[7];
  
  int[] plantcolourvals = int(splitdata[8].split("-"));
  s.plantcol = color(plantcolourvals[0], plantcolourvals[1], plantcolourvals[2]);
  
  int[]seedcolourvals = int(splitdata[9].split("-"));
  s.seedcol = color(seedcolourvals[0], seedcolourvals[1], seedcolourvals[2]);
  
  s.growthtime = float(splitdata[10]) + random(-10,10);
  s.phototropism = boolean(splitdata[11]);
}


// Function that assigns position of the seed when planting based on the mouse position
void getPosfromMouse(Plant p) {
  
  //Checks to ensure the user is currently planting a seed
  if (p.planting){
    
    //Records the seed's old position
    float oldx = p.pos.x;
    float oldy = p.pos.y;
    
    //Calculates how much the old x position should be offset by
    float dx = mouseX - oldx; //Calculates change in x
    objectxoffset = dx * objectmvmnteasing;  //Applies easing
    
    //Calculates how much the old y position should be offset by
    float dy = mouseY - oldy;
    objectyoffset = dy * objectmvmnteasing;
    
    //Applies offsets to create the current positions of the seeds
    p.pos.x += objectxoffset;
    p.pos.y += objectyoffset;
    
    //Limits the seed to stay within the soil area
    if (p.pos.x <= 45)
      p.pos.x = 51;
      
    else if (p.pos.x >= 555)
      p.pos.x = 548;
      
    if (p.pos.y <= terrain.lheight) 
      p.pos.y = 430;
      
    else if (p.pos.y >= 600)
      p.pos.y = 593;
  }
}


//Function that displays the plant information window and ensures the correct title is shown
void showPlantInfo(Plant p){
  plantinfowindow.setVisible(true); //Displays the plant information window 
  
  hideSpeciesButtons(); //Hides all title buttons
  
  //Shows the correct one
  if (p.species == 0)
    ferntitle.setVisible(true);
  else if (p.species == 1)
    peaplanttitle.setVisible(true);
  else if (p.species == 2)
    mapletitle.setVisible(true);
  else if (p.species == 3)
    pothostitle.setVisible(true);
  else
    hydrangeatitle.setVisible(true);
}


//Function that hides all possible title buttons
void hideSpeciesButtons(){
  ferntitle.setVisible(false);
  peaplanttitle.setVisible(false);
  mapletitle.setVisible(false);
  pothostitle.setVisible(false);
  hydrangeatitle.setVisible(false);
}


//Function to show the correct tutorial page
void showtut(){
  //Sets all images to not be visible
  tutpage1.setVisible(false);
  tutpage2.setVisible(false);
  tutpage3.setVisible(false);
  tutpage4.setVisible(false);
  tutpage5.setVisible(false);
  tutpage6.setVisible(false);
  tutpage7.setVisible(false);
  tutpage8.setVisible(false);
  tutpage9.setVisible(false);
  tutpage10.setVisible(false);
  
  //Shows the correct page based on the tutpage variable
  if (tutpage == 0)
    tutpage1.setVisible(true);
  else if (tutpage == 1)
    tutpage2.setVisible(true);
  else if (tutpage == 2)
    tutpage3.setVisible(true);
  else if (tutpage == 3)
    tutpage4.setVisible(true);
  else if (tutpage == 4)
    tutpage5.setVisible(true);
  else if (tutpage == 5)
    tutpage6.setVisible(true);
  else if (tutpage == 6)
    tutpage7.setVisible(true);
  else if (tutpage == 7)
    tutpage8.setVisible(true);
  else if (tutpage == 8)
    tutpage9.setVisible(true);
  else if (tutpage == 9)
    tutpage10.setVisible(true);
}
