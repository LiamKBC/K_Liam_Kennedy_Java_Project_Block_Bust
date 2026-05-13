//
//  Block Bust
//  This is a simple Java project created to imitate the core mechanics of Geometry Dash.
//  Created by Liam Kennedy on April 26, 2023
//  Last updated on June 13, 2023
//  Known limitations: Program runs slowly when displayed on low refresh-rate monitor.
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Declaring Array List for cube explosion particles class
ArrayList < TinyCube > tinyCubes;

// Declaring Obstacle class
Obstacle obstacle;

// Declaring Cube class
PlayerCube cube;

// Declaring Grid class
CheckerGrid grid;

// Font Variable used to assign it to Helvetica
PFont font1;

// Declaring cube state variables
boolean jumping = false;
boolean dead = false;
boolean restart = false;

// Declaring Clock, Jump Rotation Calculation, Screen Shake, and Fade in/out variables
float angle = 0;
float angle2;
float divis;
float shake = 1;
float opacity = -150;
float opacity2 = 0;
float add = 0;
int s;
int m;
float sec = 1;
float speed = 7.5;

void setup() {
  size(1440, 810);

  // Initializing Cube, Grid, and Obstacle via constructor
  cube = new PlayerCube(200, 500, 45);
  grid = new CheckerGrid(0);
  obstacle = new Obstacle(40, 40);

  // Initializing Cube Particle Array  
  tinyCubes = new ArrayList < TinyCube > ();

  noStroke();
  smooth();

  // Initializing font variable to be size 10 Helvetica Bold
  font1 = createFont("Helvetica-Bold", 10);

}

