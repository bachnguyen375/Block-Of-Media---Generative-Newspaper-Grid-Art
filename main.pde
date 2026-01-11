XML xml;
XML[] children;
PGraphics pg;
PImage bg;
PImage eye, lips, ear;
PFont font;
int randomizer = 0;
boolean draw = true;
int squareSize = 100;
float imgWidth;
float imgHeight;
int opacity = 200;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
LocalDate date;
DateTimeFormatter formatter;

void setup() {
  size(700, 900);
  pg = createGraphics(101, 101);  // size of each tile
  bg = loadImage("texture.jpg");
  eye = loadImage("eye.jpeg");
  ear = loadImage("ear.jpeg");
  lips = loadImage("lips.jpeg");
  font = createFont("FZShuSong-Z01 Regular.ttf", 32);

  //strokeWeight(0);
  //drawSquare(pg, pg.width/2, pg.height/2, 80);
  imageMode(CENTER);
  randomSeed(1);
  
  //loop();
  
  //XML loading:
  xml = loadXML("dictionary.xml");
  //background(230);
  imgWidth = map(bg.width, 0, bg.width, 0, width);
  imgHeight = map(bg.height, 0, bg.height, 0, height);
  image(bg,0,0,imgWidth*2, imgHeight*2);
  
  date = LocalDate.of(2025, 11, 1);
  formatter = DateTimeFormatter.ofPattern("MMM d - yyyy");
}

void draw() {
  tint(255, opacity);
  image(bg,0,0,imgWidth*2, imgHeight*2);
  
  for (int i = 100; i < width - 50; i += 100){
    for (int j = 100; j < height - 50; j += 100){
      if ((i == 300 && j == 100) || (i == 400 && j == 100)){
        continue;
      }
      int image = 0;
      if(draw == true){image = int(random(0,5));}
      pushMatrix();
      translate(i, j);
      drawSquare(pg, pg.width/2, pg.height/2, squareSize, image, xml.getChildren("word"));
      image(pg, 0, 0);
      delay(5);
      popMatrix();
    }
  }
  
  //newspaper_title
  textFont(font);
  textAlign(CENTER);
  fill(0);
  rotate(radians(random(-1,1)));
  text("你好世界", width/2 + random(-randomizer,randomizer), height/8 + random(-randomizer,randomizer));
  
  date = date.plusDays(1);
  String formatted = date.format(formatter);
  text(formatted, width/2 + random(-randomizer,randomizer), height/8 + random(-randomizer,randomizer) + 20);
  
  }

void drawSquare(PGraphics layer, int cx, int cy, int r, int con, XML[] array) {  
  layer.beginDraw();
  layer.background(255,0);  // transparent background
  layer.smooth(2);
  layer.stroke(0);
  layer.strokeWeight(0.5);
  layer.noFill();
  
  // Center the rectangle
  layer.rectMode(CENTER);

  // Draw centered text
  layer.textFont(font);
  layer.textAlign(CENTER, CENTER);
  
  layer.rotate(radians(random(-2,2)));
  float nWord = int(random(30, 200));
  float a = map(nWord, 30, 200, 12, 7);
  layer.textSize(int(a));
  if (nWord < 50){
    nWord = 2; 
    layer.textSize(40);
    layer.noFill();
    layer.strokeWeight(random(0.5, 1.5));
    layer.rect(cx, cy, r, r);
  }
  layer.fill(0);
  layer.text(wordGenerator(array, int(nWord)), cx + random(-randomizer,randomizer), cy + random(-randomizer,randomizer), cx+r/2, cy+40);
  
  //1/5 chance to roll an image

  switch(con) {
  case 1: 
    layer.imageMode(CENTER);
    int j = int(random(0,3));
    if(j == 0){layer.image(eye,cx,cy, eye.width/2, eye.height/2);}
    if(j == 1){layer.image(lips,cx,cy, eye.width/2, eye.height/2);}
    if(j == 2){layer.image(ear,cx,cy, ear.width/2, ear.height/2);}
    break;
  case 2:
    break;
  case 3:
    break;
  case 4:
    break;
  case 0:
    break;
  }
  layer.endDraw();
}

String wordGenerator(XML[] array, int numberOfWord){
  String para = "";
  for(int i = 0; i < numberOfWord; i++){
    int k = int(random(0,1000));
    para += array[k].getContent();
  }
  //print(para);
  return para;
}

void keyPressed(){
  if(key == '1'){randomizer = 0;}
  if(key == '2'){randomizer = 10;}
  if(key == '3'){randomizer = 50;}
  if(key == '4'){draw = false;}
  if(key == '5'){draw = true;}
  if(key == '6'){noLoop();}
  if(key == '7'){loop();}
}
