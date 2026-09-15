/* =========================================================
 * ====                   WARNING                        ===
 * =========================================================
 * The code in this tab has been generated from the GUI form
 * designer and care should be taken when editing this file.
 * Only add/edit code inside the event handlers i.e. only
 * use lines between the matching comment tags. e.g.

 void myBtnEvents(GButton button) { //_CODE_:button1:12356:
     // It is safe to enter your event code here  
 } //_CODE_:button1:12356:
 
 * Do not rename this tab!
 * =========================================================
 */

synchronized public void plantcontrol_draw(PApplet appc, GWinData data) { //_CODE_:plantgui:567311:
  appc.background(230);
} //_CODE_:plantgui:567311:

public void startsim_click(GButton source, GEvent event) { //_CODE_:startsimbutton:361106:
  //If the button has not been clicked previously (simulation isn't running)
  if (!startsimclicked){
    startsimbutton.setText("Pause"); //Sets the text of the button to "Pause"
    simpaused = false; // the simulation is running
  }
  
  //If the button has been clicked the second time
  else if(startsimclicked){
    startsimbutton.setText("Start"); //Sets the text of the button back to "Start"
    simpaused = true; //Pauses the simulation
  }
  
  //Reverses the statuses
  startsimclicked = !startsimclicked;
  simgrowing = !simgrowing;
  
  //Calls function that updates the counting of time passed in the simulation
  simtimevalueschanged();
  
} //_CODE_:startsimbutton:361106:

public void resetbutton_click(GButton source, GEvent event) { //_CODE_:reset:484080:
  //Resets all values for the simulation
  simgrowing = false;
  simdayspersecond = 1;
  dayspassed = 0;
  
  //Resets start button
  startsimbutton.setText("Start");     
  startsimclicked = false;
  
  //Clears plants ArrayList by creating a new empty one
  plants = new ArrayList();
  
} //_CODE_:reset:484080:

public void simspeed_changed(GCustomSlider source, GEvent event) { //_CODE_:simulationspeed:649916:
  simtimevalueschanged(); //Calls function that updates the counting of time passed in the simulation
} //_CODE_:simulationspeed:649916:

public void addplant_click(GButton source, GEvent event) { //_CODE_:addplantbutton:448221:
  Plant newplant = new Plant(planttypedroplist.getSelectedIndex(), 300, 425); //Creates new plant to be added of the type the user selected
  newlyplantedplants.add(newplant); //Adds the plant to the ArrayList that will be added to the main plants ArrayList
  
  currplantingplant = true; //sets its initial status of planting to be true
} //_CODE_:addplantbutton:448221:

public void planttypelist_click(GDropList source, GEvent event) { //_CODE_:planttypedroplist:400999:

} //_CODE_:planttypedroplist:400999:

public void weatherdroplist_click(GDropList source, GEvent event) { //_CODE_:weatherdroplist:824421:
  getEnviroValues(); //Calls function that extracts the values of the environment of the GUI
  updateEnviroGUI(); //Updates GUI values based on the weather type
} //_CODE_:weatherdroplist:824421:

public void sunlightslider_changed(GCustomSlider source, GEvent event) { //_CODE_:sunlightslider:942350:
  getEnviroValues(); //Calls function that extracts the values of the environment of the GUI
} //_CODE_:sunlightslider:942350:

public void tempslider_changed(GCustomSlider source, GEvent event) { //_CODE_:tempslider:867580:
  getEnviroValues(); //Calls function that extracts the values of the environment of the GUI
  terrain.tempchanged(); //Calls function that changes how the temperature is displayed based on the new temp value
} //_CODE_:tempslider:867580:

public void acidityslider_changed(GCustomSlider source, GEvent event) { //_CODE_:acidityslider:610495:
  getEnviroValues(); //Calls function that extracts the values of the environment of the GUI
} //_CODE_:acidityslider:610495:

public void nutrientsslider_changed(GCustomSlider source, GEvent event) { //_CODE_:nutrientsslider:256366:
  getEnviroValues(); //Calls function that extracts the values of the environment of the GUI
  soilfill(terrain); //Updates the soil details accordingly
} //_CODE_:nutrientsslider:256366:

public void moistureslider_changed(GCustomSlider source, GEvent event) { //_CODE_:moistureslider:434573:
  getEnviroValues(); //Calls function that extracts the values of the environmental GUI
  soilfill(terrain); //Updates the soil details accordingly
} //_CODE_:moistureslider:434573:

