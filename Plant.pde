//Plant Class 

class Plant{
  //Fields
  String type;
  int species; //index of the species used in droplist
  String speciesname;
  PVector pos; //Position of the seed of the plant
  
  float adultheight; // The height the plant will be when it is fully mature
  float currheight; //The current height of the plant
  
  //Variables of the plant's current and original (ideal from plant data) colour
  color plantcol;
  color seedcol;
  color currplantcol; //Variable that uses the plantcol information and changes based on the environment
  color flowcol;
  color currflowcol; //Uses flowcol information and changes based on acidity
  
  //Tracks various data related to the plant's growth
  float growthtime; //how long it takes the plant to reach adult 
  float deathtolerance; //how long it can handle extremely unsuitable conditions
  float growthrateperday; // growth rate of the plant in pixels per day
  float growthmultiplier; // growth multiplier calculated from the environmental factors
  float pdayspassed; //age of the plant
  float plantdate; //the date when the seed was planted
  
  //Tracks the current status of the plant
  boolean alive;
  boolean dying;
  boolean planting;
  boolean growing;
  
  //Tracks the plant's suitability to the environment's aspects
  float stemp, sacid, snutrients, ssun, smoisture; //factors of the suitability for each aspect
  boolean temps, acids, nutrients, suns, moistures; //booleans on if the aspect is suitable or not
  
  //Variables to track reacting to the sun
  float currangle;
  boolean phototropism;
  
  //Array that holds the plant's needs
  Need[] needs = new Need[5];
 
 
  //Constructor
  Plant(int s, float x, float y){
   this.species = s; //sets species based on the type the user has selected
   this.pos = new PVector(x,y); //creates a placeholder for the position
   
   //Initialises statuses
   this.planting = true;
   this.growing = false;
   this.alive = true;
   
   //Initialises the flower colour for hydrangeas
   this.flowcol = color(180, 17, 209);
   this.currflowcol = this.flowcol;
   
   //Obtains the plant data and fills the Plant object using it
   getPlantData(this);
   
   this.currangle = - PI/2; // growing angle straight up on the screen
   
   //Initial plant colour is its healthy ideal colour
   this.currplantcol = plantcol;
   
   //Initially set all environmental aspects to be suitable
   this.temps = true;
   this.acids = true;
   this.nutrients = true;
   this.suns = true;
   this.moistures = true;
   
   //Initialises more values
   this.deathtolerance = 0;
   this.pdayspassed = 0; //plant's age starts at 0
   this.growthmultiplier = 1; //initially growing at normal rate
   
   //Calculates the growth rate per day using the height of a mature plant and the time it takes for the plant to reach there
   this.growthrateperday = this.adultheight/this.growthtime;
 }
 
 //Methods:
 
 //Method that draws the seed when the user is planting it
 void plantseed(){
   getPosfromMouse(this); //uses the current mouses position
   fill(seedcol, 70); //ensures the seed colour is correct for the species
   noStroke();
   ellipse(this.pos.x, this.pos.y, 15, 15);
  
 }
 
