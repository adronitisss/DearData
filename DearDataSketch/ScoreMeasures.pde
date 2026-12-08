//Love/Paranoia sheet music pt. 2

//reused bass chord intervals
final float[] CHORD_A = {0, 1, 2.5};
final float[] CHORD_B = {0.5, 1.5, 3};
final float[] CHORD_C = {0, 1.5, 2.5};
final float[] CHORD_D = {0, 1, 2};

void drawBarlines(float yTop, float yBot, float gap, float[] xs) {
  stroke(255);
  strokeWeight(1.2);
  for (float x : xs) {
    line(x, yTop, x, yBot + 4 * gap);
  }
}

void drawMeasureNumber(String label, float yTop) {
  fill(210);
  noStroke();
  textAlign(LEFT, BOTTOM);
  textSize(11);
  text(label, 68, yTop - 6);
}

//days 1-3
void drawSystem1(float yTop, float yBot, float gap, SheetMusic sheet) {
  float xStart = 95, xEnd = 745;

  drawGrandStaff(xStart, xEnd, yTop, yBot, gap, true);
  drawBarlines(yTop, yBot, gap, new float[]{230, 415, 585});

  //tempo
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

  //pickup
  drawEighthRest(175, yTop + 1.5 * gap);
  drawEighthNoteFlag(206, yTop + 3.5 * gap, true, color(255), gap);
  drawQuarterRest(175, yBot + 2 * gap);

  //day 1
  color c1 = sheet.getDayColor(0);
  drawQuarterNote(250, yTop + 3.0 * gap, true, c1, gap);
  drawQuarterNote(292, yTop + 4.5 * gap, true, c1, gap);
  drawBeamedEighths(334, yTop + 4.5 * gap, 362, yTop + 4.0 * gap, true, c1, gap);
  drawQuarterNote(392, yTop + 4.0 * gap, true, c1, gap);
  drawSlur(292, yTop + 5.1 * gap, 334, yTop + 5.1 * gap, 9, c1);
  drawSlur(362, yTop + 4.7 * gap, 392, yTop + 4.7 * gap, 8, c1);
  drawBassChord(250, yBot, CHORD_A, true, c1, gap);
  drawBassChord(334, yBot, CHORD_B, false, c1, gap);

  //day 2
  color c2 = sheet.getDayColor(1);
  drawEighthRest(430, yTop + 1.5 * gap);
  drawQuarterNote(456, yTop + 3.5 * gap, true, c2, gap);
  drawEighthNoteFlag(492, yTop + 3.5 * gap, true, c2, gap);
  drawSlur(456, yTop + 4.2 * gap, 492, yTop + 4.2 * gap, 8, c2);

  float[] bx2 = {520, 538, 556, 574};
  float[] by2 = {yTop + 2.5 * gap, yTop + 2.0 * gap, yTop + 2.5 * gap, yTop + 3.0 * gap};
  drawFourBeamedEighths(bx2, by2, c2);
  drawSlur(520, yTop + 3.3 * gap, 574, yTop + 3.8 * gap, 11, c2);
  drawBassChord(430, yBot, CHORD_C, false, c2, gap);
  drawBassChord(520, yBot, CHORD_D, true, c2, gap);

  //day 3
  color c3 = sheet.getDayColor(2);
  drawQuarterNote(605, yTop + 3.0 * gap, true, c3, gap);
  drawQuarterNote(642, yTop + 4.5 * gap, true, c3, gap);
  drawBeamedEighths(678, yTop + 4.5 * gap, 704, yTop + 4.0 * gap, true, c3, gap);
  drawQuarterNote(730, yTop + 4.0 * gap, true, c3, gap);
  drawSlur(642, yTop + 5.1 * gap, 678, yTop + 5.1 * gap, 8, c3);
  drawSlur(704, yTop + 4.7 * gap, 730, yTop + 4.7 * gap, 7, c3);
  drawBassChord(605, yBot, CHORD_A, true, c3, gap);
  drawBassChord(678, yBot, CHORD_B, false, c3, gap);
}

