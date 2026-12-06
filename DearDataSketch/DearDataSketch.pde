AsciiImage currentsArt;
Scrollbar scrollbar;
MusicData listeningData;
SheetMusic dearDataMusic;
WrappedComparison wrappedSection;

float totalHeight = 2400; // Three 800px sections: ASCII (0-800), Sheet Music (800-1600), Wrapped (1600-2400)

void setup() {
  size(800, 800);

  //notepad data
  listeningData = new MusicData("listening_data.txt");

  //ASCII IMAGE
  currentsArt = new AsciiImage("currents.jpg", 0, 0, width, 800, 6);

  //sheet music
  dearDataMusic = new SheetMusic(800, listeningData);

  //wrapped ss
  wrappedSection = new WrappedComparison(1600, "DPRIAN_wrapped.jpeg", "TameImpala_wrapped.jpeg", listeningData);

  //scrollbar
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
    wrappedSection.display();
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
