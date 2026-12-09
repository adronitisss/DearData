class SheetMusic {
  float startY;
  float gap = 10;  //spacing between the 5 stave lines
  MusicData data;

  final color PURPLE = #D76EEB;  //highlight colour for Tame Impala days

  //vertical layout of the 3 grand stave systems
  final float[] SYSTEM_OFFSETS = {215, 410, 605};  //treble stave top
  final float BASS_STAFF_OFFSET = 78;              //bass stave top

  //measure hover boundaries for x distances
  final float[][] MEASURE_BOUNDS = {
    {230, 415, 585, 745},
    {115, 335, 545, 745},
    {115, 280, 435, 590, 745}
  };

  SheetMusic(float startY, MusicData data) {
    this.startY = startY;
    this.data = data;
  }

  void display() {
    pushStyle();

    //gradient matching section 3
    drawSheetMusicBackdrop(startY);
    strokeCap(ROUND);

    drawHeader();

    //3 grand stave systems matching the Love/Paranoia arrangement
    float[] yTops = new float[3];
    float[] yBots = new float[3];
    for (int i = 0; i < 3; i++) {
      yTops[i] = startY + SYSTEM_OFFSETS[i];
      yBots[i] = yTops[i] + BASS_STAFF_OFFSET;
    }

    //drawn via the ScoreMeasures tab
    drawSystem1(yTops[0], yBots[0], gap, this);
    drawSystem2(yTops[1], yBots[1], gap, this);
    drawSystem3(yTops[2], yBots[2], gap, this);

    //interactive day-by-day hover regions mapped across the 10 measures
    handleMeasureHover(yTops, yBots);

    popStyle();
  }

  //headers and credits for arrangement
  void drawHeader() {
    fill(255);
    noStroke();
    textAlign(CENTER, CENTER);

    textSize(30);
    text("Love/Paranoia", width / 2, startY + 52);

    textSize(15);
    fill(230);
    text("Intermediate Solo Piano Arrangement", width / 2, startY + 86);

    textSize(13);
    fill(215);
    textAlign(LEFT, TOP);
    text("Arrangement by\nAMBER MULLER", 65, startY + 120);

    textAlign(RIGHT, TOP);
    text("Written by\nKEVIN PARKER", width - 55, startY + 120);

    textAlign(CENTER, CENTER);
    fill(PURPLE);
    textSize(11);
    text("Purple highlights = days with Tame Impala  |  Hover over any measure to view that day's playlist", width / 2, startY + 162);
  }

  //returns purple if that day has Tame Impala tracks
  color getDayColor(int dayIdx) {
    boolean hasTameImpala = dayIdx >= 0 && dayIdx < data.days.size()
      && data.days.get(dayIdx).tameImpalaCount() > 0;
    return hasTameImpala ? PURPLE : color(255);
  }

  //creating hover regions for the 10 days
  void handleMeasureHover(float[] yTops, float[] yBots) {
    float[][] boxes = new float[10][];
    int n = 0;
    for (int s = 0; s < MEASURE_BOUNDS.length; s++) {
      float[] xs = MEASURE_BOUNDS[s];
      for (int m = 0; m < xs.length - 1; m++) {
        boxes[n++] = new float[]{xs[m], yTops[s], xs[m + 1], yBots[s] + 4 * gap};
      }
    }

    float realMouseY = mouseY + scrollbar.scrollY;
    int limit = min(data.days.size(), boxes.length);

    for (int i = 0; i < limit; i++) {
      float x1 = boxes[i][0], y1 = boxes[i][1];
      float x2 = boxes[i][2], y2 = boxes[i][3];

      DayLog day = data.days.get(i);
      String shortDate = day.date.length() >= 5 ? day.date.substring(0, 5).replace('-', '/') : day.date;
      fill(165);
      noStroke();
      textAlign(LEFT, BOTTOM);
      textSize(13);
      text(shortDate, x1 + 6, y1 - 4);

      if (mouseX >= x1 && mouseX <= x2 && realMouseY >= y1 - 12 && realMouseY <= y2 + 12) {
        noFill();
        stroke(PURPLE, 160);
        strokeWeight(1.5);
        rect(x1 + 2, y1 - 3, (x2 - x1) - 4, (y2 - y1) + 6, 4);

        drawDaySummaryCard(day, (x1 + x2) / 2.0, y1 - 10);
        break;
      }
    }
  }

  String songRow(int i, SongEntry s) {
    return (i + 1) + ". " + s.title + " — " + s.artist;
  }

  //floating playlist card listing songs from the day
  void drawDaySummaryCard(DayLog day, float anchorX, float anchorY) {
    textSize(12);
    float lineHeight = 17;
    float padding = 12;

    String header = day.date + "  •  " + day.songs.size() + " tracks (" + day.tameImpalaCount() + " Tame Impala)";
    float maxW = textWidth(header);
    for (int i = 0; i < day.songs.size(); i++) {
      maxW = max(maxW, textWidth(songRow(i, day.songs.get(i))));
    }

    float boxW = maxW + padding * 2;
    float boxH = (day.songs.size() + 1) * lineHeight + padding * 1.8;
    float boxX = constrain(anchorX - boxW / 2, 20, width - boxW - 35);
    float boxY = constrain(anchorY - boxH, startY + 15, startY + 770 - boxH);

    //card background
    fill(15, 245);
    stroke(PURPLE);
    strokeWeight(1.5);
    rect(boxX, boxY, boxW, boxH, 8);

    //header and divider
    noStroke();
    fill(PURPLE);
    textAlign(LEFT, TOP);
    text(header, boxX + padding, boxY + padding * 0.8);

    stroke(255, 50);
    strokeWeight(1);
    line(boxX + padding, boxY + padding + lineHeight, boxX + boxW - padding, boxY + padding + lineHeight);

    //song rows
    noStroke();
    for (int i = 0; i < day.songs.size(); i++) {
      SongEntry s = day.songs.get(i);
      fill(s.isTameImpala ? color(235, 150, 255) : color(240));
      text(songRow(i, s), boxX + padding, boxY + padding * 1.1 + (i + 1) * lineHeight);
    }
  }
}
