class Bike {
  PVector pos;
  float bikeSize;
  int hour;
  String type;
  char sex;
  char helmet;
  float speed;

  Bike(PVector pos, int hour, String type, char sex, char helmet, float bikeSize) {
    this.pos  = pos;
    this.hour = hour;
    this.type = type;
    this.sex = sex;
    this.helmet = helmet;
    this.bikeSize = bikeSize;
    this.speed = random(1.4, 2.5);
  }

  void showMensBike() {
    pushStyle();
    fill(255);
    stroke(0);

    float diameter = this.bikeSize;
    float x = this.pos.x;
    float y = this.pos.y;
    float barHeight = 1.5;

    // frame
    line(x, y, x+diameter*barHeight, y-diameter*barHeight); // middle
    line(x+diameter*2, y, x+diameter*barHeight, y-diameter*barHeight); // right
    // handbar
    rect(x+diameter*barHeight, y-diameter*barHeight, diameter/2, diameter/10);

    // wheel
    drawWheels();
    stroke(0);
    //seat
    line(x+diameter-(diameter/4), y, x, y-diameter);
    ellipse(x, y-diameter, diameter/2, diameter/4);
    //pedals
    circle(x+diameter-(diameter/4), y, diameter/2);
    circle(x+diameter-(diameter/4), y, diameter/4);

    popStyle();
  }

  // add spokes to the wheels
  void drawSpoke(PVector centre, float r) {
    PVector core = new PVector((
      centre.x - r) + r * cos(0.0f),
      (centre.y) + r * sin(0.0f));

    float angle = PI/2;
    // draw lines from the core of circle to the edge of the wheel

    for (float theta = angle; theta <= 2*PI+angle; theta+=angle) {
      PVector spoke = new PVector(
        centre.x + r*cos(theta),
        centre.y - r*sin(theta)
        );
      line(core.x, core.y, spoke.x, spoke.y);
    }
  }
  // move
  void move() {
    this.pos.x += this.speed;
    if (this.pos.x > width + this.bikeSize * 2) {
      this.pos.x = -this.bikeSize * 2;
    }
  }

  boolean isMouseOver() {
    return mouseX >= pos.x - bikeSize/2 &&
      mouseX <= pos.x + bikeSize * 2.5 &&
      mouseY >= pos.y - bikeSize * 1.8 &&
      mouseY <= pos.y + bikeSize/2;
  }

  void showLadiesBike() {

    float diameter = this.bikeSize;
    float x = this.pos.x;
    float y = this.pos.y;
    float barHeight = 1.5;

    // frame
    stroke(0);
    line(x+diameter*2, y, x+diameter*barHeight, y-diameter*barHeight); // right

    float seatX = x;
    float seatY = y - diameter;
    // handlebars
    float handleX = x + diameter * barHeight;
    float handleY = y - diameter * barHeight;
    drawWheels();
    pushStyle();
    noFill();
    stroke(255, 182, 193);
    strokeWeight(2);
    bezier(
      seatX, seatY,
      seatX + diameter * 1.28, seatY + diameter * 0.55, // control point 1
      handleX - diameter, handleY + diameter * 0.55, // control point 2
      handleX, handleY
      );
    popStyle();

    pushStyle();
    fill(255);
    stroke(0);

    // handbar
    rect(x+diameter*barHeight, y-diameter*barHeight, diameter/2, diameter/10);

    //seat
    line(x+diameter-(diameter/4), y, x, y-diameter);
    ellipse(x, y-diameter, diameter/2, diameter/4);
    //pedals
    circle(x+diameter-(diameter/4), y, diameter/2);
    circle(x+diameter-(diameter/4), y, diameter/4);
    // curved step-through tube
    popStyle();
  }
  void drawWheels() {
    pushStyle();
    setWheelColor();
    stroke(0);

    float diameter = this.bikeSize;
    float x = this.pos.x;
    float y = this.pos.y;

    // rear wheel
    PVector rearWheel = new PVector(x, y);
    circle(rearWheel.x, rearWheel.y, diameter);
    circle(rearWheel.x, rearWheel.y, diameter/5);
    drawSpoke(rearWheel, diameter/2);

    // front wheel
    PVector frontWheel = new PVector(x+diameter*2, y);
    circle(frontWheel.x, frontWheel.y, diameter);
    circle(frontWheel.x, frontWheel.y, diameter/5);
    drawSpoke(frontWheel, diameter/2);

    popStyle();
  }

  void display() {
    if (sex == 'M' || sex == 'm') {
      showMensBike();
    } else {
      showLadiesBike();
    }
    drawHelmet();
  }

  void drawHelmet() {
    if (helmet == 'Y' || helmet == 'y') {
      pushStyle();
      fill(0, 200, 0); // green
      stroke(0);
      float seatX = this.pos.x;
      float seatY = this.pos.y - this.bikeSize;
      float helmetY = seatY - (this.bikeSize * 0.4);
      float helmetSize = this.bikeSize * 0.5;
      arc(seatX, helmetY, helmetSize, helmetSize, PI, TWO_PI, CHORD);
      popStyle();
    }
  }
  void setWheelColor() {
    if (type != null && type.equalsIgnoreCase("Electric")) {
      fill(255, 255, 0); // yellow
    } else {
      fill(255); // default
    }
  }
}
