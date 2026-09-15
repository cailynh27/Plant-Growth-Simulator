//Helper functions that relate to the environmental aspects

//Function that evaluates the effects of changes in environmental factors and applies them to the plant
void evaluateenvironment(Plant currpl, Need[] needs){
  
    // Calculates the factor that temperature impacts the plant by
    float tempfactor = checkplantsuitability(temp, needs[0]); // Obtains suitability of the plant in this temperature
    
    if (tempfactor <= 0){ // If the temperature is not suitable for the plant
      currpl.plantdecay("temperature"); //Calls function to decay the plant due to the temperature
      tempfactor = 0; //Constrains the temperature factor back to 0
      currpl.temps = false; //Sets the temperature suitability to false
    }
    else if (tempfactor == 1.0) // If the temperature is optimal for the plant
      currpl.temps = true; // Sets the temperature suitability to true
    
    currpl.stemp = tempfactor; // Updates the temperature factor of the plant accordingy
    
    
    //Calculates the factor that soil acidity impacts the plant by
    float acidfactor = checkplantsuitability(soilacid, needs[1]);
    
    //If the temperature is not suitable for the plant, the plant decays due to the acidity, stunts the plant's growth, and sets the aciditysuitability to false
    if (acidfactor <= 0){
      currpl.plantdecay("acidity");
      acidfactor = 0;
      currpl.acids = false;
    }
    else if (acidfactor == 1.0) //If the acidity is optimal for the plant
      currpl.acids = true; // Sets the suitability of the acidity to true
      
    currpl.sacid = acidfactor; // Updates the plant's acidity factor accordingly
    
    
     //Calculates the factor that soil nutrient percentage impacts the plant by
    float nutrientfactor = checkplantsuitability(soilnutrients, needs[2]);
    
    //If the nutrient percentage is not suitable for the plant
    if (nutrientfactor <= 0){
      currpl.plantdecay("nutrients"); //Plant decays due to nutrient factor
      nutrientfactor = 0;
      currpl.nutrients = false;
    }
    else if (nutrientfactor == 1.0) //If the nutrient percentage is optimal for the plant
      currpl.nutrients = true;
      
    currpl.snutrients = nutrientfactor; // Updates the plant's nutrients factor accordingly
    
    
    //Calculates the factor that the sunlight impacts the plant by
    float sunfactor = checkplantsuitability(sun, needs[3]); //checks its suitability
    
    //If the sunlight is not suitable for the plant
    if (sunfactor <= 0){
      currpl.plantdecay("sun"); // PLant decays due to the sun
      sunfactor = 0;
      currpl.suns = false;
    }
    else if (sunfactor == 1.0) // If the sunlight is optimal for the plant
      currpl.suns = true;
      
    currpl.ssun = sunfactor; // Updates the plant's sunlight factor accordingly
    
    
    //Calculates the factor that the soil moisutre/humidity impacts the plant by
    float moisturefactor = checkplantsuitability(soilmoisture, needs[4]); // checks its suitability
    
    //If the moisture amount is not suitable for the plant
    if (moisturefactor <= 0){
      currpl.plantdecay("moisture"); //Plant decays due to the moisture
      moisturefactor = 0;
      currpl.moistures = false;
    }
    else if (moisturefactor == 1.0) //If the moisture percentage is optimal for the plant
      currpl.moistures = true;
      
    currpl.smoisture = moisturefactor; // Updates the plant's sunlight factor accordingly
    
    //Plant only heals from previous environmental stresses if its current conditions are suitable/optim for it
    if (currpl.temps && currpl.acids && currpl.nutrients && currpl.suns && currpl.moistures){
      currpl.plantheal();
    }
  }


