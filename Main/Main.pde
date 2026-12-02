PVector pos; //<>// //<>//
PVector initBike;
Bike []bikes;
String[] lines, tokens;
// raod markings
float roadTop = 85, roadMid = 345, roadBot = 540;
Dashboard view;
void setup() {
  size(800, 600);
  frameRate(60);
  rectMode(CENTER);
  view = new Dashboard();
  // data parsing
  lines = loadStrings("data.csv");
  bikes = new Bike[lines.length-1];
  roadTop = height * 0.1;   // 140 (Top of rush lane)
  roadMid = height * 0.5;   // 700 (Exact middle of screen)
  roadBot = height * 0.9;   // 1260 (Bottom of non-rush lane)

  for (int i = 1; i < lines.length; i++) {
    tokens =split(lines[i], ',');
    int hour = int(trim(tokens[0]));
    String type = trim(tokens[1]);
    char sex = tokens[2].charAt(0);
    char helmet = tokens[3].charAt(0);
    boolean isRush = (hour == 8 || hour == 16);
    float laneY = 0;

    float scaledBikeSize = height * 0.036;
    float topPadding = scaledBikeSize * 1.7;    // Clears handlebars & helmet
    float bottomPadding = scaledBikeSize * 0.6; // Clears wheel radius

    if (isRush) {
      laneY = random(roadTop + topPadding, roadMid - bottomPadding);
    } else {
      laneY = random(roadMid + topPadding, roadBot - bottomPadding);
    }

    pos = new PVector(random(-width * 1.8, width), laneY);
    bikes[i - 1] = new Bike(pos, hour, type, sex, helmet,scaledBikeSize);
  }
}

void draw() {
  background(230);
  //randomSeed(42);
  drawRoad();
  for (Bike b : bikes) {
    if (b != null && view.isVisible(b)) {
      b.display();
      b.move();
    }
  }
}

void drawRoad() {
  pushStyle();
  rectMode(CORNER);
  noStroke();
  fill(170); // Asphalt
  rect(0, roadTop, width, roadBot - roadTop);

  // Top & bottom borders
  stroke(255);
  strokeWeight(2);
  line(0, roadTop, width, roadTop);
  line(0, roadBot, width, roadBot);

  // Dashed yellow center line
  stroke(255, 204, 0);
  float dash = width * 0.03;
  for (float x = 0; x < width; x += dash * 2) {
    line(x, roadMid, x + dash, roadMid);
  }
  popStyle();
}