 //Method that draws the plant based on its status and species
 void drawPlant(){
   
   if(this.planting){ // draws the plant as a seed if the user is currently planting it
     plantseed();
   }
   
   //If the plant is not being planted currently
   else if(!this.planting){
     noStroke();
     fill(this.seedcol);
     ellipse(this.pos.x, this.pos.y, 15, 15);
     
     if(!this.planting && simpaused || !this.planting && simgrowing){ //if the simulation has been running (if time has passed) and is currently doing so or is paused
       
       stroke(this.currplantcol);
  
       strokeWeight(1.5);
       
       //calculates new positions of the plant
       float newx = currheight*cos(currangle);
       float newy = currheight*sin(currangle);
       PVector toppos = new PVector(newx + pos.x, newy + pos.y);
       PVector bottompos = new PVector(this.pos.x, this.pos.y);
       
       //Calls drawing functions based off the type of plant it is
       if (this.species == 0){
         this.drawFern(bottompos, toppos, 2); // two levels, one for the pinna and one for the pinnules
       }
       else if (this.species == 1){
         this.drawPeaplant(bottompos, toppos);
       }
       else if (this.species == 2){
         int mtlevel = int(map(this.pdayspassed, 0, this.growthtime,1,5)); //maps the number of levels of branches a tree has to its age - as it gets older it will have more branches
         this.drawMapletree(bottompos, toppos, mtlevel);
       }
       else if(this.species == 3){
         this.drawPothos(bottompos, toppos);
       }
       else if(this.species == 4){
         this.drawHydrangea(bottompos,toppos);
       }
     }
  }
 }
 
 
 //Specific drawing method for a fern
 void drawFern(PVector start, PVector end, int level){
   line(start.x, start.y, end.x, end.y); //draws a line from the start to end
   
   if (level <= 0){ //base case, ends recursion when the level is 0
     return;
   }
   
   else if (level > 0){
     //finds the distance over the x and y from the start (base) of that specific leaf/stem to the end (direction vector essentially)
     float dx = end.x-start.x;
     float dy = end.y-start.y;
     
     float mlen = sqrt(pow(dx,2) + pow(dy,2)); //finds the length (magnitude) of that line
     
     float lspread = radians(75); // the angle the fern is open at
     float llength = mlen*0.2; //the length of the smaller level of leaves
     
     float loffset = 0.1; //leaves a gap that is 10% of the total height of the stem/leaf at the base
     
     while (loffset < 0.99){
       llength = mlen*(1-loffset)*0.26; //the length of the smaller level changes as both a percentage of the stem the leaves are on as well as its position to the tip of that step (gets smaller towards the end)
       
       //Finds relative positions for the new middle point of the new smaller level of leaves (which is on the main stem)
       float mpx = lerp(start.x, end.x, loffset); //lerp helps to calculte a point in between the start and the end points, with loffset being how close/far to end point
       float mpy = lerp(start.y, end.y, loffset);
       
       //Creates unit vector for the main branches position
       float nx = dx/mlen;
       float ny = dy/mlen;
       
       //Rotates the unit vector to the left for the left new branch
       float lx = nx*cos(lspread) - ny*sin(lspread);
       float ly = nx*sin(lspread) + ny*cos(lspread);
       
       //Rotates the unit vector to the right for the new right branch
       float rx = nx*cos(-lspread) - ny*sin(-lspread);
       float ry = nx*sin(-lspread) + ny*cos(-lspread);
       
       //Creates new positions for the ends of the new left branch and right branch
       PVector newlend = new PVector(mpx + llength*lx, mpy + llength*ly); //multipled by llength to ensure that the direction of the smaller level of leaves change
       PVector newrend = new PVector(mpx + llength*rx, mpy + llength*ry);
       
       //Recursive calls to draw the nexxt level of leaves - for example, the first time it will call to draw the pinna, the next it will draw the pinnules
       drawFern(new PVector(mpx,mpy), newlend, level - 1);
       drawFern(new PVector(mpx,mpy), newrend, level - 1);
       
       //Increases the offset value based on the main stem's length
       float branchspacing = 0.21 - map(mlen, 0, this.adultheight, 0, 0.15); //shorter stems would have wider spacing while taller stems have closer together spacing
       loffset += branchspacing; //increments the offset value 
     }
   }
 }
 
 
 //Specific drawing method for a pea plant
 void drawPeaplant(PVector start, PVector end){
   strokeWeight(1.5);
   line(start.x, start.y, end.x, end.y); //draws a line to represent the current plant from the start to end position
   
   //Finds the differences between the start and end components (direction vector components essentially)
   float dx = end.x - start.x;
   float dy = end.y - start.y;
   
   //Unit vector of the direction
   PVector udir = new PVector(dx/this.currheight, dy/this.currheight);
   
   float offset = 10; //distance between leaves
   boolean left = false; // boolean to help alternate leaves on the let and right of the stem
   
   //Going up the stem, leaves are placed at intervals
   for (int i = 10; i<currheight; i += offset){
     //Finds current position on the stem
     float px = start.x + udir.x*i;
     float py = start.y + udir.y*i;
     
     //Finds the perpendicular vector
     float leafx = -udir.y;
     float leafy = -udir.x;
     
     //Flips the direction of the leaves everytime
     if (left){
       leafx = -leafx;
       leafy = -leafy;
     }
     
     //Draws the leaf
     fill(this.currplantcol);
     ellipse(px + leafx, py + leafy, 5, 3);
     left = !left; //Changes the leaf side for the next iteration
   }
 }
 
 
 //Specific drawing method for a maple tree
 void drawMapletree(PVector start, PVector end, int level){
   
   //Adjusts the thickness of the lines drawn based on if the branch is a trunk, side branch, or twig etc.
   strokeWeight(level+2);
   
   //Base case
   if (level == 0){
     line(start.x, start.y, end.x, end.y); //draws the branch
     return; //Ends recursion
   }
   
   //If the recursion has not reached the base case
   else if (level > 0){
     line(start.x, start.y, end.x, end.y); //Draws the current branch
     
     //Calculates the differences between start and end components for the current branch
     float dx = end.x - start.x;
     float dy = end.y - start.y;
     
     float blength = sqrt(pow(dx,2) + pow(dy,2));  //Calculates the branch's length
     
     //Creates unit vector for the current branch
     float ux = dx/blength;
     float uy = dy/blength;
     
     //Sets the length of the smaller branch and its angle from the current branch
     float sblength = blength*0.65;
     float bangle = PI/4;
     
     //Rotates the unit vector left
     float lx = ux*cos(bangle) - uy*sin(bangle);
     float ly = ux*sin(bangle) + uy*cos(bangle);
     
     //Rotates the unit vector to the right
     float rx = ux*cos(-bangle) - uy*sin(-bangle);
     float ry = ux*sin(-bangle) + uy*cos(-bangle);
     
     //Calculates the new pvectors for the smaller branches endpoints
     PVector newlend = new PVector(end.x+lx*sblength, end.y+ly*sblength);
     PVector newrend = new PVector(end.x+rx*sblength, end.y+ry*sblength);
     
     //Recursive calls for the left and right branches
     drawMapletree(end, newlend, level-1);
     drawMapletree(end, newrend, level-1);
   }
 }
 
 
 //Specific drawing method for pothos plants
 void drawPothos(PVector start, PVector end){
   strokeWeight(1);
   
   //Sets how wavy the plant is (amp and hs of a sine function)
   float amp = 7;
   float hs = 0.1;
   
   boolean left = false; //boolean to track leaves
   
   //draws a dot at each pixel along the plants height in a sine wave to create wavy effect
   for(int i = 1; i < currheight; i++){
     float py = start.y - i; //y position just increases upwards
     float px = start.x + amp*sin(hs*i); //x position uses sine wave to be drawn back and forth
     
     circle(px,py,2); //Draws the dot at that point
     
     //Draws leaves at intervals
     if (i % 10 == 0){
       float lwidth = -10;

       if (!left){ //If leaf is on the other side
         lwidth = 10;
       }
       
       //Draws the plant's leaves
       fill(this.currplantcol);
       ellipse(px, py, lwidth, 4);
       left = !left; //Flips next leaf to the other side
     }
   }
}
   
 
 //Specific method to draw a hydrangea plant
 void drawHydrangea(PVector start, PVector end){
   
   fill(this.currplantcol);
   strokeWeight(2);
   stroke(this.currplantcol);
   
   //Draws main stem as a line from the start to the end of the plant
   line(start.x, start.y, end.x, end.y);
   
   //Finds direction vector
   float dx = end.x - start.x;
   float dy = end.y - start.y;
   
   //Creates unit vector  to represent the stem
   PVector udir = new PVector(dx/this.currheight, dy/this.currheight);
   
   boolean left = false;
   
   //Going up the stem, leaves and flowers are drawn
   for (int i = 0; i<currheight; i ++){
     
     //Positions of leaf/flower on the stem based on the i value
     float px = start.x + udir.x*i;
     float py = start.y + udir.y*i;
     
     //For the leaves, finds perpendicular vector
     float leafx = -udir.y;
     float leafy = -udir.x;
     
     //Flowers and leaves are only drawn once the stem is longer than 10 pixels
     if (i>10){
       
       //Draws alternating leaves
       if (i%6 ==0){ 
         
         if (left){ //Alternates direction 
           leafx = -leafx;
           leafy = -leafy;
         }
         
         fill(this.plantcol);
         ellipse(px + leafx, py + leafy, 8, 5);
         left = !left;
       }
       
       //Draws flower clusters occasionally
       if (i%17 == 0){
         
         //Updates the flower colour based on the acidity of the soil
         this.getHydrangeacol();
         fill(this.currflowcol);
         noStroke();
         
         for (int j = 0; j<8; j++){
           //creates random horizontal x value for each flower of the hydrangeas
           float hx = start.x + 8*sin(i);
           
           //Draws random clustered petals
           float angle = TWO_PI*j/6;
           float radius = 6 + 3*sin(j*12);
           
           ellipse(hx+cos(angle),py, radius, radius);
          }
       }
      }
   }
  }


