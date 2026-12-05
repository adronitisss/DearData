  AsciiImage currentsArt;
Scrollbar scrollbar;
MusicData listeningData;
SheetMusic dearDataMusic;

float totalHeight = 2400; //3 sections

void setup() {
  size(800, 800);
  
  //load notepad file data
  listeningData = new MusicData("listening_data.txt");
  
  //ASCII album cover
  currentsArt = new AsciiImage("currents.jpg", 0, 0, width, 800, 6);
  
  //sheet music
  dearDataMusic = new SheetMusic(800, listeningData); 
  
  //right-edge scrollbar
  scrollbar = new Scrollbar(totalHeight);
}

void draw() {
  background(0);
  
  pushMatrix();
  translate(0, -scrollbar.scrollY);
  
  //section 1
  if (scrollbar.scrollY < 800) {
    currentsArt.display();
  }
  
  //section 2
  if (scrollbar.scrollY + height > 800 && scrollbar.scrollY < 1600) {
    dearDataMusic.display();
  }
  
  //section 3
  if (scrollbar.scrollY + height > 1600) {
  }
  
  popMatrix();
  
  scrollbar.display();
}

void mouseWheel(MouseEvent event) {
  scrollbar.handleWheel(event);
}

void mousePressed() {
  scrollbar.handlePress();
}

void mouseDragged() {
  scrollbar.handleDrag();
}

void mouseReleased() {
  scrollbar.handleRelease();
}
