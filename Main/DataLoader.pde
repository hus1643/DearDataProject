class DataLoader {
  // parse and laod the data
  Bike[] loadBikes(String filename, float roadTop, float roadMid, float roadBot) {
    String[] lines = loadStrings(filename);
    Bike[] bikes = new Bike[lines.length - 1];

    float scaledBikeSize = height * 0.036;
    float topPadding = scaledBikeSize * 1.7;    
    float bottomPadding = scaledBikeSize * 0.6;

    for (int i = 1; i < lines.length; i++) {
      String[] tokens = split(lines[i], ',');
      int hour = int(trim(tokens[0]));
      String type = trim(tokens[1]);
      char sex = trim(tokens[2]).charAt(0);
      char helmet = trim(tokens[3]).charAt(0);

      boolean isRush = (hour == 8 || hour == 16);
      float laneY = isRush 
        ? random(roadTop + topPadding, roadMid - bottomPadding) 
        : random(roadMid + topPadding, roadBot - bottomPadding);

      PVector pos = new PVector(random(-width * 1.8, width), laneY);
      bikes[i - 1] = new Bike(pos, hour, type, sex, helmet, scaledBikeSize);
    }

    return bikes;
  }
}
