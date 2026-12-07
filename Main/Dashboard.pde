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

    // CSV details
    fill(255);
    textSize(12);
    text("Type: " + b.type, boxX + 10, boxY + 20);
    text("Hour: " + b.hour + ":00", boxX + 10, boxY + 38);
    text("Rider: " + (b.sex == 'M' ? "Male" : "Female"), boxX + 10, boxY + 56);
    text("Helmet: " + (b.helmet == 'Y' ? "Yes" : "No"), boxX + 10, boxY + 74);
    popStyle();
  }

void drawHUD(Bike[] bikes) {
    pushStyle();
    rectMode(CORNER);

    // Gather live counts per lane and overall
    int[] laneTotals = new int[3];
    int[] laneHelmets = new int[3];
    int[] laneElectric = new int[3];
    int activeTotal = 0, activeHelmets = 0, activeElectric = 0, activeMale = 0;

    for (Bike b : bikes) {
      if (b == null) continue;
      int idx = (b.hour == 8) ? 0 : (b.hour == 16 ? 1 : 2);
      laneTotals[idx]++;
      if (b.helmet == 'Y' || b.helmet == 'y') laneHelmets[idx]++;
      if (b.type != null && b.type.equalsIgnoreCase("Electric")) laneElectric[idx]++;

      if (matchesMode(b)) {
        activeTotal++;
        if (b.helmet == 'Y' || b.helmet == 'y') activeHelmets++;
        if (b.type != null && b.type.equalsIgnoreCase("Electric")) activeElectric++;
        if (b.sex == 'M' || b.sex == 'm') activeMale++;
      }
    }

    // TOP INSTRUMENT STRIP (0 to roadTop - 8)
    float topH = roadTop - 8;
    fill(28, 32, 38);
    noStroke();
    rect(0, 0, width, topH);

    // Title + Live Status Pulse Dot
    fill(isPaused ? color(255, 190, 50) : color(0, 220, 110));
    circle(26, topH * 0.34, 10);

    fill(255);
    textAlign(LEFT, CENTER);
    textSize(19);
    text("CYCLE FLOW MONITOR", 40, topH * 0.33);

    // Interactive Filter Pills (Clickable + Keyboard synced)
    String[] pillLabels = { "0: ALL", "1: 08:00 RUSH", "2: 16:00 RUSH", "3: OFF-PEAK" };
    float px = 24;
    float py = topH * 0.56;
    float ph = 24;
    textSize(11);
    for (int i = 0; i < 4; i++) {
      float pw = textWidth(pillLabels[i]) + 22;
      boolean isSelected = (mode == i);
      fill(isSelected ? color(255, 204, 0) : color(48, 54, 64));
      stroke(isSelected ? color(255, 204, 0) : color(80, 88, 100));
      rect(px, py, pw, ph, 12);

      fill(isSelected ? color(20) : color(220));
      textAlign(CENTER, CENTER);
      text(pillLabels[i], px + pw * 0.5, py + ph * 0.5 - 1);
      px += pw + 8;
    }

    // Speedometer-style Helmet Gauge Arc (Center-Right)
    float gaugeX = width * 0.56;
    float gaugeY = topH * 0.62;
    float helmetRatio = activeTotal > 0 ? (float) activeHelmets / activeTotal : 0;
    noFill();
    stroke(60, 68, 80);
    strokeWeight(6);
    arc(gaugeX, gaugeY, 54, 54, PI, TWO_PI);
    stroke(0, 210, 100);
    arc(gaugeX, gaugeY, 54, 54, PI, PI + PI * helmetRatio);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(13);
    text(round(helmetRatio * 100) + "%", gaugeX, gaugeY - 4);
    fill(160, 175, 195);
    textSize(10);
    text("HELMETS", gaugeX, gaugeY + 12);

    // Visual Gender Split Bar (Right of Gauge)
    float barX = width * 0.63;
    float barY = topH * 0.44;
    float barW = 150;
    float maleRatio = activeTotal > 0 ? (float) activeMale / activeTotal : 0.5;
    fill(160, 175, 195);
    textAlign(LEFT, BOTTOM);
    textSize(10);
    text("MALE " + activeMale, barX, barY - 4);
    textAlign(RIGHT, BOTTOM);
    text("FEMALE " + (activeTotal - activeMale), barX + barW, barY - 4);

    noStroke();
    fill(255, 182, 193); // Female pink
    rect(barX, barY, barW, 10, 5);
    fill(100, 190, 255); // Male blue
    rect(barX, barY, barW * maleRatio, 10, 5, 0, 0, 5);

    // Active Count & Electric Badge
    fill(255);
    textAlign(LEFT, CENTER);
    textSize(13);
    text("RIDERS: " + activeTotal + "/" + bikes.length, barX + barW + 24, topH * 0.36);
    fill(255, 235, 60);
    text("⚡ ELECTRIC: " + activeElectric, barX + barW + 24, topH * 0.68);

    // --- 2. IN-LANE ROADSIDE TELEMETRY CARDS (Right edge of each lane) ---
    float laneH = (roadBot - roadTop) / 3.0;
    for (int i = 0; i < 3; i++) {
      boolean laneActive = (mode == 0 || mode == i + 1);
      float cardW = 138;
      float cardH = 54;
      float cx = width - cardW - 14;
      float cy = roadTop + i * laneH + 10;

      fill(20, 24, 30, laneActive ? 195 : 85);
      stroke(laneActive ? color(255, 204, 0, 160) : color(255, 40));
      strokeWeight(1);
      rect(cx, cy, cardW, cardH, 6);

      fill(laneActive ? color(255) : color(150));
      textAlign(LEFT, TOP);
      textSize(18);
      text(laneTotals[i] + " bikes", cx + 10, cy + 7);

      fill(laneActive ? color(120, 235, 150) : color(130));
      textSize(11);
      int lPct = laneTotals[i] > 0 ? round((laneHelmets[i] * 100.0) / laneTotals[i]) : 0;
      text(lPct + "% helmet  •  " + laneElectric[i] + "⚡", cx + 10, cy + 31);
    }

    // --- 3. BOTTOM ANNOTATED BIKE BLUEPRINT KEY (roadBot + 8 to height) ---
    float botY = roadBot + 8;
    float botH = height - botY;
    fill(28, 32, 38);
    noStroke();
    rect(0, botY, width, botH);

    // Draw an annotated sample mini-bike on the bottom-left as a visual key
    float bx = 55;
    float by = botY + botH * 0.66;
    float bd = 20;

    // Sample wheels (1 yellow electric, 1 white regular)
    stroke(0);
    strokeWeight(1.2);
    fill(255);
    circle(bx, by, bd);
    fill(255, 255, 0);
    circle(bx + bd * 2, by, bd);

    // Sample pink curved frame + straight white frame hint
    noFill();
    stroke(255, 182, 193);
    strokeWeight(2);
    bezier(bx, by - bd, bx + bd * 1.28, by - bd * 0.45, bx + bd * 0.5, by - bd * 0.95, bx + bd * 1.5, by - bd * 1.5);
    stroke(255);
    strokeWeight(1.5);
    line(bx + bd * 2, by, bx + bd * 1.5, by - bd * 1.5);

    // Sample green helmet arc
    fill(0, 200, 0);
    stroke(0);
    arc(bx, by - bd * 1.4, bd * 0.5, bd * 0.5, PI, TWO_PI, CHORD);

    // Callout Labels next to the blueprint bike
    fill(220);
    textAlign(LEFT, CENTER);
    textSize(12);
    text("← Green Arc = Helmet   |   Pink Curve = Female / Straight = Male   |   Yellow Wheel = Electric (White = Regular)", bx + bd * 2.8, botY + botH * 0.36);

    fill(145, 160, 180);
    textSize(11);
    text("Click any pill above or press [0–3] to filter lanes   •   [Space] Pause   •   [Click Bike] Pin details", bx + bd * 2.8, botY + botH * 0.72);

    popStyle();
  }
  boolean handleHUDClick() {
    float topH = roadTop - 8;
    float py = topH * 0.56;
    float ph = 24;
    if (mouseY < py || mouseY > py + ph) return false;

    String[] pillLabels = { "0: ALL", "1: 08:00 RUSH", "2: 16:00 RUSH", "3: OFF-PEAK" };
    float px = 24;
    textSize(11);
    for (int i = 0; i < 4; i++) {
      float pw = textWidth(pillLabels[i]) + 22;
      if (mouseX >= px && mouseX <= px + pw) {
        mode = i;
        return true;
      }
      px += pw + 8;
    }
    return false;
  }
  boolean matchesMode(Bike b) {
    if (mode == 1) return b.hour == 8;
    if (mode == 2) return b.hour == 16;
    if (mode == 3) return (b.hour != 8 && b.hour != 16);
    return true;
  }
   void drawFPS() {
    pushStyle();
    fill(255);
    textSize(23);
    textAlign(RIGHT, TOP);
    text("FPS: " + nf(frameRate, 0, 1), width - 20, 15);
    popStyle();
  }

}
