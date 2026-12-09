
// Creating my variables to store the centre position of the canvas
float centreX;
float centreY;
Table data; // The data variable will hold the columns and rows of my dataset
float x; //float x and y will store the coordinates of each participants circle
float y;
float mouseDistance; //this variable stores the distance between the mouse cursor and the centre of the canvas
int hoveredRing = -1; //this variable stores the currently hovered on ring. -1 meaning that the ring is selected and is making contact with the mouse. 
boolean ShowAppKey = false; // ThIs boolean variable controls whether the app key is displayed on the canvas
//ive created an array to store all the objects in class 
ArrayList<Response> responses = new ArrayList<Response>();




 // ------------------------------------------------------------------------------------------------------------------------------------------




void setup () {
  size(1100, 1200); // This creates a canvas with 1100 width and 1200 height.
  centreX = width/2;
  centreY = height/2;
  loadData();
  
}

void draw () {
  background(255); // This sets my background to a white colour
  mouseDistance = dist(mouseX, mouseY, centreX, centreY);//this will calculate the distance between the mouse cursor and the centre of the canvasd
  hoveredRing = -1; //resets the hovered ring so the program can check the mouse position again
  for (int i=0; i< 8; i++){ //creating a for loop that will loop through all eight rings to check whether the mouse is near one or making contact with one
    float radius = getRingRadius(i); // this will obtain the radius of the current ring the mouse is near
    if (abs(mouseDistance - radius) < 5) { //checking that the pixel is within 5 pixels of the ring
      hoveredRing = i; //stores the index of the ring being hovered over so that a seperate method can display the key at the right ring.
    }
  }
  noFill(); // Adding transparency to the circle
  stroke(0, 200, 255);
 //my loop to draw all eight rings 
  for (int  i =0; i<8; i++) {//starting at 0 circles up till 8 circles are draw
    float radius = getRingRadius(i); //this calls the getRingRadius() method to determine the distances and radius' between the circles
    int totalInRing = countResponsesInRing(i); //this will count how many paticipants belong to this ring 
    ellipse(centreX, centreY, radius * 2, radius * 2); //this draws one of the eight  rings on my canvas
  
  }
  
  drawScreenTimeLabel(); //calling the method to display the screen time Label 
  if (ShowAppKey) {
    drawAppKey();
  }
  for (int ring = 0; ring < 8; ring++){ //starting from the first ring the program will work up to the 8th ring to determine where a participant belongs. 
    int totalInRing = countResponsesInRing(ring); //calling the method whilst int totalRing will tell the method being called hopw many participants have been found.
    int position = 0; //this creates a counter to determine where on the ring each participant is placed  first participant is position 0 second is 1...
    for (int j = 0; j< responses.size(); j++){ //creates an interger called j set its to 0 and repeats the loop while j is smaller than the number of responses.
      Response response = responses.get(j); //using the index j the program retrieves an individual participants response from the Array
      int responseRing = getRingIndex(response.Screen_Time); // this line identifies which ring index corresponding to the ring index the participant belongs to based on their screen time
      if (responseRing == ring) {//this line will check whether the participant belongs to the current ring 
        drawResponse(response, position, totalInRing); //this calls the drawResponse method to draw the participant at their calculated position on the ring
        position++; //moves to the next position around the ring for the next participant
      }
    }
  }
  if (ShowAppKey) {
    drawAppKey();
  }
  
 //creating the main title in the centre of my data visualisation
  fill(0); //adding white fill around the text
  textSize(15); //setting the font
  textAlign(CENTER, CENTER); //aligining the text in the centre of its coordinate
  textFont(createFont("Cooper Black", 18)); //changes the text font to cooper black to give it a bold look
  text("The Data", centreX, centreY-10); //the first line saying the data
  text("Behind the Screen", centreX, centreY+10); //second line beneath it saying behind the screen
  textAlign(LEFT, BASELINE);
  
  drawEmotionKey();// calls the method to display the emotion key 
  drawAppPurposeKey(); //displays the app purpose key
  fill (0,150, 255); //this sets the colour of the button to blue
  rect(850, 1000, 200, 45); // this creates a rectangle shape and places it in possition
  fill(255); //this changes the text colour to white within the button
  textSize(15); 
  textAlign(CENTER, CENTER); //this centres the text in the rectangle
  text("View app key", 950, 1022); //this displays the label in the button that says view app key
  textAlign(LEFT, BASELINE);// this resets the text alignment 

}

