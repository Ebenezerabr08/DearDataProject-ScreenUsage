// Creating my variables to store the centre position of the canvas
float centreX;
float centreY;
Table data; // The data variable will hold the columns and rows of my dataset
float x; //float x and y will store the coordinates of each participants circle
float y;
PImage amazonLogo; //creating variables to store the app logo images that will be seen in the diagram
PImage disneyLogo;
PImage ebayLogo;
PImage gmailLogo;
PImage googleMapsLogo;
PImage instagramLogo;
PImage messagesLogo;
PImage netflixLogo;
PImage safariLogo;
PImage snapchatLogo;
PImage spotifyLogo;
PImage tiktokLogo;
PImage vintedLogo;
PImage whatsappLogo;
PImage youtubeLogo;
//ive created an array to store all the objects in class 
ArrayList<Response> responses = new ArrayList<Response>();




 // ------------------------------------------------------------------------------------------------------------------------------------------




void setup () {
  size(1100, 1100); // This creates a square-shaped canvas with equal width and height.
  centreX = width/2;
  centreY = height/2;
  amazonLogo = loadImage("logos/amazon.png"); //loading all the images into my setup
  disneyLogo = loadImage("logos/disneyplus.png");
  ebayLogo = loadImage("logos/ebay.png");
  gmailLogo = loadImage("logos/gmail.png");
  googleMapsLogo = loadImage("logos/googlemaps.png");
  instagramLogo = loadImage("logos/instagram.png");
  messagesLogo = loadImage("logos/messages.png");
  netflixLogo = loadImage("logos/netflix.png");
  safariLogo = loadImage("logos/safari.png");
  snapchatLogo = loadImage("logos/snapchat.png");
  spotifyLogo = loadImage("logos/spotify.png");
  tiktokLogo = loadImage("logos/tiktok.png");
  vintedLogo = loadImage("logos/vinted.png");
  whatsappLogo = loadImage("logos/whatsapp.png");
  youtubeLogo = loadImage("logos/youtube.png");
  loadData(); // Calling the method to read the data
}

void draw () {
  background(255); // This sets my background to white

  noFill(); // Adding transparency to the circle
  stroke(0, 200, 255);
 //my loop to draw all eight rings 
  for (int  i =0; i<8; i++) {//starting at 0 circles up till 8 circles are draw
    float radius = getRingRadius(i); //this calls the getRingRadius() method to determine the distances and radius' between the circles
    int totalInRing = countResponsesInRing(i); //this will count how many paticipants belong to this ring 
    ellipse(centreX, centreY, radius * 2, radius * 2); //this draws one of the eight  rings on my canvas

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
  drawEmotionKey();// calls the method to display the emotion key 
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

  if (ringIndex == 0) {
    return 100;
  } else if (ringIndex == 1) {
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

  return -1; //if the ring index is not valid -1 is returned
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
  noStroke();
  circle(x, y, 22);
  PImage appLogo = getAppLogo(response.most_used_app);//getting the app logo for the app selected by the aprticipant in the survey
    if (appLogo != null){ //this will check wether a logo exists before displaying it 
      imageMode(CENTER); //if the image exists the logo willl be centered 
      image(appLogo, x, y, 16, 16); //it displays it at the participants coordinates at a 16 by 16 pixels size
    }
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

// This method identifies which app logo belongs to each response
PImage getAppLogo(String app) { // this method identifies which app logo belongs to each response in the data

  if (app.equals("Amazon")) { //all of these if statements and elif statements cbeck which app the participant sellected and returning its corresponding logo
    return amazonLogo;
  } else if (app.equals("Disney+")) {
    return disneyLogo;
  } else if (app.equals("eBay")) {
    return ebayLogo;
  } else if (app.equals("Gmail")) {
    return gmailLogo;
  } else if (app.equals("Google Maps")) {
    return googleMapsLogo;
  } else if (app.equals("Instagram")) {
    return instagramLogo;
  } else if (app.equals("iMessage")) {
    return messagesLogo;
  } else if (app.equals("Netflix")) {
    return netflixLogo;
  } else if (app.equals("Safari")) {
    return safariLogo;
  } else if (app.equals("Snapchat")) {
    return snapchatLogo;
  } else if (app.equals("Spotify")) {
    return spotifyLogo;
  } else if (app.equals("TikTok")) {
    return tiktokLogo;
  } else if (app.equals("Vinted")) {
    return vintedLogo;
  } else if (app.equals("WhatsApp")) {
    return whatsappLogo;
  } else if (app.equals("YouTube")) {
    return youtubeLogo;
  }

  return null; //returns nothing if the app does not match any of the available logos
}

void drawEmotionKey(){   //creating a key method to draw a key near the top right of the canvas
  float keyX = 975;
  float keyY = 50;
  fill(0);// sets the text colour to black over my white background
  textSize(18); //sets the font of the heading to 18
  text("Emotion Key", keyX, keyY); //this displays the heading of my emotion key

  fill(255,200,0); //sets the colour to yellow for the circle to represent Happy
  circle(keyX,keyY + 25, 12); //this draws the yellow circle 25 pixels below the heading
  fill(0); // this sets the text colour to black so the label is visible
  textSize(14);
  text("Happy", keyX + 20, keyY + 30);

  fill(0, 150, 255);
  circle(keyX, keyY + 50, 12);
  fill(0);
  text("Relaxed", keyX + 20, keyY + 55);

  fill(150, 150, 150);
  circle(keyX, keyY + 75, 12);
  fill(0);
  text("Bored", keyX + 20, keyY + 80);

  fill(150, 0, 255);
  circle(keyX, keyY + 100, 12);
  fill(0);
  text("Anxious", keyX + 20, keyY + 105);

  fill(255, 50, 50);
  circle(keyX, keyY + 125, 12);
  fill(0);
  text("Stressed", keyX + 20, keyY + 130);

  fill(255, 140, 0);
  circle(keyX, keyY + 150, 12);
  fill(0);
  text("Excited", keyX + 20, keyY + 155);

  fill(0, 180, 100);
  circle(keyX, keyY + 175, 12);
  fill(0);
  text("Neutral", keyX + 20, keyY + 180);

  fill(255, 105, 180);
  circle(keyX, keyY + 200, 12);
  fill(0);
  text("Curious", keyX + 20, keyY + 205);

  fill(139, 70, 20);
  circle(keyX, keyY + 225, 12);
  fill(0);
  text("Focused", keyX + 20, keyY + 230);
}

// Here I'm creating a class to represent any survey response
class Response {
  int response_Id; //declaring all the attributes of my class and their data type
  String Screen_Time;
  String most_used_app;
  String App_Purpose;
  String emotion_during_usage;

  // Creating a constructor to process each survey response, this will transfer a value from the constructor into the objects attributes
  Response(int id, String time, String app, String purpose, String emotion) {
    response_Id = id;
    Screen_Time = time; 
    most_used_app = app;
    App_Purpose = purpose;
    emotion_during_usage = emotion;
  }
}