//Helper function to check the suitability of an environmental factor based on the need of the plant
float checkplantsuitability(float valuenum, Need n){
   float d = 0; //variable to be filled that is how far the value is from the optimal range
   
  //If the environmental value is within the optimal range of the plant
  if (valuenum >= n.optimalrangeMin && valuenum <= n.optimalrangeMax){
    return 1.0; // The factor is 1.0 as it is 100% suitability and to be used in the growth multiplier to allow the plant to grow at its normal speed
  }

  //If the environmental value is outside of the optimal range of the plant
  else{
    if (valuenum < n.optimalrangeMin){ //If the value is less than the range
      d = n.optimalrangeMin - valuenum; //Calculates how far it is
    }
    else if (valuenum > n.optimalrangeMax){ //If the value is greater than the range
      d = valuenum - n.optimalrangeMax; //Calculates how far it is
    }
    
    //Calculates how effectively/how much the specific requirement affects the plant growth by (the factor to be used in the helper function above)
    float needfactor = 1.0 - (d/n.tolerance); //tolerance is how far from the range the condition can sway before the plant will rapidly approach death
    
    return needfactor; //returns the value
    /* Interpreting needfactor:
       need factor <= 0 -- can be viewed in function above, basially causes decay in plant
       0 <= needfactor <= 1 -- outside of optimal range but not that far(within tolerance), meaning it will start slowing the growth but it will not decay(kill) the plant
       needfactor = 1 -- inside optimal range, will grow at typical rate */
  }
}


//Helper function that extracts the values from the environmental GUI
void getEnviroValues(){
  weathertype = weatherdroplist.getSelectedIndex();
  sun = sunlightslider.getValueF();
  temp = tempslider.getValueF();
  soilacid = acidityslider.getValueF();
  soilnutrients = nutrientsslider.getValueF();
  soilmoisture = moistureslider.getValueF();
}


//Draws the sun as an image
void drawSun(){
  float sunopacity = map(sun, 0, 100, 0, 255); //adjusts its transparency(alpha value) based on the current sunlight GUI value
  tint(255,sunopacity); //applies the transparency fill value to the image
  image(sunimg, sunpos.x, sunpos.y); //draws it at its position
}


//Helper function that fills the soil with shapes to represent organic matter (nutrients) and moisture
void soilfill(Terrain t){
   int currnumn = t.nutrientsoil.size(); //Sees how many nutrients there currently are
   String[] soilnutrientcolours = {"FF4A230E", "FF7E4C2E", "FF96653F","FFD3C4AF"}; //Array of possible soil nutrient colours
  
  // If more soil nutrients have been added
  if (int(soilnutrients) > currnumn){
    float newaddednum = soilnutrients - currnumn; //calculates the added number
    
    for (int i = 0; i < newaddednum; i++){ //Adds the calculated number of nutrients
      t.nutrientsoil.add(new PVector(random(48,552), random(t.lheight+3, 597))); // Calculates random position within the soil area and adds it to the arraylist ofall the nutrients' positions
      int randomindex = int(random(0, soilnutrientcolours.length)); //Creates random index
      t.nutrientsoilcol.add(soilnutrientcolours[randomindex]); //Adds random colour to arraylist based on the index above
    }
  }
  
  //If soil nutrients have been removed
  else if (int(soilnutrients) < currnumn){
    float removenum = currnumn - soilnutrients; //calculates the number to be removed
    for (int i = 0; i < removenum; i++){
      t.nutrientsoil.remove(t.nutrientsoil.size()-1); //removes the calculated number
    }
  }
  
  //Checks how many "moistures" there are
  int currnumm = t.moisturesoil.size();
  String[] soilmoisturecolours = {"FF483011", "FF342006", "FF211306","FF2C1503", "FF482E19", "502807"}; //Arraylist of varying dark brown shades
  
  //If more have been added
  if (soilmoisture > currnumm){
    float newaddnum = soilmoisture - currnumm;
    
    for (int i = 0; i < newaddnum; i++){ // Adds information for each of the newly added numbers
      t.moisturesoil.add(new PVector(random(48,552), random(t.lheight+3, 597))); // Creates random positioni within the soil area and adds it to the ArrayList of all the moisture piece's positions
      int randomindex = int(random(0, soilmoisturecolours.length));
      t.moisturesoilcol.add(soilmoisturecolours[randomindex]); // Adds random colour to ArrayList of colours for the moisture pieces
      t.moisturesoilsize.add(new PVector(random(2,9), random(2,9))); //Creates random sizes
    }
  }
  
  //If some have been removed
  else if (soilmoisture < currnumm){
    float removenum = currnumm - soilmoisture; //Calculates how many to remove
    for (int i = 0; i < removenum; i++){
      t.moisturesoil.remove(t.moisturesoil.size()-1); //Removes the calculated number
    }
  }
}


