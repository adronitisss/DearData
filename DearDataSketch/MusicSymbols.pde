final int WHITE = 255;

//building note heads
final float NOTE_W    = 10.5;
final float NOTE_H    = 7.5;
final float NOTE_TILT = -22;   // in degrees

//builsing stems and beams
final float STEM_LENGTH   = 26;
final float STEM_OFFSET_X = 4.5;   //stem sits on the right side to the head
final float STEM_WEIGHT   = 1.4;
final float BEAM_WEIGHT   = 3.2;

//top y position of each treble staff
final float[] TREBLE_STAFF_TOPS = {800 + 215, 800 + 410, 800 + 605};


//style
void lineStyle(color col, float weight) {
  noFill();
  stroke(col);
  strokeWeight(weight);
}

void solidStyle(color col) {
  fill(col);
  noStroke();
}


//stave and cleffs
void drawGrandStaff(float xStart, float xEnd, float yTop, float yBot, float gap, boolean includeTimeSig) {
  stroke(WHITE);
  strokeWeight(1.1);

  //5 lines for each stave
  for (int i = 0; i < 5; i++) {
    line(xStart, yTop + i * gap, xEnd, yTop + i * gap);
    line(xStart, yBot + i * gap, xEnd, yBot + i * gap);
  }

  //ending bar lines
  float totalBot = yBot + 4 * gap;
  strokeWeight(1.5);
  line(xStart, yTop, xStart, totalBot);
  line(xEnd,   yTop, xEnd,   totalBot);

  //2 flats
  drawCurlyBrace(xStart - 5, yTop, totalBot);
  drawTrebleClef(xStart + 18, yTop);
  drawBassClef(xStart + 18, yBot, gap);
  drawFlat(xStart + 38, yTop + 2 * gap);
  drawFlat(xStart + 38, yBot + 3 * gap);

  if (includeTimeSig) {
    drawTimeSignature(xStart + 55, yTop, yBot, gap);
  }
}

void drawTimeSignature(float x, float yTop, float yBot, float gap) {
  solidStyle(WHITE);
  textAlign(CENTER, CENTER);
  textSize(19);

  float[] staffYs = {yTop, yBot};
  for (float staffY : staffYs) {
    text("4", x, staffY + 1 * gap);
    text("4", x, staffY + 3 * gap);
  }
}

void drawCurlyBrace(float x, float y1, float y2) {
  float mid = (y1 + y2) / 2.0;
  lineStyle(WHITE, 2.0);
  bezier(x,     y1,  x - 12, y1 + 10,  x + 4,  mid - 10,  x - 8, mid);
  bezier(x - 8, mid, x + 4,  mid + 10, x - 12, y2 - 10,    x,     y2);
}

void drawTrebleClef(float x, float yTop) {
  lineStyle(WHITE, 1.6);
  line(x + 1, yTop - 8, x - 2, yTop + 46);
  arc(x - 5, yTop + 46, 7, 7, 0, PI);
  bezier(x + 1, yTop - 8,  x + 10, yTop - 3,  x + 9,  yTop + 12, x - 2, yTop + 20);
  bezier(x - 2, yTop + 20, x - 12, yTop + 27, x - 9,  yTop + 40, x + 3, yTop + 38);
  bezier(x + 3, yTop + 38, x + 11, yTop + 36, x + 9,  yTop + 24, x - 1, yTop + 25);
}

void drawBassClef(float x, float yBot, float gap) {
  //head
  solidStyle(WHITE);
  ellipse(x - 4, yBot + gap, 5.5, 5.5);

  //curved body
  lineStyle(WHITE, 2.0);
  bezier(x - 5, yBot + gap, x - 4, yBot - 2,  x + 11, yBot + 2,  x + 9, yBot + 16);
  bezier(x + 9, yBot + 16,  x + 8, yBot + 26, x - 1,  yBot + 32, x - 7, yBot + 36);

  //2 dots
  solidStyle(WHITE);
  ellipse(x + 14, yBot + 0.5 * gap, 3, 3);
  ellipse(x + 14, yBot + 1.5 * gap, 3, 3);
}

void drawFlat(float x, float y) {
  lineStyle(WHITE, 1.3);
  line(x, y - 11, x, y + 4);
  bezier(x, y - 2, x + 6, y - 4, x + 6, y + 2, x, y + 4);
}


//notes
void drawNoteHead(float x, float y, boolean filled, color col) {
  pushMatrix();
  translate(x, y);
  rotate(radians(NOTE_TILT));

  if (filled) {
    solidStyle(col);
  } else {
    fill(0);
    stroke(col);
    strokeWeight(1.6);
  }
  ellipse(0, 0, NOTE_W, NOTE_H);

  popMatrix();
}

