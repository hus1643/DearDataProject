class Dashboard {
  int mode = 0; // 0 = All, 1 = 08:00 Rush, 2 = 16:00 Rush, 3 = Off-Peak

boolean isVisible(Bike b) {
  if (b.pos.x + b.bikeSize * 3 < 0 || b.pos.x - b.bikeSize > width) {
    return false;
  }

  if (mode == 1) return b.hour == 8;                       // Morning Rush
  if (mode == 2) return b.hour == 16;                      // Afternoon Rush
  if (mode == 3) return (b.hour != 8 && b.hour != 16);     // Off-Peak
  return true;                                             // mode == 0 (All)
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

    float laneHeight = (roadBot - roadTop) / 3.0;
    float dash = width * 0.03;

    // Two dashed yellow dividers for 3 lanes
    stroke(255, 204, 0);
    for (int i = 1; i <= 2; i++) {
      float y = roadTop + laneHeight * i;
      for (float x = 0; x < width; x += dash * 2) {
        line(x, y, x + dash, y);
      }
    }

    // Lane labels on the left
    String[] labels = {
      "Lane 1: Morning Rush (08:00)",
      "Lane 2: Afternoon Rush (16:00)",
      "Lane 3: Off-Peak (07:00 - 17:00)"
    };
    fill(255, 220);
    textSize(14);
    textAlign(LEFT, TOP);
    for (int i = 0; i < 3; i++) {
      text(labels[i], 16, roadTop + laneHeight * i + 10);
    }

    popStyle();
  }


  void drawTooltip(Bike b, boolean isLocked) {
    pushStyle();
    // Highlight box around the bike
    noFill();
    stroke(isLocked ? color(255, 255, 0) : color(255));
    strokeWeight(2);
    rectMode(CORNER);
    rect(b.pos.x - b.bikeSize/2, b.pos.y - b.bikeSize*1.8, b.bikeSize*3, b.bikeSize*2.3, 5);

    // follow the bike if locked, otherwise follow the mouse
    float boxX, boxY;
    if (isLocked) {
      boxX = constrain(b.pos.x, 10, width - 160);
      boxY = constrain(b.pos.y - b.bikeSize*1.8 - 88, 10, height - 90);
    } else {
      boxX = constrain(mouseX + 15, 10, width - 160);
      boxY = constrain(mouseY - 75, 10, height - 90);
    }

    // Dark info card
    fill(20, 20, 20, 220);
    noStroke();
    rect(boxX, boxY, 150, 80, 6);

    // CSV details text
    fill(255);
    textSize(12);
    text("Type: " + b.type, boxX + 10, boxY + 20);
    text("Hour: " + b.hour + ":00", boxX + 10, boxY + 38);
    text("Rider: " + (b.sex == 'M' ? "Male" : "Female"), boxX + 10, boxY + 56);
    text("Helmet: " + (b.helmet == 'Y' ? "Yes" : "No"), boxX + 10, boxY + 74);
    popStyle();
  }

  void drawFPS() {
    pushStyle();
    fill(30);
    textSize(16);
    textAlign(RIGHT, TOP);
    text("FPS: " + nf(frameRate, 0, 1), width - 20, 15);
    popStyle();
  }
}
