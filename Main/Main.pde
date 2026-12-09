Bike[] bikes; //<>//
float roadTop, roadMid, roadBot;
Dashboard view;
boolean isPaused = false;
Bike selectedBike = null;

void setup() {
  // P2D improves FPS
  size(1400, 800,P2D);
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
  view.drawHUD(bikes);
  view.drawFPS();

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
  if (key == '0') view.mode = 0;
  else if (key == '1') view.mode = 1;
  else if (key == '2') view.mode = 2;
  else if (key == '3') view.mode = 3;
  else if (key == ' ') isPaused = !isPaused;
}

void mousePressed() {
  if (view.handleHUDClick()) return;
  Bike clicked = null;
  for (Bike b : bikes) {
    if (b != null && view.isVisible(b) && b.isMouseOver()) {
      clicked = b;
      break;
    }
  }
  selectedBike = clicked;
}