//days 4-6
void drawSystem2(float yTop, float yBot, float gap, SheetMusic sheet) {
  float xStart = 65, xEnd = 745;

  drawMeasureNumber("4", yTop);
  drawGrandStaff(xStart, xEnd, yTop, yBot, gap, false);
  drawBarlines(yTop, yBot, gap, new float[]{335, 545});

  //day 4
  color c4 = sheet.getDayColor(3);
  drawBeamedEighths(132, yTop + 3.5 * gap, 162, yTop + 4.0 * gap, true, c4, gap);
  drawQuarterNote(192, yTop + 4.5 * gap, true, c4, gap);
  drawEighthNoteFlag(236, yTop + 4.5 * gap, true, c4, gap);
  drawQuarterNote(270, yTop + 4.0 * gap, true, c4, gap);
  drawEighthNoteFlag(312, yTop + 4.5 * gap, true, c4, gap);
  drawSlur(132, yTop + 4.3 * gap, 192, yTop + 5.1 * gap, 10, c4);
  drawSlur(192, yTop + 5.1 * gap, 236, yTop + 5.1 * gap, 9, c4);
  drawBassChord(132, yBot, CHORD_A, false, c4, gap);
  drawBassChord(236, yBot, CHORD_B, false, c4, gap);

  //day 5
  color c5 = sheet.getDayColor(4);
  drawEighthNoteFlag(355, yTop + 4.5 * gap, true, c5, gap);
  drawSlur(312, yTop + 5.1 * gap, 355, yTop + 5.1 * gap, 9, c5);
  drawQuarterNote(392, yTop + 3.5 * gap, true, c5, gap);
  drawQuarterNote(438, yTop + 4.0 * gap, true, c5, gap);
  drawQuarterNote(482, yTop + 3.0 * gap, true, c5, gap);
  drawEighthNoteFlag(522, yTop + 2.5 * gap, true, c5, gap);
  drawBassChord(355, yBot, CHORD_C, false, c5, gap);
  drawBassChord(460, yBot, CHORD_D, true, c5, gap);

  //day 6
  color c6 = sheet.getDayColor(5);
  drawQuarterNote(568, yTop + 3.5 * gap, true, c6, gap);
  drawQuarterNote(610, yTop + 4.5 * gap, true, c6, gap);
  drawBeamedEighths(652, yTop + 4.5 * gap, 682, yTop + 4.0 * gap, true, c6, gap);
  drawQuarterNote(718, yTop + 4.0 * gap, true, c6, gap);
  drawSlur(610, yTop + 5.1 * gap, 652, yTop + 5.1 * gap, 9, c6);
  drawSlur(682, yTop + 4.7 * gap, 718, yTop + 4.7 * gap, 8, c6);
  drawBassChord(568, yBot, CHORD_A, false, c6, gap);
  drawBassChord(652, yBot, CHORD_B, false, c6, gap);
}

//days 7-10
void drawSystem3(float yTop, float yBot, float gap, SheetMusic sheet) {
  float xStart = 65, xEnd = 745;
  float bottom = yBot + 4 * gap;

  drawMeasureNumber("7", yTop);
  drawGrandStaff(xStart, xEnd, yTop, yBot, gap, false);
  drawBarlines(yTop, yBot, gap, new float[]{280, 435, 590});

  //double final barline
  strokeWeight(2.5);
  line(xEnd, yTop, xEnd, bottom);
  strokeWeight(1.1);
  line(xEnd - 5, yTop, xEnd - 5, bottom);

  //day 7
  color c7 = sheet.getDayColor(6);
  drawEighthRest(130, yTop + 1.5 * gap);
  drawQuarterNote(158, yTop + 3.5 * gap, true, c7, gap);
  drawBeamedEighths(196, yTop + 3.0 * gap, 224, yTop + 2.5 * gap, true, c7, gap);
  drawQuarterNote(256, yTop + 3.0 * gap, true, c7, gap);
  drawSlur(158, yTop + 4.2 * gap, 196, yTop + 3.8 * gap, 8, c7);
  drawBassChord(130, yBot, CHORD_C, false, c7, gap);
  drawBassChord(210, yBot, CHORD_D, true, c7, gap);

  //day 8
  color c8 = sheet.getDayColor(7);
  drawQuarterNote(300, yTop + 3.0 * gap, true, c8, gap);
  drawQuarterNote(338, yTop + 4.5 * gap, true, c8, gap);
  drawBeamedEighths(374, yTop + 4.5 * gap, 400, yTop + 4.0 * gap, true, c8, gap);
  drawSlur(338, yTop + 5.1 * gap, 374, yTop + 5.1 * gap, 8, c8);
  drawBassChord(300, yBot, CHORD_A, true, c8, gap);
  drawBassChord(374, yBot, CHORD_B, false, c8, gap);

  //day 9
  color c9 = sheet.getDayColor(8);
  float[] bx9 = {455, 480, 505, 530};
  float[] by9 = {yTop + 2.5 * gap, yTop + 2.0 * gap, yTop + 2.5 * gap, yTop + 3.0 * gap};
  drawFourBeamedEighths(bx9, by9, c9);
  drawSlur(455, yTop + 3.3 * gap, 530, yTop + 3.8 * gap, 10, c9);
  drawQuarterNote(562, yTop + 3.5 * gap, true, c9, gap);
  drawBassChord(455, yBot, CHORD_C, false, c9, gap);
  drawBassChord(530, yBot, CHORD_D, true, c9, gap);

  //day 10
  color c10 = sheet.getDayColor(9);
  drawQuarterNote(610, yTop + 4.0 * gap, true, c10, gap);
  drawQuarterNote(648, yTop + 4.5 * gap, true, c10, gap);
  drawSlur(610, yTop + 4.7 * gap, 648, yTop + 5.1 * gap, 8, c10);
  drawNoteHead(696, yTop + 5.0 * gap, false, c10);
  stroke(c10);
  strokeWeight(1.3);
  line(686, yTop + 5.0 * gap, 706, yTop + 5.0 * gap);
  line(701, yTop + 5.0 * gap, 701, yTop + 2.0 * gap);
  drawBassChord(610, yBot, CHORD_A, false, c10, gap);
  drawBassChord(696, yBot, new float[]{0.5, 2, 3.5}, false, c10, gap);
}