  //Updates the colour of the hydrangea flowers based on soil acidity
  void getHydrangeacol(){
   //Possible hydrangea flower colours - it is blueish when acidic and purple pink when grown in more basic soil
   color basehydrangea = color(252, 58, 194);
   color acidhydrangea = color(130, 145, 255);
   
   float acidvariance = (soilacid-6.7)/6.7; //Formula to find the variance from an optimal/more neutral pH
   
   color targetcol = color(0,0,0,0); //placeholder for the colour the hydrangea should be
    
    //If the soil is more acidic than 6.7
    if (acidvariance<0){
      acidvariance = abs(acidvariance);
      targetcol = acidhydrangea; //sets the target colour to that of a hydrangea grown in acidic soil
    }  
    //If the soil is neutral/more basic than 6.7
    else if(acidvariance>=0){
      targetcol = basehydrangea; //pink/magenta flowers
    }
    
    //Finds colour in between the current colour and the target colour based off of how much the pH varied from 6.7
    this.currflowcol = lerpColor(flowcol,targetcol,acidvariance);   
  }
  
  
   //Function that grows the plant based on growth conditions
   void grow(float pdp){
     if (this.phototropism){
       this.updatetosun(); //updates the plant in response to the sun if it displays phototropism
     }
     
     //Creates a multiplier that adjusts the speed of growth based off of how suitable the environment is
     this.growthmultiplier = this.stemp*this.sacid*this.snutrients*this.ssun*this.smoisture;
   
     //Increases the current height using the growth rate, time passed, and environment multiplier
     this.currheight += this.growthrateperday * pdp *this.growthmultiplier;
     
     //Ensures that the height doesn't grow pass the plant's maximum height
     if (this.currheight >= this.adultheight){
       this.currheight = adultheight;
     } 
   }
 
 
   //Function that gradually kills the plant based on the type of environmental stress
   void plantdecay(String type){
     
     //Sets a random death tolerance if not already dying
     if (!this.dying){
      deathtolerance = random(10,80);
      }
       
      this.dying = true; //Sets dying to true
     
     //Kills plant if the death tolerance is used up
    if (deathtolerance <= 0){
      this.alive = false;
    }
    
    //Applies changes in coloring and reduces the tolerance based on each stress type;
    if (type.equals("temperature")){ //Yellows/browns the plant in response
      this.currplantcol = color(red(this.currplantcol)+1, green(this.currplantcol)+1, blue(this.currplantcol)-1.8);
      this.currflowcol = color(red(this.currflowcol)-2, green(this.currflowcol)-1, blue(this.currflowcol)-2.8);
      deathtolerance--;
    }
    
    else if (type.equals("acidity")){ //Browns the plant in response
      this.currplantcol = color(red(this.currplantcol)+1.5, green(this.currplantcol)+1.5, blue(this.currplantcol)-1.6);
      this.currflowcol = color(red(this.currflowcol)-3, green(this.currflowcol)-3, blue(this.currflowcol)-4.8);
      deathtolerance--;
    }
    
    else if (type.equals("nutrients")){ //Plant turns reddish brown in response
      this.currplantcol = color(red(this.currplantcol)+1.7, green(this.currplantcol)+2, blue(this.currplantcol)-2.2);
      this.currflowcol = color(red(this.currflowcol)-2, green(this.currflowcol)-3, blue(this.currflowcol)-4.8);
      deathtolerance--;
    }
    
    else if (type.equals("sun")){ //Plant turns brown in response
      this.currplantcol = color(red(this.currplantcol)+1, green(this.currplantcol)+0.7, blue(this.currplantcol)-5.4);
       this.currflowcol = color(red(this.currflowcol)-2, green(this.currflowcol)-2, blue(this.currflowcol)-5);
      deathtolerance--;
    }
    
    else if (type.equals("moisture")){ //Plant turns a darker brown in response
      this.currplantcol = color(red(this.currplantcol)+1.7, green(this.currplantcol)+2, blue(this.currplantcol)-2);
       this.currflowcol = color(red(this.currflowcol)-2, green(this.currflowcol)-3, blue(this.currflowcol)-2.8);
      deathtolerance--;
    }
  }
  
  
  //Function that restores a plant's health/color
  void plantheal(){
    this.dying = false;
    
    color newcol = lerpColor(this.currplantcol, this.plantcol, random(0.07, 0.3)); //restores the color back to a healthy color by a random amounts (as to not have sudden dramatic colour change)
    currplantcol = newcol;
  }
  
  
  //Function for phototropism that adjusts plant growth direction towards the sun
  void updatetosun(){
    //Vector for current direction of growth
    PVector currdir = new PVector(cos(currangle), sin(currangle));
    
    // Calculates vector from plant pos to sun
    PVector ptosun = PVector.sub(sunpos, pos);
    
    //Finds a vector perpendicular to the current direction (on the left of the plant)
    PVector normal = new PVector(-currdir.y, -currdir.x);
    
    //Dot product to check which which side the sun is on (based on if the angle is acute, obtuse, or right)
    float dp = normal.x*ptosun.x + normal.y*ptosun.y;
    
    //Rotates the current angle towards the sun accordingly
    if (dp > 0) //If acute angle
      currangle += radians(2/this.growthrateperday);
    else if (dp < 0) //If obtuse angle
      currangle -= radians(2/this.growthrateperday);
     
   //Ensures the plant doesn't bend unrealistically far
   if (currangle > -PI/2 + 0.08)
     currangle = -PI/2 + 0.08;
   else if (currangle < -PI/2 - 0.08)
     currangle = -PI/2 - 0.08;
  }
}
