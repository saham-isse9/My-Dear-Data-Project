//Using an array to declare my varaiables.
boolean [] circleShown;
color [] circleColours;



void setup() {
  size(800, 800);
  background (90, 79, 144); // Background in setup so that it is not constant and changes when circle are over it.

  // Initallising both arrays.
  circleShown = new boolean [100];
  circleColours = new color [100];

  for (int i=0; i<100; i++) {
    circleShown[i]= false;
    circleColours[i]=color(i);//black
  }
}

void draw() {

  float xPos= 82;
  float yPos= 80;
  int i=0;
  for (int row= 0; row<10; row++) {
    for (int col=0; col<10; col++) {
      // if the circle show is true, fill with the circle colours stored in the array, if not fill with a greyish colour.
      if (circleShown[i]) {
        fill(circleColours[i]);
      } else {
        fill(112, 110, 118);
      }
      circle (20+ row*xPos + row*random(-1, 1), 20+col*yPos + col*random(-1, 1), 40*random(-1, 1));
      i++;
    }
  }
}


int nextCircle=0;

void keyPressed () {
  //when a key is pressed I want to show x amount of circles being coloured in to represent and emotion.

  //Joy
  if (key == 'a') {
    for (int i=0; i<34; i++) {
      if (nextCircle<circleShown.length) // {
        circleShown[nextCircle]= true;
      circleColours[nextCircle] = color(255, 131, 243); //pink- Sets the colour of our circles
      nextCircle++; // Allows for the next emotion to be colourred in the next circles.
    }
    System.out.println("Joy"); //Shows the intended colour in the box below whenever key is pressed.
  }

  // repeat this setup for the next 7 emotions.


  //Anxiety
  if (key == 'b') {
    for (int i=0; i<17; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(145, 173, 134);//
        nextCircle++;
      }
    }
    System.out.println("Anxiety");
  }

  //Neutral/no emotions
  if (key == 'c') {
    for (int i=0; i<14; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(255);//greenish- grey
        nextCircle++;  // next circle
        //stroke(0);
      }
    }
    System.out.println("Neutral");
  }
  //sadness
  if (key == 'd') {
    for (int i=0; i<10; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(16, 158, 232);//blue
        nextCircle++; // next circle
      }
    }
    System.out.println("Sadness");
  }
  //fear
  if (key == 'e') {
    for (int i=0; i<10; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(139, 87, 1);//dark brown
        nextCircle++;  //next circle
      }
    }
    System.out.println("Fear");
  }
  //Boredom
  if (key == 'f') {
    for (int i=0; i<9; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(229, 205, 167);//Beige
        nextCircle++;// next circle
      }
    }
    System.out.println("Boredom");
  }
  //Embarssment
  if (key == 'g') {
    for (int i=0; i<3; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(237, 142, 127);//pinkish- red
        nextCircle++; // next circle
      }
    }
    System.out.println("Embarassment");
  }
  //Anger
  if (key == 'h') {
    for (int i=0; i<3; i++) {
      if (nextCircle< circleShown.length) {
        circleShown[nextCircle]= true;
        circleColours[nextCircle] = color(193, 25, 25);//red
        nextCircle++; // next circle
      }
    }
    System.out.println("Anger");
  }
}