synchronized public void startwin_draw(PApplet appc, GWinData data) { //_CODE_:startwindow:779081:
  appc.background(#D0F5E5);
} //_CODE_:startwindow:779081:

public void progstartbutton_click(GButton source, GEvent event) { //_CODE_:programstart:940878:
  //Sets the start window to false once the user clicks "Start Program" and shows the GUI window
  startwindow.setVisible(false);
  plantgui.setVisible(true);
  
  //Displays the main window
  showMainWindow();
  
} //_CODE_:programstart:940878:

public void Instructions_click(GButton source, GEvent event) { //_CODE_:Instructions:830457:
  //Shows tutorial screen and relevant pages 
  showtut();
  tutorialwindow.setVisible(true);
} //_CODE_:Instructions:830457:

synchronized public void plantinfowindow_draw(PApplet appc, GWinData data) { //_CODE_:plantinfowindow:631201:
  appc.background(230);
  
  //Shows information of selected plant
  if (selectedplant != null){
    //Shows button to remove the plant
    removeplantbutton.setVisible(true);
    
    //Displays status and age
    appc.fill(#0C4324);
    appc.textSize(15);
    appc.text(selectedplant.alive ? "Status: Alive" : "Status: Dead", 16, 115); //Display status
    appc.text("Age: " + int(selectedplant.pdayspassed) + " days", 16, 130); //Displays age
    
    appc.fill(#40715D);
    appc.textSize(12);
    
    //Display needs information
    appc.text("Sunlight Requirements (%): \n" + selectedplant.needs[3].optimalrangeMin + " - " + selectedplant.needs[3].optimalrangeMax, 16, 155);
    appc.text("Temperature Requirements (°C): \n" + selectedplant.needs[0].optimalrangeMin + " - "+ selectedplant.needs[0].optimalrangeMax, 16, 185);
    appc.text("Soil Acidity Requirements (pH): \n" + selectedplant.needs[1].optimalrangeMin + " - " + selectedplant.needs[1].optimalrangeMax, 16, 215);
    appc.text("Soil Nutrient Requirements (%): \n" + selectedplant.needs[2].optimalrangeMin + " - " + selectedplant.needs[2].optimalrangeMax, 16, 245);
    appc.text("Soil Moisture Requirements (%): \n" + selectedplant.needs[4].optimalrangeMin + " - " + selectedplant.needs[4].optimalrangeMax, 16, 275);
  }
 else{ // If no plant has been selected (if the plant is deleted)
    appc.fill(#0C4324);
    appc.textSize(25);
    appc.text("No plant selected", 20, 170);
    appc.fill(#40715D);
    appc.textSize(10);
    appc.text("Click on a plant's seed to view its information! ", 20, 190);
    removeplantbutton.setVisible(false); //Removes option to remove plant as none is selected to remove
 }
} //_CODE_:plantinfowindow:631201:

public void closebutton_click(GButton source, GEvent event) { //_CODE_:closebutton:924452:
  //Hides information window and related buttons
  hideSpeciesButtons();
  plantinfowindow.setVisible(false);
  selectedplant = null; //plant is no longer selected
  
} //_CODE_:closebutton:924452:

public void removepltbutton_click(GButton source, GEvent event) { //_CODE_:removeplantbutton:817370:
  //Removes selected plant from the ArrayList of plants
  plantstoremove.add(selectedplant);
  
  //Removes the displays pertinent to that plant
  hideSpeciesButtons();
  selectedplant = null;
  
} //_CODE_:removeplantbutton:817370:

synchronized public void tutorialwin_draw(PApplet appc, GWinData data) { //_CODE_:tutorialwindow:217965:
  appc.background(230);
  tutorialwindow.addMouseHandler(this, "mouseClickedTutorial"); //creates mouse handler for this window
} //_CODE_:tutorialwindow:217965:



// Create all the GUI controls. 
// autogenerated do not edit
public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.BLUE_SCHEME);
  G4P.setMouseOverEnabled(false);
  surface.setTitle("Sketch Window");
  plantgui = GWindow.getWindow(this, "Plant Controls", 0, 0, 280, 510, JAVA2D);
  plantgui.noLoop();
  plantgui.setActionOnClose(G4P.KEEP_OPEN);
  plantgui.addDrawHandler(this, "plantcontrol_draw");
  startsimbutton = new GButton(plantgui, 10, 32, 80, 30);
  startsimbutton.setText("Start");
  startsimbutton.addEventHandler(this, "startsim_click");
  label1 = new GLabel(plantgui, 10, 7, 129, 20);
  label1.setText("Simulation Controls:");
  label1.setOpaque(false);
  reset = new GButton(plantgui, 98, 31, 80, 30);
  reset.setText("Reset");
  reset.addEventHandler(this, "resetbutton_click");
  label2 = new GLabel(plantgui, 10, 68, 223, 20);
  label2.setText("Simulation Speed (Days per Second)");
  label2.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  label2.setOpaque(false);
  simulationspeed = new GCustomSlider(plantgui, 11, 98, 187, 40, "grey_blue");
  simulationspeed.setShowValue(true);
  simulationspeed.setShowLimits(true);
  simulationspeed.setLimits(1.0, 1.0, 30.0);
  simulationspeed.setNbrTicks(10);
  simulationspeed.setNumberFormat(G4P.DECIMAL, 0);
  simulationspeed.setLocalColorScheme(GCScheme.PURPLE_SCHEME);
  simulationspeed.setOpaque(false);
  simulationspeed.addEventHandler(this, "simspeed_changed");
  addplantbutton = new GButton(plantgui, 178, 184, 80, 30);
  addplantbutton.setText("Add Plant");
  addplantbutton.addEventHandler(this, "addplant_click");
  planttypedroplist = new GDropList(plantgui, 7, 188, 165, 80, 3, 10);
  planttypedroplist.setItems(loadStrings("list_400999"), 0);
  planttypedroplist.addEventHandler(this, "planttypelist_click");
  label3 = new GLabel(plantgui, 8, 153, 114, 20);
  label3.setText("Planting Controls:");
  label3.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  label3.setOpaque(false);
  togGroup1 = new GToggleGroup();
  label4 = new GLabel(plantgui, 8, 171, 80, 20);
  label4.setText("Species");
  label4.setOpaque(false);
  label5 = new GLabel(plantgui, 8, 227, 149, 20);
  label5.setText("Environment Controls:");
  label5.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  label5.setOpaque(false);
  weatherdroplist = new GDropList(plantgui, 8, 253, 132, 80, 3, 10);
  weatherdroplist.setItems(loadStrings("list_824421"), 0);
  weatherdroplist.addEventHandler(this, "weatherdroplist_click");
  label6 = new GLabel(plantgui, 5, 377, 102, 20);
  label6.setText("Soil Acidity (pH)");
  label6.setOpaque(false);
  label7 = new GLabel(plantgui, 7, 283, 111, 21);
  label7.setText("Sunlight Level ");
  label7.setOpaque(false);
  label8 = new GLabel(plantgui, 6, 325, 108, 24);
  label8.setText("Temperature (°C)");
  label8.setOpaque(false);
  label9 = new GLabel(plantgui, 3, 428, 102, 20);
  label9.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  label9.setText("Soil Nutrients (%)");
  label9.setOpaque(false);
  label10 = new GLabel(plantgui, 5, 483, 105, 20);
  label10.setText("Soil Moisture (%)");
  label10.setOpaque(false);
  sunlightslider = new GCustomSlider(plantgui, 114, 274, 152, 40, "grey_blue");
  sunlightslider.setShowValue(true);
  sunlightslider.setLimits(80.0, 0.0, 100.0);
  sunlightslider.setNbrTicks(10);
  sunlightslider.setNumberFormat(G4P.DECIMAL, 2);
  sunlightslider.setLocalColorScheme(GCScheme.GOLD_SCHEME);
  sunlightslider.setOpaque(false);
  sunlightslider.addEventHandler(this, "sunlightslider_changed");
  tempslider = new GCustomSlider(plantgui, 115, 319, 153, 40, "grey_blue");
  tempslider.setShowValue(true);
  tempslider.setLimits(17.5, -15.0, 40.0);
  tempslider.setNbrTicks(11);
  tempslider.setNumberFormat(G4P.DECIMAL, 2);
  tempslider.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  tempslider.setOpaque(false);
  tempslider.addEventHandler(this, "tempslider_changed");
  acidityslider = new GCustomSlider(plantgui, 113, 367, 154, 40, "grey_blue");
  acidityslider.setShowValue(true);
  acidityslider.setLimits(7.0, 0.0, 14.0);
  acidityslider.setNbrTicks(14);
  acidityslider.setNumberFormat(G4P.DECIMAL, 2);
  acidityslider.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  acidityslider.setOpaque(false);
  acidityslider.addEventHandler(this, "acidityslider_changed");
  nutrientsslider = new GCustomSlider(plantgui, 112, 417, 155, 40, "grey_blue");
  nutrientsslider.setShowValue(true);
  nutrientsslider.setLimits(75.0, 0.0, 100.0);
  nutrientsslider.setNbrTicks(10);
  nutrientsslider.setNumberFormat(G4P.DECIMAL, 2);
  nutrientsslider.setLocalColorScheme(GCScheme.PURPLE_SCHEME);
  nutrientsslider.setOpaque(false);
  nutrientsslider.addEventHandler(this, "nutrientsslider_changed");
  moistureslider = new GCustomSlider(plantgui, 111, 468, 156, 40, "grey_blue");
  moistureslider.setShowValue(true);
  moistureslider.setLimits(60.0, 0.0, 100.0);
  moistureslider.setNbrTicks(10);
  moistureslider.setNumberFormat(G4P.DECIMAL, 2);
  moistureslider.setOpaque(false);
  moistureslider.addEventHandler(this, "moistureslider_changed");
  startwindow = GWindow.getWindow(this, "startwindow", 500, 200, 300, 200, JAVA2D);
  startwindow.noLoop();
  startwindow.setActionOnClose(G4P.KEEP_OPEN);
  startwindow.addDrawHandler(this, "startwin_draw");
  programstart = new GButton(startwindow, 108, 112, 80, 29);
  programstart.setText("Start Program");
  programstart.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  programstart.addEventHandler(this, "progstartbutton_click");
  Instructions = new GButton(startwindow, 108, 148, 80, 30);
  Instructions.setText("Instructions");
  Instructions.setLocalColorScheme(GCScheme.PURPLE_SCHEME);
  Instructions.addEventHandler(this, "Instructions_click");
  plantinfowindow = GWindow.getWindow(this, "Plant Information", 1000, 300, 225, 350, JAVA2D);
  plantinfowindow.noLoop();
  plantinfowindow.setActionOnClose(G4P.KEEP_OPEN);
  plantinfowindow.addDrawHandler(this, "plantinfowindow_draw");
  closebutton = new GButton(plantinfowindow, 77, 322, 60, 20);
  closebutton.setText("Close");
  closebutton.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  closebutton.addEventHandler(this, "closebutton_click");
  removeplantbutton = new GButton(plantinfowindow, 116, 105, 80, 30);
  removeplantbutton.setText("Remove Plant");
  removeplantbutton.setLocalColorScheme(GCScheme.RED_SCHEME);
  removeplantbutton.addEventHandler(this, "removepltbutton_click");
  tutorialwindow = GWindow.getWindow(this, "Tutorial", 500, 250, 300, 200, JAVA2D);
  tutorialwindow.noLoop();
  tutorialwindow.setActionOnClose(G4P.KEEP_OPEN);
  tutorialwindow.addDrawHandler(this, "tutorialwin_draw");
  plantgui.loop();
  startwindow.loop();
  plantinfowindow.loop();
  tutorialwindow.loop();
}

// Variable declarations 
// autogenerated do not edit
GWindow plantgui;
GButton startsimbutton; 
GLabel label1; 
GButton reset; 
GLabel label2; 
GCustomSlider simulationspeed; 
GButton addplantbutton; 
GDropList planttypedroplist; 
GLabel label3; 
GToggleGroup togGroup1; 
GLabel label4; 
GLabel label5; 
GDropList weatherdroplist; 
GLabel label6; 
GLabel label7; 
GLabel label8; 
GLabel label9; 
GLabel label10; 
GCustomSlider sunlightslider; 
GCustomSlider tempslider; 
GCustomSlider acidityslider; 
GCustomSlider nutrientsslider; 
GCustomSlider moistureslider; 
GWindow startwindow;
GButton programstart; 
GButton Instructions; 
GWindow plantinfowindow;
GButton closebutton; 
GButton removeplantbutton; 
GWindow tutorialwindow;