void draw() {

  // Initializing minutes to be seconds divided by 60
  m = s / 60;

  // Sec is used to count how many intervals of 60 seconds have passed so that the clock can display the correct amount of seconds and minutes
  if (s == 60 * sec) {
    sec += 1;
  }

  // 60 frames = 1 second. If 60 frames have passed, count one second
  if (frameCount == 60 && dead == false) {
    s += 1;
    frameCount = 0;
  }

  // If the player is dead and the death screen isn't fully opaque, add opacity to fade in animation, and shake screen
  if (opacity < 255 && dead == true) {
    opacity += 2;
    scale(shake);
  }

  // If the player has restarted the game and they are no longer dead, reset the appropriate variables and increases the death screen opacity to create an animation
  if (dead == false && restart == true) {
    cursor(ARROW);
    frameCount = 0;
    grid.gridX = 0;
    obstacle.obstacleX = 1440;
    tinyCubes.clear();

    // If the opacity has finished going bak to the alive default, that means the death screen is down, if not, decrease the opacity
    if (opacity > -150 && opacity2 > 0) {
      opacity -= 10.5;
      opacity2 -= 5;
      speed = 7.5;
    }

    // Resetting time and reset variable back to default
    else {
      s = 0;

      restart = false;
    }
  }

  noStroke();
  fill(21, 20, 29);
  // Background rectangle
  rect(0, 0, 1440, 810);

  // Clock Text
  textAlign(CENTER);
  textFont(font1);
  textSize(20);
  fill(255, 19, 98);
  text(nf(m, 0, 0) + ":" + nf(s - (60 * sec) + 60, 2, 0), width / 2, 50);

  // Running the Display and Animate functions
  cube.move();
  grid.animate();
  obstacle.move();
  obstacle.display();

  noStroke();
  fill(0, 6, 96);
  rect(-150, 616, 1600, 405);
  stroke(0, 220, 255, 150);
  strokeWeight(5);

  // Draw a foreground outline of the grid that leads to the left of the cube to further the illusion that the cube is moving along the ground
  if (obstacle.left() > 0) {
    line(0, 613, obstacle.left(), 613);
    stroke(0, 220, 255, 50);
    strokeWeight(2);
    line(0, 610, obstacle.left(), 610);
  }

  // Draw a foreground outline of the grid that leads to the right of the cube
  stroke(0, 220, 255, 150);
  strokeWeight(5);
  line(obstacle.right(), 613, 1440, 613);
  stroke(0, 220, 255, 50);
  strokeWeight(2);
  line(obstacle.right(), 610, 1440, 610);

  // Running the Display and Animate functions
  grid.display();
  cube.display();

  // If the cube has ran into the obstacle, it has died
  if (cube.right() >= obstacle.left() && cube.bottom() > obstacle.top() + 5 && cube.right() < obstacle.right() && cube.bottom() < obstacle.bottom() + 10) {

    cube.death();

  }

  // Cube Gravity
  if (cube.bottom() < 610) {

    // If the cube is on the top y axis of the obstacle, make the cube stop falling, and change the jumping divisor to be slightly longer
    if (cube.bottom() >= obstacle.top() && cube.right() >= obstacle.left() && cube.left() <= obstacle.right()) {
      cube.speedY = 0;
      cube.y = obstacle.top() - 50;
      jumping = false;
      angle = 0;
      angle2 = 0;
      // divis = 45;

    }

    // If the cube is above the ground BUT not on the obstacle, bring the cube down
    else {

      cube.speedY += 0.8;
    }
    // Used to coung the amount of frames it takes to jump
    angle2 += 1;

  }

  // If the cube is on the ground, stop making it move down
  if (cube.bottom() >= 610) {
    cube.speedY = 0;
    cube.y = 610 - 50;
    jumping = false;

    // Jumping divisor = 40 because it takes 40 frames to jump and land back down when on the ground
    divis = 40;
  }

  //-12, -11.5, -11, -10.5, -10, -9.5, -9, -8.5, -8, -7.5, -7, -6.5, -6, -5.5, -5, -4.5, -4, -3.5, -3, -2.5, -2, -1.5, -1, -0.5,

  // DEBUG LINES
  //  line (cube.left(), 810, cube.left(), 0);
  //line (cube.right(), 810, cube.right(), 0);
  // line (1440, cube.top(), 0, cube.top());
  //  line (1440, cube.bottom(), 0, cube.bottom());
  // line (1440, 610, 0, 610);

  // line (obstacle.left(), 810, obstacle.left(), 0);
  //line (obstacle.right(), 810, obstacle.right(), 0);
  // line (1440, obstacle.top(), 0, obstacle.top());
  // line (1440, obstacle.bottom(), 0, obstacle.bottom());

  noStroke();
  fill(21, 20, 29, opacity);
  rect(0, 0, 1440, 810);

  // If the dead screen opacity is opaque, draw life time and restart button
  if (opacity >= 255) {

    // If the button opacity is not opaque, add opacity
    if (opacity2 < 255) {
      opacity2 += 5;
    }
    // Screen scale = 1 meaning, there is no longer screen shake
    shake = 1;

    // Drawing the button box
    rectMode(CENTER);
    stroke(255, 19, 98, opacity2 - 220);
    strokeWeight(2);
    fill(255, 19, 98, opacity2 - 220);
    rect(width / 2, height / 2 - (75 / 4), 400 + add, 75 + add, 2);
    rectMode(CORNER);
    // Drawing Game Over and Time Alive text 
    textAlign(CENTER);
    textFont(font1);
    textSize(50 + add);
    noStroke();
    fill(255, 19, 98, opacity2);
    text("GAME OVER", width / 2, height / 2);
    textSize(20);
    // Time Alive text with frozen clock next to ut
    text("Time Alive - " + nf(m, 0, 0) + ":" + nf(s - (60 * sec) + 60, 2, 0), width / 2, height / 2 + 100);
    stroke(255);
    strokeWeight(2);

    // If The button is fully formed, nest into further if statements so that the user can click it
    if (opacity2 >= 255) {

      // if the user's mouse is over the button, increase the button's opacity, and make the cursor turn into the clicking icon      
      if (mouseX >= width / 2 - 200 - add && mouseX <= width / 2 + 200 + add && mouseY >= height / 2 - 56.25 - add && mouseY <= height / 2 + (75 / 4) + add) {
        cursor(HAND);
        // If the opacity isn't full when hovering, increase the opacity
        if (opacity2 < 275) {

          // If the button hasn't fully increased in size, increase the size variable
          if (add < 5) {
            add += 2.5;
          }
          opacity2 += 5;
        }
        // If the mouse button was pressed down, decrease button size and increase opacity to create animation
        if (mousePressed == true) {
          if (opacity2 < 350) {
            if (add > -5) {
              add -= 2.5;
            }

            opacity2 += 15;
          }
        }
        // If the opacity of the button is above it's non-clicked maximum, and the mouse is no clicking hovering on it, decrease the size and decrease the opacity
        else if (opacity2 > 275) {
          if (add < 5) {
            add += 2.5;
          } 
          else if (add == 5) {
            dead = false;
            restart = true;
          }

          opacity2 -= 15;

        }

      }

      // Return the arrow cursor, and reduce the size + opacity if the user is no longer hovering over the button     
      else {
        cursor(ARROW);
        if (add > 0) {
          add -= 1;
        }
        opacity2 -= 5;

      }
    }
  }

}

