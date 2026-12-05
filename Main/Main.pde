PVector pos; //<>//
PVector initBike;
Bike []bikes;
String[] lines, tokens;
// raod markings
float roadTop, roadMid, roadBot;
Dashboard view;
boolean isPaused = false;
Bike selectedBike = null;
void setup() {
  size(1400, 1200);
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
    bikes[i - 1] = new Bike(pos, hour, type, sex, helmet, scaledBikeSize);
  }
}
void draw() {
  background(230);
  view.drawRoad();
  view.drawFPS();

  Bike hoveredBike = null;

  for (Bike b : bikes) {
    if (b != null && view.isVisible(b)) {
      b.display();
      if (!isPaused) {
        b.move();
      }
      if (b.isMouseOver()) {
        hoveredBike = b;
      }
    }
  }

  // Draw the locked tooltip that follows the clicked bike
  if (selectedBike != null && view.isVisible(selectedBike)) {
    view.drawTooltip(selectedBike, true);
  }

  // show hover preview if hovering over a different bike
  if (hoveredBike != null && hoveredBike != selectedBike) {
    view.drawTooltip(hoveredBike, false);
  }
}
void keyPressed() {
  if (key == '0') {
    view.mode = 0; // Show All
  } else if (key == '1') {
    view.mode = 1; // Rush Hour only (top lane)
  } else if (key == '2') {
    view.mode = 2; // Non-Rush only (bottom lane)
  } else if (key == ' ') {
    isPaused = !isPaused; // Toggle true/false
  }
}
void mousePressed() {
  Bike clicked = null;
  
  for (Bike b : bikes) {
    if (b != null && view.isVisible(b) && b.isMouseOver()) {
      clicked = b;
      break;
    }
  }
  
  selectedBike = clicked;
}
