Bike[] bikes; //<>//
float roadTop, roadMid, roadBot;
Dashboard view;
boolean isPaused = false;
Bike selectedBike = null;

void setup() {
  size(1400, 1000);
  
  rectMode(CENTER);

  view = new Dashboard();
  roadTop = height * 0.1;
  roadBot = height * 0.9;

  DataLoader loader = new DataLoader();
  bikes = loader.loadBikes("data.csv", roadTop, roadBot);
}

void draw() {
  background(240);
  view.drawRoad();
  view.drawFPS();
  randomSeed(42);

  Bike hoveredBike = null;

  for (Bike b : bikes) {
    if (b != null) {
      if (!isPaused) {
        b.move(); 
      }
      if (view.isVisible(b)) {
        b.display(); 
        if (b.isMouseOver()) {
          hoveredBike = b;
        }
      }
    }
  }

  if (selectedBike != null && view.isVisible(selectedBike)) {
    view.drawTooltip(selectedBike, true);
  }

  if (hoveredBike != null && hoveredBike != selectedBike) {
    view.drawTooltip(hoveredBike, false);
  }
}

void keyPressed() {
  if (key == '0') {
    view.mode = 0;
  } else if (key == '1') {
    view.mode = 1;
  } else if (key == '2') {
    view.mode = 2;
  } else if (key == '3') {
    view.mode = 3;
  } else if (key == ' ') {
    isPaused = !isPaused;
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