void keyPressed() {

  // If the user pressed the space bar, check the following if statements
  if (keyCode == ' ') {

    // If the user is alive and the cube is the cube is on the ground
    if (cube.bottom() >= 605 && dead == false) {

      // Make the cube approach the cieling
      cube.speedY = -16;

      // Jumping is true
      jumping = true;

    }

    // If the cube is above the ground but it is on the obstacle top, make the cube jump
    else if (cube.bottom() >= obstacle.top() && cube.right() >= obstacle.left() && cube.left() <= obstacle.right() && dead == false) {
      cube.speedY = -16;
      jumping = true;
    }
  }
}

// Creating 500 cube particles which have random velocities and start off the position of the cube
void cubeCreate() {

  for (int i = 0; i < 500; i++) {
    float x = cube.x + random(cube.diameter);
    float y = cube.y + random(cube.diameter);
    float speedX = random(-25, 25);
    float speedY = random(-15, 15);
    // Initialize cube as a preset rectangle with the assigned x + y positions and velocities
    TinyCube tinyCube = new TinyCube(x, y, speedX, speedY);
    // Add the newly initialized cube to the array list of particles (for a total of 500)
    tinyCubes.add(tinyCube);

  }
}

// Foreground Grid Class
class CheckerGrid {

  float gridX;
  // Grid's Constructor method
  CheckerGrid(float gridX) {
    // Initializing the grid's x position
    this.gridX = gridX;

  }
  // Animation function
  void animate() {
    // Move the grid to the left by x pixels, (speed being x)
    gridX -= speed;

  }

  // Display Function
  void display() {

    stroke(7, 221, 211, 5);
    strokeWeight(10);
    noFill();
    // Creating the back glow layer of the grid
    for (int x = 0; x < 230; x++) {
      for (int y = 0; y < 9; y++) {
        rect((x * 20) + gridX, (y * 20) + 616, 40, 40);
      }
    }

    stroke(7, 104, 221, 76);
    strokeWeight(2);
    noFill();

    // Creating the front blue layer of the grid
    for (int x = 0; x < 230; x++) {
      for (int y = 0; y < 9; y++) {
        rect((x * 20) + gridX, (y * 20) + 616, 40, 40);
      }
    }

  }

}

// Obstacle Class
class Obstacle {

  float obstacleX;
  float obstacleY;
  float obsXval;
  float obsYval;
  // Obstacles's Constructor method
  Obstacle(float obsXval, float obsYval) {
    // Defining the obstacle's width, height, and x position
    this.obsXval = obsXval;
    this.obsYval = obsYval;
    obstacleY = 597 - obsYval;
    obstacleX = 1440 - obsXval;
  }

  // Animation void
  void move() {

    // Move the grid to the left by x pixels, (speed being x)
    obstacleX -= speed;

    // If the obstacle has passed the screen by 50 pixels, reset the position of it to out of view of the right side of the screen by a random amount, and adjust the speed by a random amount
    if (obstacle.right() + 50 <= 0) {

      // Moving the obstacle back to the right out of view
      obstacleX = 1440 + random(0, 640);
      grid.gridX = 0;

      // If the speed is below the limit, randomly increase it
      if (speed < 50) {

        // If the speed is below a certain amount, create a 1 in 4 chance that it will suddenly and drastically increase
        if (speed < 10) {
          float i = random(0, 3);

          if (i > 2) {
            speed = 32;
          }
        }
        // If the obstacle's movement speed is very fast, move the obstacle even more to the right outside of the user's view so that they have breathing room to reover
        else if (speed > 35) {
          obstacleX = 1440 + 1440;
        }

        speed *= random(1.01, 1.3);
      }
      // If the speed is going above the limit, reduce it by a random amount
      else {
        speed -= random(25, 45);

      }
    }

  }

