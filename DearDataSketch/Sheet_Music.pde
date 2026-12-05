class SheetMusic {
  float startY;
  float gap = 10; // Spacing between the 5 lines of a staff
  MusicData data;

  SheetMusic(float startY, MusicData data) {
    this.startY = startY;
    this.data = data;
  }

  void display() {
    pushStyle();
    strokeCap(ROUND);

    drawHeader();

    // Three grand staff systems matching the Love/Paranoia arrangement
    float yTop1 = startY + 215;
    float yBot1 = yTop1 + 78;

    float yTop2 = startY + 410;
    float yBot2 = yTop2 + 78;

    float yTop3 = startY + 605;
    float yBot3 = yTop3 + 78;

    drawSystem1(yTop1, yBot1);
    drawSystem2(yTop2, yBot2);
    drawSystem3(yTop3, yBot3);

    // Interactive day-by-day hover regions mapped across the 10 measures
    handleMeasureHover(yTop1, yBot1, yTop2, yBot2, yTop3, yBot3);

    popStyle();
  }

  // --- HEADER & CREDITS ---
  void drawHeader() {
    fill(255);
    noStroke();
    textAlign(CENTER, CENTER);

    textSize(30);
    text("Love/Paranoia", width / 2, startY + 52);

    textSize(15);
    fill(230);
    text("Intermediate Solo Piano Arrangement", width / 2, startY + 86);

    textSize(11);
    fill(215);
    textAlign(LEFT, TOP);
    text("Arrangement by\nAMBER MULLER", 65, startY + 120);

    textAlign(RIGHT, TOP);
    text("Written by\nKEVIN PARKER", width - 55, startY + 120);

    textAlign(CENTER, CENTER);
    fill(215, 110, 235);
    textSize(11);
    text("Purple highlights = days with Tame Impala  |  Hover over any measure to view that day's playlist", width / 2, startY + 162);
  }

  // Returns purple if that day has Tame Impala tracks, otherwise crisp white
  color getDayColor(int dayIdx) {
    if (dayIdx >= 0 && dayIdx < data.days.size()) {
      if (data.days.get(dayIdx).tameImpalaCount() > 0) {
        return color(215, 110, 235);
      }
    }
    return color(255);
  }

  // --- SYSTEM 1: Pickup + Measures 1, 2 & 3 (Days 1–3) ---
  void drawSystem1(float yTop, float yBot) {
    float xStart = 95, xEnd = 745;
    float m1 = 230, m2 = 415, m3 = 585;

    drawGrandStaff(xStart, xEnd, yTop, yBot, gap, true);

    stroke(255);
    strokeWeight(1.2);
    line(m1, yTop, m1, yBot + 4 * gap);
    line(m2, yTop, m2, yBot + 4 * gap);
    line(m3, yTop, m3, yBot + 4 * gap);

    // Tempo & dynamic markings
    drawNoteHead(165, yTop - 20, true, color(255));
    stroke(255);
    strokeWeight(1.4);
    line(170, yTop - 20, 170, yTop - 38);
    fill(255);
    noStroke();
    textAlign(LEFT, CENTER);
    textSize(13);
    text("= 118", 176, yTop - 28);
    textSize(14);
    text("mf", 200, yTop + 4 * gap + 20);

    // Pickup Measure
    drawEighthRest(175, yTop + 1.5 * gap);
    drawEighthNoteFlag(206, yTop + 3.5 * gap, true, color(255), gap);
    drawQuarterRest(175, yBot + 2 * gap);

    // Measure 1 (Day 1)
    color c1 = getDayColor(0);
    drawQuarterNote(250, yTop + 3.0 * gap, true, c1, gap);
    drawQuarterNote(292, yTop + 4.5 * gap, true, c1, gap);
    drawBeamedEighths(334, yTop + 4.5 * gap, 362, yTop + 4.0 * gap, true, c1, gap);
    drawQuarterNote(392, yTop + 4.0 * gap, true, c1, gap);
    drawSlur(292, yTop + 5.1 * gap, 334, yTop + 5.1 * gap, 9, c1);
    drawSlur(362, yTop + 4.7 * gap, 392, yTop + 4.7 * gap, 8, c1);
    drawBassChord(250, yBot, new float[]{0, 1, 2.5}, true, c1, gap);
    drawBassChord(334, yBot, new float[]{0.5, 1.5, 3}, false, c1, gap);

    // Measure 2 (Day 2)
    color c2 = getDayColor(1);
    drawEighthRest(430, yTop + 1.5 * gap);
    drawQuarterNote(456, yTop + 3.5 * gap, true, c2, gap);
    drawEighthNoteFlag(492, yTop + 3.5 * gap, true, c2, gap);
    drawSlur(456, yTop + 4.2 * gap, 492, yTop + 4.2 * gap, 8, c2);

    float[] bx2 = {520, 538, 556, 574};
    float[] by2 = {yTop + 2.5 * gap, yTop + 2.0 * gap, yTop + 2.5 * gap, yTop + 3.0 * gap};
    drawFourBeamedEighths(bx2, by2, c2);
    drawSlur(520, yTop + 3.3 * gap, 574, yTop + 3.8 * gap, 11, c2);
    drawBassChord(430, yBot, new float[]{0, 1.5, 2.5}, false, c2, gap);
    drawBassChord(520, yBot, new float[]{0, 1, 2}, true, c2, gap);

    // Measure 3 (Day 3)
    color c3 = getDayColor(2);
    drawQuarterNote(605, yTop + 3.0 * gap, true, c3, gap);
    drawQuarterNote(642, yTop + 4.5 * gap, true, c3, gap);
    drawBeamedEighths(678, yTop + 4.5 * gap, 704, yTop + 4.0 * gap, true, c3, gap);
    drawQuarterNote(730, yTop + 4.0 * gap, true, c3, gap);
    drawSlur(642, yTop + 5.1 * gap, 678, yTop + 5.1 * gap, 8, c3);
    drawSlur(704, yTop + 4.7 * gap, 730, yTop + 4.7 * gap, 7, c3);
    drawBassChord(605, yBot, new float[]{0, 1, 2.5}, true, c3, gap);
    drawBassChord(678, yBot, new float[]{0.5, 1.5, 3}, false, c3, gap);
  }

  // --- SYSTEM 2: Measures 4, 5 & 6 (Days 4–6) ---
  void drawSystem2(float yTop, float yBot) {
    float xStart = 65, xEnd = 745;
    float m4 = 335, m5 = 545;

    fill(210);
    noStroke();
    textAlign(LEFT, BOTTOM);
    textSize(11);
    text("4", 68, yTop - 6);

    drawGrandStaff(xStart, xEnd, yTop, yBot, gap, false);

    stroke(255);
    strokeWeight(1.2);
    line(m4, yTop, m4, yBot + 4 * gap);
    line(m5, yTop, m5, yBot + 4 * gap);

    // Measure 4 (Day 4)
    color c4 = getDayColor(3);
    drawBeamedEighths(132, yTop + 3.5 * gap, 162, yTop + 4.0 * gap, true, c4, gap);
    drawQuarterNote(192, yTop + 4.5 * gap, true, c4, gap);
    drawEighthNoteFlag(236, yTop + 4.5 * gap, true, c4, gap);
    drawQuarterNote(270, yTop + 4.0 * gap, true, c4, gap);
    drawEighthNoteFlag(312, yTop + 4.5 * gap, true, c4, gap);
    drawSlur(132, yTop + 4.3 * gap, 192, yTop + 5.1 * gap, 10, c4);
    drawSlur(192, yTop + 5.1 * gap, 236, yTop + 5.1 * gap, 9, c4);
    drawBassChord(132, yBot, new float[]{0, 1, 2.5}, false, c4, gap);
    drawBassChord(236, yBot, new float[]{0.5, 1.5, 3}, false, c4, gap);

    // Measure 5 (Day 5)
    color c5 = getDayColor(4);
    drawEighthNoteFlag(355, yTop + 4.5 * gap, true, c5, gap);
    drawSlur(312, yTop + 5.1 * gap, 355, yTop + 5.1 * gap, 9, c5);
    drawQuarterNote(392, yTop + 3.5 * gap, true, c5, gap);
    drawQuarterNote(438, yTop + 4.0 * gap, true, c5, gap);
    drawQuarterNote(482, yTop + 3.0 * gap, true, c5, gap);
    drawEighthNoteFlag(522, yTop + 2.5 * gap, true, c5, gap);
    drawBassChord(355, yBot, new float[]{0, 1.5, 2.5}, false, c5, gap);
    drawBassChord(460, yBot, new float[]{0, 1, 2}, true, c5, gap);

    // Measure 6 (Day 6)
    color c6 = getDayColor(5);
    drawQuarterNote(568, yTop + 3.5 * gap, true, c6, gap);
    drawQuarterNote(610, yTop + 4.5 * gap, true, c6, gap);
    drawBeamedEighths(652, yTop + 4.5 * gap, 682, yTop + 4.0 * gap, true, c6, gap);
    drawQuarterNote(718, yTop + 4.0 * gap, true, c6, gap);
    drawSlur(610, yTop + 5.1 * gap, 652, yTop + 5.1 * gap, 9, c6);
    drawSlur(682, yTop + 4.7 * gap, 718, yTop + 4.7 * gap, 8, c6);
    drawBassChord(568, yBot, new float[]{0, 1, 2.5}, false, c6, gap);
    drawBassChord(652, yBot, new float[]{0.5, 1.5, 3}, false, c6, gap);
  }

  // --- SYSTEM 3: Measures 7, 8, 9 & 10 (Days 7–10) ---
  void drawSystem3(float yTop, float yBot) {
    float xStart = 65, xEnd = 745;
    float m7 = 280, m8 = 435, m9 = 590;

    fill(210);
    noStroke();
    textAlign(LEFT, BOTTOM);
    textSize(11);
    text("7", 68, yTop - 6);

    drawGrandStaff(xStart, xEnd, yTop, yBot, gap, false);

    stroke(255);
    strokeWeight(1.2);
    line(m7, yTop, m7, yBot + 4 * gap);
    line(m8, yTop, m8, yBot + 4 * gap);
    line(m9, yTop, m9, yBot + 4 * gap);

    // Double final barline
    strokeWeight(2.5);
    line(xEnd, yTop, xEnd, yBot + 4 * gap);
    strokeWeight(1.1);
    line(xEnd - 5, yTop, xEnd - 5, yBot + 4 * gap);

    // Measure 7 (Day 7)
    color c7 = getDayColor(6);
    drawEighthRest(130, yTop + 1.5 * gap);
    drawQuarterNote(158, yTop + 3.5 * gap, true, c7, gap);
    drawBeamedEighths(196, yTop + 3.0 * gap, 224, yTop + 2.5 * gap, true, c7, gap);
    drawQuarterNote(256, yTop + 3.0 * gap, true, c7, gap);
    drawSlur(158, yTop + 4.2 * gap, 196, yTop + 3.8 * gap, 8, c7);
    drawBassChord(130, yBot, new float[]{0, 1.5, 2.5}, false, c7, gap);
    drawBassChord(210, yBot, new float[]{0, 1, 2}, true, c7, gap);

    // Measure 8 (Day 8)
    color c8 = getDayColor(7);
    drawQuarterNote(300, yTop + 3.0 * gap, true, c8, gap);
    drawQuarterNote(338, yTop + 4.5 * gap, true, c8, gap);
    drawBeamedEighths(374, yTop + 4.5 * gap, 400, yTop + 4.0 * gap, true, c8, gap);
    drawSlur(338, yTop + 5.1 * gap, 374, yTop + 5.1 * gap, 8, c8);
    drawBassChord(300, yBot, new float[]{0, 1, 2.5}, true, c8, gap);
    drawBassChord(374, yBot, new float[]{0.5, 1.5, 3}, false, c8, gap);

    // Measure 9 (Day 9)
    color c9 = getDayColor(8);
    float[] bx9 = {455, 480, 505, 530};
    float[] by9 = {yTop + 2.5 * gap, yTop + 2.0 * gap, yTop + 2.5 * gap, yTop + 3.0 * gap};
    drawFourBeamedEighths(bx9, by9, c9);
    drawSlur(455, yTop + 3.3 * gap, 530, yTop + 3.8 * gap, 10, c9);
    drawQuarterNote(562, yTop + 3.5 * gap, true, c9, gap);
    drawBassChord(455, yBot, new float[]{0, 1.5, 2.5}, false, c9, gap);
    drawBassChord(530, yBot, new float[]{0, 1, 2}, true, c9, gap);

    // Measure 10 (Day 10)
    color c10 = getDayColor(9);
    drawQuarterNote(610, yTop + 4.0 * gap, true, c10, gap);
    drawQuarterNote(648, yTop + 4.5 * gap, true, c10, gap);
    drawSlur(610, yTop + 4.7 * gap, 648, yTop + 5.1 * gap, 8, c10);
    drawNoteHead(696, yTop + 5.0 * gap, false, c10);
    stroke(c10);
    strokeWeight(1.3);
    line(686, yTop + 5.0 * gap, 706, yTop + 5.0 * gap);
    line(701, yTop + 5.0 * gap, 701, yTop + 2.0 * gap);
    drawBassChord(610, yBot, new float[]{0, 1, 2.5}, false, c10, gap);
    drawBassChord(696, yBot, new float[]{0.5, 2, 3.5}, false, c10, gap);
  }

  // --- INTERACTIVE HOVER MAPPING FOR ALL 10 DAYS ---
  void handleMeasureHover(float yTop1, float yBot1, float yTop2, float yBot2, float yTop3, float yBot3) {
    if (data.days.size() == 0) return;

    float[][] boxes = {
      {230, yTop1, 415, yBot1 + 4 * gap},
      {415, yTop1, 585, yBot1 + 4 * gap},
      {585, yTop1, 745, yBot1 + 4 * gap},
      {115, yTop2, 335, yBot2 + 4 * gap},
      {335, yTop2, 545, yBot2 + 4 * gap},
      {545, yTop2, 745, yBot2 + 4 * gap},
      {115, yTop3, 280, yBot3 + 4 * gap},
      {280, yTop3, 435, yBot3 + 4 * gap},
      {435, yTop3, 590, yBot3 + 4 * gap},
      {590, yTop3, 745, yBot3 + 4 * gap}
    };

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
      textSize(10);
      text(shortDate, x1 + 6, y1 - 4);

      if (mouseX >= x1 && mouseX <= x2 && realMouseY >= y1 - 12 && realMouseY <= y2 + 12) {
        noFill();
        stroke(215, 110, 235, 160);
        strokeWeight(1.5);
        rect(x1 + 2, y1 - 3, (x2 - x1) - 4, (y2 - y1) + 6, 4);

        drawDaySummaryCard(day, (x1 + x2) / 2.0, y1 - 10);
        break;
      }
    }
  }

  // Draws floating playlist card listing all songs from that day
  void drawDaySummaryCard(DayLog day, float anchorX, float anchorY) {
    textSize(12);
    float lineHeight = 17;
    float padding = 12;

    String header = day.date + "  •  " + day.songs.size() + " tracks (" + day.tameImpalaCount() + " Tame Impala)";
    float maxW = textWidth(header);

    for (int i = 0; i < day.songs.size(); i++) {
      SongEntry s = day.songs.get(i);
      String row = (i + 1) + ". " + s.title + " — " + s.artist;
      maxW = max(maxW, textWidth(row));
    }

    float boxW = maxW + padding * 2;
    float boxH = (day.songs.size() + 1) * lineHeight + padding * 1.8;

    float boxX = constrain(anchorX - boxW / 2, 20, width - boxW - 35);
    float boxY = constrain(anchorY - boxH, startY + 15, startY + 770 - boxH);

    fill(15, 245);
    stroke(215, 110, 235);
    strokeWeight(1.5);
    rect(boxX, boxY, boxW, boxH, 8);

    noStroke();
    fill(215, 110, 235);
    textAlign(LEFT, TOP);
    text(header, boxX + padding, boxY + padding * 0.8);

    stroke(255, 50);
    strokeWeight(1);
    line(boxX + padding, boxY + padding + lineHeight, boxX + boxW - padding, boxY + padding + lineHeight);

    noStroke();
    for (int i = 0; i < day.songs.size(); i++) {
      SongEntry s = day.songs.get(i);
      fill(s.isTameImpala ? color(235, 150, 255) : color(240));
      String row = (i + 1) + ". " + s.title + " — " + s.artist;
      text(row, boxX + padding, boxY + padding * 1.1 + (i + 1) * lineHeight);
    }
  }
}
