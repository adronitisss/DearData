class WrappedComparison {
  float startY;
  PImage dpImg;
  PImage tameImg;

  WrappedComparison(float startY, String dpFilename, String tameFilename) {
    this.startY = startY;
    this.dpImg = loadImage(dpFilename);
    this.tameImg = loadImage(tameFilename);
  }

  void display() {
    pushStyle();

    //bg and divider
    drawWrappedBackdrop(startY);
    drawSectionDivider(startY + 20);

    //header
    drawWrappedHeader(
      startY,
      "2026 Spotify Wrapped: Top Artists",
      "Yearly Algorithmic Summary  •  #1 vs. #3 Most Streamed Artists"
    );

    //2 spotify wrapped images
    float imgW = 230;
    float imgH = 408;
    float gap = 46;
    float totalW = imgW * 2 + gap;
    float leftX = (width - totalW) / 2.0;
    float rightX = leftX + imgW + gap;
    float imgY = startY + 132;

    //framed wrapped cards
    drawFramedWrappedCard(
      dpImg, leftX, imgY, imgW, imgH,
      "#1 TOP ARTIST", color(244, 196, 92), "DPRIAN_wrapped.jpeg"
    );

    drawFramedWrappedCard(
      tameImg, rightX, imgY, imgW, imgH,
      "#3 TOP ARTIST", color(215, 110, 235), "TameImpala_wrapped.jpeg"
    );

    popStyle();
  }
}