  // Display Function
  void display() {

    stroke(0, 220, 255, 50);
    strokeWeight(2);
    noFill();
    // Create a slightly transparent obstacle in the background to give a glowing effect
    rect(obstacleX + 34, obstacleY - 6, obsXval + 31, obsYval + 35, 1);
    stroke(0, 220, 255, 150);
    strokeWeight(6);
    fill(0, 6, 96);

    // Creating the solid rectangle to give the blue background of the grid
    rect(obstacleX + 37.5, obstacleY - 2.5, obsXval + 25, obsYval + 25, 1);

    stroke(7, 221, 211, 5); //////////
    strokeWeight(10);
    noFill();
    // Creating the rectangle's grid which uses a for loop that coounts to the obstacle's width and height divided by 20 because each square is 20px x 20 px
    for (int x = 0; x < (obsXval / 20); x++) {
      for (int y = 0; y < (obsYval / 20); y++) {
        rect((x * 20) + obstacleX + 40, (y * 20) + obstacleY, 40, 40);
      }
    }

    stroke(7, 104, 221, 76);
    strokeWeight(2);
    noFill();
    // The coloured grid in the front (the previous was the transparent glow grid)    
    for (int x = 0; x < (obsXval / 20); x++) {
      for (int y = 0; y < (obsYval / 20); y++) {
        rect((x * 20) + obstacleX + 40, (y * 20) + obstacleY, 40, 40);
      }
    }

  }

  // Returning the obstacles values for colission detection with the cube
  float top() {
    return obstacleY - 7;
  }

  float bottom() {
    return obstacleY + obsYval + 45;
  }

  float right() {
    return obstacleX + obsXval + 67;
  }

  float left() {
    return obstacleX + 33;
  }

}
// Cube class
class PlayerCube {

  float x;
  float y;

  float speedY;
  float diameter;

  // Cube's Constructor method
  PlayerCube(float x, float y, float diameter) {
    this.x = x;
    this.y = y;
    this.diameter = diameter;
    speedY = 0;

  }

  void move() {

    y = y + speedY;

  }