//draws a ledger line when a note sits below the 5th stave line of any treble stave
void drawLedgerLineIfNeeded(float x, float y, color col, float gap) {
  for (float staffTop : TREBLE_STAFF_TOPS) {
    boolean onOrBelowLedger = abs(y - (staffTop + 4.5 * gap)) < 2
                           || abs(y - (staffTop + 5.0 * gap)) < 2;
    if (onOrBelowLedger) {
      stroke(col);
      strokeWeight(1.2);
      line(x - 9, staffTop + 5.0 * gap, x + 9, staffTop + 5.0 * gap);
    }
  }
}

void drawStem(float x, float yHead, float yTop, color col) {
  stroke(col);
  strokeWeight(STEM_WEIGHT);
  line(x + STEM_OFFSET_X, yHead, x + STEM_OFFSET_X, yTop);
}

//stemUp currently unused - no notes are too high to have stem downward
void drawQuarterNote(float x, float y, boolean stemUp, color col, float gap) {
  drawLedgerLineIfNeeded(x, y, col, gap);
  drawNoteHead(x, y, true, col);
  drawStem(x, y, y - STEM_LENGTH, col);
}

void drawEighthNoteFlag(float x, float y, boolean stemUp, color col, float gap) {
  drawQuarterNote(x, y, stemUp, col, gap);

  float stemX = x + STEM_OFFSET_X;
  float stemTop = y - STEM_LENGTH;
  lineStyle(col, 1.5);
  bezier(stemX, stemTop, x + 12, y - 21, x + 13, y - 14, x + 8, y - 9);
}

void drawBeamedEighths(float x1, float y1, float x2, float y2, boolean stemUp, color col, float gap) {
  drawLedgerLineIfNeeded(x1, y1, col, gap);
  drawLedgerLineIfNeeded(x2, y2, col, gap);
  drawNoteHead(x1, y1, true, col);
  drawNoteHead(x2, y2, true, col);

  float top1 = y1 - STEM_LENGTH;
  float top2 = y2 - STEM_LENGTH;
  drawStem(x1, y1, top1, col);
  drawStem(x2, y2, top2, col);

  strokeWeight(BEAM_WEIGHT);
  line(x1 + STEM_OFFSET_X, top1, x2 + STEM_OFFSET_X, top2);
}

void drawFourBeamedEighths(float[] xs, float[] ys, color col) {
  float beamY1 = ys[0] - 28;
  float beamY2 = ys[3] - 28;

  for (int i = 0; i < 4; i++) {
    drawNoteHead(xs[i], ys[i], true, col);
    float stemTop = map(i, 0, 3, beamY1, beamY2);
    drawStem(xs[i], ys[i], stemTop, col);
  }

  strokeWeight(BEAM_WEIGHT);
  line(xs[0] + STEM_OFFSET_X, beamY1, xs[3] + STEM_OFFSET_X, beamY2);
}

void drawBassChord(float x, float yBot, float[] steps, boolean offsetTopNote, color col, float gap) {
  float minY = 99999;
  float maxY = -99999;

  for (int i = 0; i < steps.length; i++) {
    float ny = yBot + steps[i] * gap;
    float nx = (offsetTopNote && i == 0) ? x - 9 : x;  //avoiding clashing heads on notes
    drawNoteHead(nx, ny, false, col);
    minY = min(minY, ny);
    maxY = max(maxY, ny);
  }

  //shared stem - left of chords
  stroke(col);
  strokeWeight(STEM_WEIGHT);
  line(x - 4.5, minY, x - 4.5, maxY + 24);
}

void drawSlur(float x1, float y1, float x2, float y2, float depth, color col) {
  float midX = (x1 + x2) / 2.0;
  float midY = max(y1, y2) + depth;
  lineStyle(col, 1.3);
  bezier(x1, y1, midX - 6, midY, midX + 6, midY, x2, y2);
}


//rests drawn
void drawEighthRest(float x, float y) {
  solidStyle(WHITE);
  ellipse(x - 2, y - 3, 4.5, 4.5);

  lineStyle(WHITE, 1.5);
  bezier(x - 2, y - 3, x + 2, y - 1, x + 4, y - 4, x + 5, y - 5);
  line(x + 5, y - 5, x + 1, y + 10);
}

void drawQuarterRest(float x, float y) {
  lineStyle(WHITE, 1.8);
  beginShape();
  vertex(x - 2, y - 10);
  vertex(x + 3, y - 4);
  vertex(x - 3, y + 1);
  vertex(x + 3, y + 7);
  bezierVertex(x - 2, y + 8, x - 3, y + 12, x + 2, y + 14);
  endShape();
}
