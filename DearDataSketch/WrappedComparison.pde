class WrappedComparison {
  float startY;
  PImage TameImpala_wrapped;

  WrappedComparison(float startY, String imageFilename) {
    this.startY = startY;
    this.TameImpala_wrapped = loadImage(imageFilename);
  }

  void display() {
    pushStyle();

    //divider between section2&3
    stroke(255, 45);
    strokeWeight(1);
    line(65, startY + 20, width - 65, startY + 20);

    //spotify wrapped tame impala ss on left of canvas
    float imgW = 320;
    float imgH = 570;
    float imgX = 65;
    float imgY = startY + 115;

    if (TameImpala_wrapped != null) {
      imageMode(CORNER);
      image(TameImpala_wrapped, imgX, imgY, imgW, imgH);
    } else {
      //placeholder if file name doesn't match
      fill(25);
      stroke(255, 80);
      rect(imgX, imgY, imgW, imgH, 12);
      fill(200);
      noStroke();
      textAlign(CENTER, CENTER);
      textSize(13);
      text("Add wrapped_screenshot.jpg\nto your sketch folder", imgX + imgW / 2, imgY + imgH / 2);
    }

    popStyle();
  }
}
