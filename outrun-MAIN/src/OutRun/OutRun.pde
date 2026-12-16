//Dennis Tokhtuev
public ArrayList<Obstacle>obstacles = new ArrayList<Obstacle>();
Timer obsTimer;
Player p1;
Player p2;

char screen = 's';

float x, y;
float speed = 4;
boolean wPressed, aPressed, sPressed, dPressed;
boolean start = false;
void setup() {
  size(800, 800, P3D);
  p1 = new Player();
  p2 = new Player();

  x = width/2;
  y = height/2;
  obsTimer = new Timer(5000);
  obsTimer.start();
}


void draw() {
if(!start)
{
 background(111123);
text("SaRt", 300,450);
}else
{
    background(#A3B18A);
    if (obsTimer.isFinished()) {
      obstacles.add(new Obstacle(int(random(1, 750)), int(random(1, 750))));
      obsTimer.start();
    }
    for (Obstacle o : obstacles) {
    o.display();
  }



  p1.display();
  p2.display();
  hitDetection();
}
}

//void createObstacle() {
//  Obstacle.clear();

//  for (int i = 0; i < 10; i++) {
//    Obstacle.add(new Obstacle(random(20, width - 20),
//      random(60, height - 20)));
//  }
//}

//void displayObstacle() {
//  for (Obstacle O : Obstacle) {
//    O.display();
//  }
//}


void hitDetection()
{
for (int i =0; i < obstacles.size(); i++)
{
Obstacle obstacle = obstacles.get(i);
  if((p1.x - obstacle.x) < 10 && (p1.y - obstacle.y) <10)
{
println("collisiion");
p1.c1 =color(#BCA1A1);
}
}
for(int i =0; i < obstacles.size(); i++)
{
Obstacle obstacle = obstacles.get(i);
  if((p2.x - obstacle.x) < 10 && (p2.y - obstacle.y) <10)
{
println("collisiion");
p2.c1 =color(#BCA1A1);
}
}
if((p2.x - p1.x) < 10 && (p2.y - p1.y) <10)
{
println("collisiion");
}
}

void keyPressed() {
if(!start)
{
start = true;
}else
{
  if (key == 'w') {
    p1.move('w');
  } else if (key == 's') {
    p1.move('s');
  } else if (key == 'a') {
    p1.move('a');
  } else if (key == 'd') {
    p1.move('d');
  }


  if (key == 'i') {
    p2.move('i');
  } else if (key == 'k') {
    p2.move('k');
  } else if (key == 'j') {
    p2.move('j');
  } else if (key == 'l') {
    p2.move('l');
  }
}
}