  void display() {
    // If the display void returns the variable dead as true from an if statement, create the particle explosion
    if (dead == true) {
      // Referencing the particle creation function
      cubeCreate();
      // Once the 500 particles are initialized, display them all, each time the for loop runs is another individual particle being displayed and moved 
      for (int i = 0; i < 500; i++) {
        TinyCube tinyCube = tinyCubes.get(i);
        tinyCube.move();
        tinyCube.display();
      }

    }
    // If the player is not dead and they are jumping, rotate the cube
    else if (jumping == true) {
      // The angle of rotation is 90 degrees divided by the amount of frames it takes to jump up and land (40), the angle will add 1/40 of 90 degrees to itself each frame
      angle += (PI / 2) / divis;
      pushMatrix();
      // Translate the center of origin to the middle of the cube
      translate(cube.x + (diameter / 2), cube.y + (diameter / 2));
      // Rotate the cube
      rotate(angle);
      // Create the visuals for what is being rotated, aka the cube
      noStroke();
      fill(255, 0, 19, 5);
      rect(-((diameter / 2) + 10), -((diameter / 2) + 10), (diameter + 20), (diameter + 20), 3);
      fill(255, 0, 19, 15);
      rect(-((diameter / 2) + 7.5), -((diameter / 2) + 7.5), (diameter + 15), (diameter + 15), 3);
      fill(217, 0, 89, 150);
      rect(-((diameter / 2) + 5), -((diameter / 2) + 5), (diameter + 10), (diameter + 10), 2);
      fill(255, 19, 98);
      stroke(217, 0, 89, 50);
      strokeWeight(6);
      rect(-(diameter / 2), -(diameter / 2), diameter, diameter, 2);
      popMatrix();

    }
    // If the cube is on the ground and hasn't jumped, draw the cube normally
    else if (cube.bottom() <= 610) {
      noStroke();
      fill(255, 0, 19, 5);
      rect(x - 10, y - 10, (diameter + 20), (diameter + 20), 3);
      fill(255, 0, 19, 15);
      rect(x - 7.5, y - 7.5, (diameter + 15), (diameter + 15), 3);
      fill(217, 0, 89, 150);
      rect(x - 5, y - 5, (diameter + 10), (diameter + 10), 2);
      fill(255, 19, 98);
      stroke(217, 0, 89, 50);
      strokeWeight(6);
      rect(x, y, diameter, diameter, 2);

    }
    // if the cube is falling (presumeably off the obstacle) but hasn't jumped, draw the normal cube without rotation
    else if (cube.bottom() > 610) {
      noStroke();
      fill(255, 0, 19, 5);
      rect(x - 10, 560 - 10, (diameter + 20), (diameter + 20), 3);
      fill(255, 0, 19, 15);
      rect(x - 7.5, 560 - 7.5, (diameter + 15), (diameter + 15), 3);
      fill(217, 0, 89, 150);
      rect(x - 5, 560 - 5, (diameter + 10), (diameter + 10), 2);
      fill(255, 19, 98);
      stroke(217, 0, 89, 50);
      strokeWeight(6);
      rect(x, y, diameter, diameter, 2);

    }

    // textAlign(CENTER);
    //textFont(font1);
    // textSize(14);
    // fill(255, 19, 98);
    // text((speedY * 30) + " px/s", x + 100, y);
    //  fill(255, 255, 255, 20);
    //  stroke(255, 255, 255, 10);
    //  strokeWeight(2);
    // rect(x + 62.5, y - 15, 75, 20, 3);

  }
  // Death void which is used inside an if statement in the draw function
  void death() {
    dead = true;
    // Make speed Y so the user can't jump
    cube.speedY = 0;
    cube.x = obstacle.left() - 49.5;
    grid.gridX += speed; // Stop the grid from moving by applying the reverse of the speed already applied
    obstacle.obstacleX += speed; // Stop the obstacle from moving by applying the reverse of the speed already applied

    if (opacity < -144 && opacity > -150) {
      // For a very brief period of time (2 frames) when the user has died, shake the screen
      shake += 0.005;
    }
    // If the time frame is not longer present, return the screen's shake value to none
    else {
      shake = 1;
    }
  }
  // Returning sides of the cube for collision detection
  float top() {
    return y - 5;
  }
  float bottom() {
    return y + 50;
  }
  float right() {
    return x + 50;
  }
  float left() {
    return x - 5;
  }
}

// Particle Class
class TinyCube {
  float x;
  float y;
  float speedX;
  float speedY;
  float size;

  TinyCube(float x, float y, float speedX, float speedY) {
    // Initializing the particle's position and velocity
    this.x = x;
    this.y = y;
    this.speedX = speedX;
    this.speedY = speedY;
    this.size = 5;
  }
  // Particle Animation Function
  void move() {
    x += speedX;
    y += speedY;
    // If the particle lands on top of the obstacle, make it bounce back up and reduce the speed until a certain point
    if (y >= obstacle.top() - 7 && inBounds() == true && speedY > 0) {
      //speedY = 0; speedX = 0;
      y = obstacle.top() - 7;

      if (speedY >= 0.3) {
        speedY *= -0.65;
      } 
      else {
        speedY = 0;
        speedX *= 0.85;

      }

    }
    // If the particles hit the floor and are above a certain speed, make them bounce back up at a reduced speed
    if (y >= 610 - 7 && inBounds() == false) {

      if (speedY >= 0.3) {
        speedY *= -0.65;
      } 
      else {
        speedY = 0;
        speedX *= 0.85;
        y = 610 - 7;
      }
    } 
    else {
      speedY += 0.5;
    }
    // If the particles hit the obstacle, bounce them in a random direction
    if (x >= obstacle.left() - 7 && y > obstacle.top() - 7 && x <= obstacle.right()) {

      speedX *= random(-1.5, 1.5);
      x = obstacle.left() - 7;

    }

  }
  // Display Function (these are the tiny glowing cubes that explode)
  void display() {
    stroke(217, 0, 89, 50);
    strokeWeight(6);
    fill(255, 19, 98);
    rect(x, y, size, size, 1);

  }
  // Return being inside the area of the obstacle
  boolean inBounds() {
    return x > obstacle.left() && x < obstacle.right();
  }
}