void mousePressed(){ //this method detects when the mouse is clicked
  if (mouseX> 850 && mouseX< 1050 && //this if statement checks whether the mouse click is within the ap key button
      mouseY> 1000 && mouseY < 1045) { //range of distance of coordinates where the button can be clicked
        ShowAppKey = !ShowAppKey;//This changes showAppKeey button between true and false and allows the user to displacy or hide the app key.
  }
}
      
// I created a method to read the data from the CSV
void loadData() {
  data = loadTable("responses.csv", "header");

  if (data == null) { //null indicates nothing as in no data in the database
    println("The CSV file could not be loaded");
  } else {
    println("The dataset has been successfully loaded");

    for(int i = 0; i< data.getRowCount(); i++) { //this loop will repeat once for every row in my CSV until every row has been processed.
      int id = data.getInt(i, "response_id"); //extracting of data as seperate attributes
      String time = data.getString(i, "screen_time_range");
      String app = data.getString(i, "most_used_app");
      String purpose = data.getString(i, "most_used_app_purpose");
      String emotion = data.getString(i, "emotion_during_usage");
      Response response = new Response(id, time, app, purpose, emotion);
      responses.add(response);
    }
    //this print statement will give me an indication of how many itemshave been read from the database and will be displayed in my console 
    println("Total responses stored: " + responses.size());
  }
}

// This method relate each response in the data to a vale
int getRingIndex(String screenTime) {

  if (screenTime.equals("Less than 1 hour")) {
    return 0;
  } else if (screenTime.equals("1-2 hours")) {
    return 1;
  } else if (screenTime.equals("2-3 hours")) {
    return 2;
  } else if (screenTime.equals("3-4 hours")) {
    return 3;
  } else if (screenTime.equals("4-5 hours")) {
    return 4;
  } else if (screenTime.equals("5-6 hours")) {
    return 5;
  } else if (screenTime.equals("6-7 hours")) {
    return 6;
  } else if (screenTime.equals("7+ hours")) {
    return 7;
  }

  return -1; //if the screen time category does not match any of the options then -1 is returned as the index
}

// This method calculates the radius of a ring based on its index
float getRingRadius(int ringIndex) {

  if (ringIndex == 0) { // if the ring index is 0, the radius will be 100 pixels
    return 100;
  } else if (ringIndex == 1) { //if the ring index is 1 the radius will be greater at 150 pixels
    return 150;
  } else if (ringIndex == 2) {
    return 200;
  } else if (ringIndex == 3) {
    return 250;
  } else if (ringIndex == 4) {
    return 300;
  } else if (ringIndex == 5) {
    return 350;
  } else if (ringIndex == 6) {
    return 400;
  } else if (ringIndex == 7) {
    return 450;
  }

  return -1; //if the ring index does not match any of the eight categories, it will return -1 to indicate invalid index
}

// This method counts how many responses belong to a particular ring
int countResponsesInRing(int ringIndex) {

  int count = 0; // Stores the number of responses found

  for (int i = 0; i < responses.size(); i++) {

    int responseRing = getRingIndex(responses.get(i).Screen_Time);

    if (responseRing == ringIndex) {
      count++;
    }
  }

  return count;
}


//this method is used to calculate the angle for each participant around the ring
float getParticipantAngle(int position, int totalParticipants) {
  float angle = TWO_PI * position / totalParticipants; //TWO_PI representes 360 degrees which is a total circle. and total participants represents all the participants being represented on the ring
  return angle - HALF_PI; //subtracting HALF_PI allows us to rotate back to the starting position
}

//this method calculates the position of each participant and draws their circle
void drawResponse(Response response, int position, int totalInRing){
  //this line will identify which ring the partciipant belongs to
  int ringIndex = getRingIndex(response.Screen_Time);
  //this line calculates the radius of the ring
  float radius =getRingRadius(ringIndex);
  //this one will calculate the aprticipants angle aroudn the circle
  float angle = getParticipantAngle(position, totalInRing);
  //this will calculate the participants X and Y coordinates
  float x = centreX + radius * cos(angle);
  float y = centreY + radius * sin(angle);

  //drawing the circle for the participants
  fill(EmotionColour(response.emotion_during_usage));
  stroke(AppPurposeColour(response.App_Purpose)); //creating an outline colour around each circle to represent 
  strokeWeight(4); //makes the outline thicker and easier to see   
  circle(x, y, 22);
  fill(0);
  textSize(8);
  textAlign(CENTER, CENTER);
  text(getAppLetters(response.most_used_app), x, y);
  textAlign(LEFT, BASELINE);
}

