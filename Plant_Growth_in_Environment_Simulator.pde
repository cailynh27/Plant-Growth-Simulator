// ------ Plant Growth Simulator ----
// This program simulates the growth of plants in an environment with various adjustable factors

//Importing G4P
import g4p_controls.*;

//Creating ArrayLists to store the plants created
ArrayList<Plant> plants = new ArrayList(); //Main arraylist of plants
ArrayList<Plant> newlyplantedplants = new ArrayList(); //Arraylist of plants added in a frame
ArrayList<Plant> plantstoremove = new ArrayList(); //Arraylist of plants removed in a frame

//Global variables for object movements (such as when planting seeds);
float objectmvmnteasing = 0.3; // eases the position of the object when starting/ending movement to make it look more smooth
float objectyoffset = 0;
float objectxoffset = 0;
boolean objectmving = false; //boolean that tracks if the user is currently moving an object or not

//Global variable that tracks if the button that starts the simulation has been clicked
boolean startsimclicked = false;

//Placeholder for mouse position
PVector mousepos;

//Initialising states of the simulation
boolean simgrowing = false; //not initally growing
boolean simpaused = false; //not initially paused
boolean currplantingplant = false; //user is not initially planting a plant

//Initialising of global variables that track the time passed
float simdayspersecond = 1;
float dayspassed = 0;

//Placeholder to be filled for the background/ground
Terrain terrain;

//Placeholder to be filled to later read the plant's data from files
String[] plantdata;

//Global variables for the current environment values
float sun, temp, soilacid, soilnutrients, soilmoisture;
int weathertype;

//Creating global variables for the sun
PImage sunimg;
PVector sunpos;
boolean sunmoving;

//Creating GImageButtons to import images into other windows other than the main one later
GImageButton title, ferntitle, peaplanttitle, mapletitle, pothostitle, hydrangeatitle; //Images for the main title and each information screen
GImageButton tutpage1, tutpage2, tutpage3, tutpage4, tutpage5, tutpage6, tutpage7, tutpage8, tutpage9, tutpage10; //Images for the tutorial

//More initialising of global variables
Plant selectedplant = null;
int tutpage = 0;


void setup(){
  frameRate(60); //Sets frameate of 60 frames per second
  size(600,600);
  createGUI(); //Creates the gui controls and windows
  
  //Loads information of the file of plant data (with each line as a string)
  plantdata = loadStrings("plant data.txt");
  
  //Creating GImagebuttons for title images by loading photos
  title = new GImageButton(startwindow, 70, 15, 160, 80, new String[] {"titleimg.png"});
  ferntitle = new GImageButton(plantinfowindow, 0, 0, 225, 100, new String[] {"ferntitle.png"});
  peaplanttitle = new GImageButton(plantinfowindow, 0, 0, 225, 100, new String[] {"peaplanttitle.png"});
  mapletitle = new GImageButton(plantinfowindow, 0, 0, 225, 100, new String[] {"mapletitle.png"});
  pothostitle = new GImageButton(plantinfowindow, 0, 0, 225, 100, new String[] {"pothostitle.png"});
  hydrangeatitle = new GImageButton(plantinfowindow, 0, 0, 225, 100, new String[] {"hydrangeatitle.png"});
  
  //Creates GImagebuttons for each tutoal page
  tutpage1 = new GImageButton(tutorialwindow, 0, 0, 300,200, new String[] {"tutpage/tutpage1.png"});
  tutpage2 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage2.png"});
  tutpage3 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage3.png"});
  tutpage4 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage4.png"});
  tutpage5 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage5.png"});
  tutpage6 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage6.png"});
  tutpage7 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage7.png"});
  tutpage8 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage8.png"});
  tutpage9 = new GImageButton(tutorialwindow, 0, 0, 300, 200,  new String[] {"tutpage/tutpage9.png"});
  tutpage10 = new GImageButton(tutorialwindow, 0, 0, 300, 200, new String[] {"tutpage/tutpage10.png"});
  
  //Initalises variables for the sun
  imageMode(CENTER);//sets image mode around the center coordinates
  sunimg = loadImage("sun.png"); //loads sun image
  sunpos = new PVector(300,22.5);
  sun = 80;
  
  //Creates the terrain
  terrain = new Terrain();
  
  //Sets initial window visibility so that only start window is shown
  hideMainWindow();
  startwindow.setVisible(true);
  plantgui.setVisible(false);
  plantinfowindow.setVisible(false);
  tutorialwindow.setVisible(false);
}


void draw() {
  // Calculates the rate of days per frame using the currently selected value of days per second
  float daysperframe = simdayspersecond/60;
  if (simgrowing){ //increments the number of days passed when the simulation is running
    dayspassed += daysperframe;
  }
  
  //Draws background dark green colour
  background(#0C4324);
  
  //Obtains the initial environment values
  getEnviroValues();
  
  //Calls function to draw the sun;
  drawSun();
  
  //Initialises the details (of nutrients and moisture) at the start of the program
  if (!terrain.soilinitialised){ //checks if soil has been initialised
    soilfill(terrain);
    terrain.soilinitialised = true;
  }
  
  //Draws the terrain
  terrain.drawTerrain();

  //Displays the text of how may days have passed in the simulation
  fill(0);
  text("Day: " + int(dayspassed), 500, 63);
  
  //For loop for every plant in the arraylist plants
  for (Plant p:plants){
    
    if (simgrowing){ // if the simulation is running
      if (!p.planting && p.alive){ // checks if the plants are alive and not currently being planted as a seed
        p.growing = true; // plants are then currently growing
        
        // calculates the age of the plant
        float currpdayspassed = dayspassed - p.plantdate; // how many simulation days it has been since the plant was planted
        float numdayssince = currpdayspassed - p.pdayspassed; // how many days it has been since the plant was last updated
        
        //updates the age of the plant
        p.pdayspassed = dayspassed - p.plantdate; 
        
        // Evaluates the environment based on the needs of the plant
        evaluateenvironment(p,p.needs);
        
        //Calls function to update the growth of the plant with how many days since it was last updated
        p.grow(numdayssince);
        
      }
    } 
    //Draws the plant
    p.drawPlant();
  }
  
  //Adjusts the arraylist of plants with updates of adding or removing to prevent concurrent modification exception errrors
  if (newlyplantedplants.size()>0){ // checks if there is anything in the arraylist of new planted plants
    plants.addAll(newlyplantedplants); //adds the plant(s) and then clears the arraylist
    newlyplantedplants.clear();
  }
  
  if (plantstoremove.size()>0){ // checks if there is anything to remove in this frame
    plants.removeAll(plantstoremove);
    plantstoremove.clear(); // removes from the plants arraylist and then clears it
  }
  
  //Draws current weather conditions
  drawWeather();
}
