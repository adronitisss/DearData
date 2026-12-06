class WrappedComparison {
  float startY;
  PImage dprImg;
  PImage tameImg;
  MusicData data;

  //wrapped images
  int mins2025 = 40562;
  int actualWrapped2026 = 413;
  float yearMultiplier = 33.7; //337 days (01.01-03.12.2026) for the 10 day sample
  float avgTrackMins = 4.25;   //average Tame Impala track duration(mins)

  WrappedComparison(float startY, String dprFilename, String tameFilename, MusicData data) {
    this.startY = startY;
    this.dprImg = loadImage(dprFilename);
    this.tameImg = loadImage(tameFilename);
    this.data = data;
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
      dprImg, leftX, imgY, imgW, imgH,
      "#1 TOP ARTIST", color(244, 196, 92), "DPRIAN_wrapped.jpeg"
    );

    drawFramedWrappedCard(
      tameImg, rightX, imgY, imgW, imgH,
      "#3 TOP ARTIST", color(215, 110, 235), "TameImpala_wrapped.jpeg"
    );

    //calculate tame impala stats from 10 day sample
    int sampleTamePlays = countTameImpalaPlays();
    float sampleTameMins = sampleTamePlays * avgTrackMins;
    int projected2026 = round(sampleTameMins * yearMultiplier);
    float dropPercent = ((projected2026 - mins2025) / (float)mins2025) * 100.0;

    //3 card comparison table/stats
    drawProjectionPanel(
      startY + 605,
      mins2025,
      sampleTamePlays,
      sampleTameMins,
      projected2026,
      actualWrapped2026,
      dropPercent
    );

    popStyle();
  }

int countTameImpalaPlays() {
    if (data == null || data.days == null) return 6;
    int count = 0;
    for (DayLog d : data.days) {
      count += d.tameImpalaCount();
    }
    return count;
  }
}