String getAppLetters(String app) {

  if (app.equals("TikTok")) { //if the app is Tiktok that the user uses most the program will return the abreviation TT
    return "TT";
  } else if (app.equals("Instagram")) {
    return "IG";
  } else if (app.equals("Snapchat")) {
    return "SC";
  } else if (app.equals("WhatsApp")) {
    return "WA";
  } else if (app.equals("YouTube")) {
    return "YT";
  } else if (app.equals("Netflix")) {
    return "NF";
  } else if (app.equals("Spotify")) {
    return "SP";
  } else if (app.equals("Disney+")) {
    return "D+";
  } else if (app.equals("Amazon")) {
    return "AM";
  } else if (app.equals("eBay")) {
    return "EB";
  } else if (app.equals("Vinted")) {
    return "VI";
  } else if (app.equals("Safari")) {
    return "IN";
  } else if (app.equals("Google Maps")) {
    return "GM";
  } else if (app.equals("Gmail")) {
    return "GL";
  } else if (app.equals("iMessage")) {
    return "IM";
  }

  return "?"; //if no app 
}

color EmotionColour(String emotion) {
  if (emotion.equals("Happy")){
    return color (255, 200, 0); //returns yellow
  } else if (emotion.equals ("Relaxed")){
    return color(0,150,255); //return blue
  } else if (emotion.equals ("Bored")){
    return color(150,150,150);  //returns grey
  } else if (emotion.equals ("Anxious")){
    return color(150,0,255);  // returns purple
  } else if (emotion.equals ("Stressed")){
    return color(255,50,50); //returns red
  } else if (emotion.equals ("Excited")) {
    return color (255, 140, 0); //returns orange
  } else if (emotion.equals ("Neutral")) {
    return color (0, 180, 100); //returns dark green
  } else if (emotion.equals ("Curious")) {
    return color (255, 105, 180); //returns pink
  } else if (emotion.equals ("Focused")) {
    return color (139, 70, 20); //returns brown

  }

  return color(0); //returns black if none of the above emotions are applicable which shouldnt happen
}




void drawEmotionKey(){   
  float keyX = 975;
  float keyY = 50;

  fill(0);
  textSize(18);
  text("Emotion Key", keyX, keyY);

  fill(255, 200, 0);
  noStroke();
  circle(keyX, keyY + 25, 12);
  fill(0);
  noStroke();
  textSize(14);
  text("Happy", keyX + 20, keyY + 30);

  fill(0, 150, 255);
  circle(keyX, keyY + 50, 12);
  fill(0);
  noStroke();
  text("Relaxed", keyX + 20, keyY + 55);

  fill(150, 150, 150);
  circle(keyX, keyY + 75, 12);
  fill(0);
  noStroke();
  text("Bored", keyX + 20, keyY + 80);

  fill(150, 0, 255);
  circle(keyX, keyY + 100, 12);
  fill(0);
  noStroke();
  text("Anxious", keyX + 20, keyY + 105);

  fill(255, 50, 50);
  circle(keyX, keyY + 125, 12);
  fill(0);
  noStroke();
  text("Stressed", keyX + 20, keyY + 130);

  fill(255, 140, 0);
  circle(keyX, keyY + 150, 12);
  fill(0);
  noStroke();
  text("Excited", keyX + 20, keyY + 155);

  fill(0, 180, 100);
  circle(keyX, keyY + 175, 12);
  fill(0);
  noStroke();
  text("Neutral", keyX + 20, keyY + 180);

  fill(255, 105, 180);
  circle(keyX, keyY + 200, 12);
  fill(0);
  noStroke();
  text("Curious", keyX + 20, keyY + 205);

  fill(139, 70, 20);
  circle(keyX, keyY + 225, 12);
  fill(0);
  noStroke();
  text("Focused", keyX + 20, keyY + 230);
}

void drawAppKey() { //this method displays the app key when the button is clicked
  //here im creating the white background for the app key 
  fill(255);
  stroke(0);
  rect(700, 300, 350, 440);
  
  //here im creating the app key heading
  fill(0);
  textSize(20);
  textAlign(LEFT, BASELINE);
  text("App Key", 700, 330);
  
  //lisiting all the app abbreviations and their names
  textSize(15); //setting the font size of all the app abreviations 
  text("TT - TikTok", 720, 370);
  text("IG - Instagram", 720, 390);
  text("SC - Snapchat", 720, 410);
  text("WA - WhatsApp", 720, 430);
  text("YT - YouTube", 720, 450);
  text("NF - Netflix", 720, 470);
  text("SP - Spotify", 720, 490);
  text("D+ - Disney+", 720, 510);
  text("AM - Amazon", 720, 530);
  text("EB - eBay", 720, 550);
  text("VI - Vinted", 720, 570);
  text("IN - Internet", 720, 590);
  text("GM - Google Maps", 720, 610);
  text("GL - Gmail", 720, 630);
  text("IM - iMessage", 720, 650);
}

