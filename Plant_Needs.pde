//Needs class 

class Need{
  //Fields
  float optimalrangeMin; //the minimum of the optimal rangee
  float optimalrangeMax; //the maximum of the optimal range
  float tolerance; //the tolerance (how far a value can stray outside the range)
  String type; //the type of need
  
  //Constructor
  Need(float mi, float ma, float t, String ty){
    this.optimalrangeMin = mi;
    this.optimalrangeMax = ma;
    this.tolerance = t;
    
    this.type = ty;
  }
 
}
