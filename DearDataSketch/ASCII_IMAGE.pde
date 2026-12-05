class AsciiImage {
  PImage img;
  PFont font;
  String chars = " .:-=+*#%@0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
  
  float x, y;
  int gridSpacing;
  int fontSize;

  //set up the image, position, dimensions, and grid spacing
  AsciiImage(String filename, float x, float y, int w, int h, int gridSpacing) {
    this.x = x;
    this.y = y;
    this.gridSpacing = gridSpacing;
    this.fontSize = gridSpacing + 1;
    
    img = loadImage(filename);
    img.resize(w / gridSpacing, h / gridSpacing);
    
    font = createFont("Courier New Bold", fontSize);
  }

  //draw the ASCII character grid onto canvas
  void display() {
    textFont(font);
    textSize(fontSize);
    textAlign(CENTER, CENTER);
    
    img.loadPixels();
    for (int row = 0; row < img.height; row++) {
      for (int col = 0; col < img.width; col++) {
        float posX = x + (col * gridSpacing + gridSpacing / 2.0);
        float posY = y + (row * gridSpacing + gridSpacing / 2.0);
        
        color c = img.get(col, row);
        float b = brightness(c);
        
        //keeping dark areas edges crisp
        if (b < 15) continue;
        
        int charIndex = int(map(b, 15, 255, 0, chars.length() - 1));
        fill(c);
        text(chars.charAt(charIndex), posX, posY);
      }
    }
  }
}