void drawScreenTimeLabel() { // Creating a method that displays the screen-time category when hovering over one of the rings

  if (hoveredRing != -1) { // This if statement checks whether the mouse is currently hovering over a ring, where -1 indicates no ring is selected.
    fill(0); // This sets the text colour to black
    textSize(18); // Declaring a text size of 18
    textAlign(CENTER, CENTER); // This centres the text
    text(getScreenTimeCategory(hoveredRing), centreX, 50); // This will display the screen-time category
    textAlign(LEFT, BASELINE); // This resets the text alignment
  }
}

String getScreenTimeCategory(int ringIndex){
  if (ringIndex ==0){
    return "Less than 1 hour";
  } else if (ringIndex ==1) {
    return "1-2 hours";
  } else if (ringIndex ==2) {
    return "2-3 hours";
  } else if (ringIndex ==3) {
    return "3-4 hours";
  } else if (ringIndex ==4) {
    return "4-5 hours";
  } else if (ringIndex ==5) {
    return "5-6 hours";
  } else if (ringIndex ==6) {
    return "6-7 hours";
  } else if (ringIndex ==7) {
    return "7+ hours";
  }
  return "" ;//noothing to return
}

color AppPurposeColour(String purpose) {
  if (purpose.equals("Communication")) { //checking whether the app purpose is communication
    return color(255, 0, 0);
  } else if (purpose.equals("Work")) {  // Checking whether the app purpose is work
    return color(0, 0, 255); // Returns blue
  } else if (purpose.equals("Entertainment")) {   // checking whether the app purpose is entertainment
    return color(255, 165, 0); // Returns orange
  } else if (purpose.equals("Shopping")) {   // checking whether the app purpose is Shopping
    return color(0, 150, 0); // Returns green
  } else if (purpose.equals("Finding information")) { // checking whether the app purpose is Finding information
    return color(150, 0, 200); // Returns purple

  // Checking whether the app purpose is Studying or learning
  } else if (purpose.equals("Studying or learning")) {
    return color(255, 200, 0); // Returns yellow
  }

  return color(0); // Returns black if no matching purpose is found
}

void drawAppPurposeKey() { // This method displays the key for the different app purpose outline colours
  float keyX = 30; //placing my key in the top left of the screen
  float keyY = 50;
  fill(0);   // Creating the heading for the app purpose key
  textSize(18);
  text("App Purpose Key", keyX, keyY);

  fill(255, 0, 0); // Red represents communication purpose
  circle(keyX, keyY + 25, 12);
  fill(0);
  textSize(14);
  text("Communication", keyX + 20, keyY + 30);

  fill(0, 0, 255);   // blue represents work purpose
  circle(keyX, keyY + 50, 12);
  fill(0);
  text("Work", keyX + 20, keyY + 55);

  fill(255, 165, 0);   // orange represents entertainment purpose
  circle(keyX, keyY + 75, 12);
  fill(0);
  text("Entertainment", keyX + 20, keyY + 80);

  fill(0, 150, 0);   // green represents shopping purpose
  circle(keyX, keyY + 100, 12);
  fill(0);
  text("Shopping", keyX + 20, keyY + 105);

  fill(150, 0, 200);   // Purple represents finding information purpose
  circle(keyX, keyY + 125, 12);
  fill(0);
  text("Finding information", keyX + 20, keyY + 130);

  fill(255, 200, 0);   // yellow represents studying or learning purpose
  circle(keyX, keyY + 150, 12);
  fill(0);
  text("Studying or learning", keyX + 20, keyY + 155);
}


//  I'm creating a class to represent any survey response
class Response {
  int response_Id; //declaring all the attributes of my class and their data type
  String Screen_Time;
  String most_used_app;
  String App_Purpose;
  String emotion_during_usage;

  // Creating a constructor to process each survey response as an object, this will transfer a value from the constructor into the objects attributes
  Response(int id, String time, String app, String purpose, String emotion) {
    response_Id = id;
    Screen_Time = time; 
    most_used_app = app;
    App_Purpose = purpose;
    emotion_during_usage = emotion;
  }
  
}
