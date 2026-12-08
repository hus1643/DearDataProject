class DataLoader {
   Bike[] loadBikes(String filename, float roadTop, float roadBot) {
    String[] lines = loadStrings(filename);
    Bike[] bikes = new Bike[lines.length - 1];

    float scaledBikeSize = height * 0.036;
    float topPadding = scaledBikeSize * 1.7;
    float bottomPadding = scaledBikeSize * 0.6;
    float laneHeight = (roadBot - roadTop) / 3.0;

    for (int i = 1; i < lines.length; i++) {
      String[] tokens = split(lines[i], ',');
      int hour = int(trim(tokens[0]));
      String type = trim(tokens[1]);
      char sex = trim(tokens[2]).charAt(0);
      char helmet = trim(tokens[3]).charAt(0);

      // 0 = Morning Rush (8:00), 1 = Afternoon Rush (16:00), 2 = Off-Peak
      int laneIndex = (hour == 8) ? 0 : (hour == 16 ? 1 : 2);
      float laneTop = roadTop + laneIndex * laneHeight;
      float laneBot = laneTop + laneHeight;

      float laneY = random(laneTop + topPadding, laneBot - bottomPadding);
      PVector pos = new PVector(random(-width * 1.8, width), laneY);
      bikes[i - 1] = new Bike(pos, hour, type, sex, helmet, scaledBikeSize);
    }
    
    return bikes;
  }
}