//Helper function that draws the weather type based on the GUI
void drawWeather(){
  
  //Cloudy Weather
  if (weathertype == 1){ 
    fill(127,130,134,40);
    rect(45,45,510,600); // Adds gray-ish overlay to create overcast effect
  }
  
  //Rainy Weather
  else if (weathertype == 2){ 
    String[] raincols = {"805196DE", "8082BBF7", "80337ECB","600B3D71", "80055AB2", "601F6DBF"}; //Possible colours of raindrops
    float rainamt = random(40,100); //Random amounts of rain at a time
    
    for (int i = 0; i < rainamt ; i++){ 
      color randomcol = unhex(raincols[int(random(0, raincols.length))]); // Extracts random colour from the array of possible colours
      PVector rainpos = new PVector(random(45, 555), random(45, 600)); //Generates random position of raindrops
      
      //sets stroke values
      stroke(randomcol); 
      strokeWeight(1);
      
      //Draws a line of random length using the random calculated position
      line(rainpos.x, rainpos.y, rainpos.x, rainpos.y + random(3,9));  
    }
  }
  
  //Stormy weather
  else if (weathertype == 3){   
    String[] raincols = {"805196DE", "8082BBF7", "80337ECB","600B3D71", "80055AB2", "601F6DBF"}; //Same as rainy weather above
    float rainamt = random(70,120); //Heavier amounts of rain on average for storms
    
    //Draws precipitation same as Rainy Weather above
    for (int i = 0; i < rainamt ; i++){
      color randomcol = unhex(raincols[int(random(0, raincols.length))]);
      PVector rainpos = new PVector(random(45, 555), random(45, 600));
      
      stroke(randomcol);
      strokeWeight(1);
      
      line(rainpos.x, rainpos.y, rainpos.x, rainpos.y + random(3,9)); 
    }
    
    // Random chance of lightning bolt appearing
    if (random(0,1) < 0.02){ // 2% chance
    
      //Sets stroke to be thicker and yellow
      stroke(255,255,200);
      strokeWeight(3);
      
      //Draws random line across screen
      line(random(100,500), 45, random(100,500), random(420, 530));
    }
    
    //Adds dark purply-gray overlay to create stormy effect
    fill(50,50,70,100);
    rect(45,45,510,600);
  }
  
  //Snowy Weather
  else if (weathertype == 4){
    noStroke();
    float snowamt = random(50,100); //Generates random amount of snow every frame
    
    //Draws the amount of snow at a random position with a random opacity
    for (int i = 0; i < snowamt ; i++){ 
      fill(255,random(130,255));
      circle(random(49, 550), random(45,598), 3);
    }
  }
  
  //Foggy Weather
  else if (weathertype == 5){
    //Adds transluscent gray overlay to create fog effect
    noStroke();
    fill(200, 200, 200, 40);
    rect(45,45,510,600);
  }
}


//Helper function that updates the values shown on the GUI when the weather is changed
void updateEnviroGUI(){
  //Each weather condition has different effects on the environment; moisture, nutrients and acidity is increased through precipitation and temperature and sunlight are adjusted through sky conditions.
  
  //Sunny
  if (weathertype == 0){
    sun = 90;
    temp = random(5,40);
    soilmoisture -= 10;
  }
  
  //Cloudy
  else if (weathertype == 1){ 
    sun = 28;
    temp = random(5,20);
  }
  
  //Rainy
  else if (weathertype == 2){ 
    sun = random(30,70);
    soilmoisture = random(80,100);
    soilnutrients += 10;
    soilacid -= 1; 
   }
  
  //Stormy
  else if (weathertype == 3){
    sun = 20;
    soilmoisture = 94;
    soilnutrients = 80;
    soilacid -= 1;
   }
  
  //Snow
  else if (weathertype == 4){
    sun = 90;
    temp = -3;
    soilmoisture += 14;
    soilnutrients = 87;
    soilacid += random(-1,1);
  }
  
  //Fog
  else if (weathertype == 5){
    sun = 37;
    soilmoisture += 12;
    soilnutrients += 10;
  }
  
  //Updates the GUI values shown to the user 
  sunlightslider.setValue(sun);
  tempslider.setValue(temp);
  acidityslider.setValue(soilacid);
  nutrientsslider.setValue(soilnutrients);
  moistureslider.setValue(soilmoisture);
}
