class Dashboard {
  int mode = 0; // 0 = All, 1 = Rush Hour, 2 = Non-Rush

  boolean isVisible(Bike b) {
    boolean isRush = (b.hour == 8 || b.hour == 16);
    if (mode == 1) return isRush;
    if (mode == 2) return !isRush;
    return true;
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
}
