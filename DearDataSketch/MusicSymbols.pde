//

void drawGrandStaff(float xStart, float xEnd, float yTop, float yBot, float gap, boolean includeTimeSig) {
  stroke(255);
  strokeWeight(1.1);

  for (int i = 0; i < 5; i++) {
    line(xStart, yTop + i * gap, xEnd, yTop + i * gap);
    line(xStart, yBot + i * gap, xEnd, yBot + i * gap);
  }

  float totalBot = yBot + 4 * gap;
  strokeWeight(1.5);
  line(xStart, yTop, xStart, totalBot);
  line(xEnd, yTop, xEnd, totalBot);

  drawCurlyBrace(xStart - 5, yTop, totalBot);
  drawTrebleClef(xStart + 18, yTop);
  drawBassClef(xStart + 18, yBot, gap);
  drawFlat(xStart + 38, yTop + 2 * gap);
  drawFlat(xStart + 38, yBot + 3 * gap);

  if (includeTimeSig) {
    fill(255);
    noStroke();
    textAlign(CENTER, CENTER);
    textSize(19);
    text("4", xStart + 55, yTop + 1 * gap);
    text("4", xStart + 55, yTop + 3 * gap);
    text("4", xStart + 55, yBot + 1 * gap);
    text("4", xStart + 55, yBot + 3 * gap);
  }
}

void drawCurlyBrace(float x, float y1, float y2) {
  float mid = (y1 + y2) / 2.0;
  noFill();
  stroke(255);
  strokeWeight(2.0);
  bezier(x, y1, x - 12, y1 + 10, x + 4, mid - 10, x - 8, mid);
  bezier(x - 8, mid, x + 4, mid + 10, x - 12, y2 - 10, x, y2);
}

void drawTrebleClef(float x, float yTop) {
  noFill();
  stroke(255);
  strokeWeight(1.6);
  line(x + 1, yTop - 8, x - 2, yTop + 46);
  arc(x - 5, yTop + 46, 7, 7, 0, PI);
  bezier(x + 1, yTop - 8, x + 10, yTop - 3, x + 9, yTop + 12, x - 2, yTop + 20);
  bezier(x - 2, yTop + 20, x - 12, yTop + 27, x - 9, yTop + 40, x + 3, yTop + 38);
  bezier(x + 3, yTop + 38, x + 11, yTop + 36, x + 9, yTop + 24, x - 1, yTop + 25);
}

void drawBassClef(float x, float yBot, float gap) {
  fill(255);
  noStroke();
  ellipse(x - 4, yBot + gap, 5.5, 5.5);
  noFill();
  stroke(255);
  strokeWeight(2.0);
  bezier(x - 5, yBot + gap, x - 4, yBot - 2, x + 11, yBot + 2, x + 9, yBot + 16);
  bezier(x + 9, yBot + 16, x + 8, yBot + 26, x - 1, yBot + 32, x - 7, yBot + 36);
  fill(255);
  noStroke();
  ellipse(x + 14, yBot + 0.5 * gap, 3, 3);
  ellipse(x + 14, yBot + 1.5 * gap, 3, 3);
}

void drawFlat(float x, float y) {
  stroke(255);
  strokeWeight(1.3);
  noFill();
  line(x, y - 11, x, y + 4);
  bezier(x, y - 2, x + 6, y - 4, x + 6, y + 2, x, y + 4);
}

void drawNoteHead(float x, float y, boolean filled, color col) {
  pushMatrix();
  translate(x, y);
  rotate(radians(-22));
  if (filled) {
    fill(col);
    noStroke();
    ellipse(0, 0, 10.5, 7.5);
  } else {
    fill(0);
    stroke(col);
    strokeWeight(1.6);
    ellipse(0, 0, 10.5, 7.5);
  }
  popMatrix();
}

void drawLedgerLineIfNeeded(float x, float y, color col, float gap) {
  // Automatically draws a ledger line when a note sits below the 5th line of any treble staff
  float[] staffTops = {800 + 215, 800 + 410, 800 + 605};
  for (float st : staffTops) {
    if (abs(y - (st + 4.5 * gap)) < 2 || abs(y - (st + 5.0 * gap)) < 2) {
      stroke(col);
      strokeWeight(1.2);
      line(x - 9, st + 5.0 * gap, x + 9, st + 5.0 * gap);
    }
  }
}

void drawQuarterNote(float x, float y, boolean stemUp, color col, float gap) {
  drawLedgerLineIfNeeded(x, y, col, gap);
  drawNoteHead(x, y, true, col);
  stroke(col);
  strokeWeight(1.4);
  line(x + 4.5, y, x + 4.5, y - 26);
}

void drawEighthNoteFlag(float x, float y, boolean stemUp, color col, float gap) {
  drawQuarterNote(x, y, stemUp, col, gap);
  noFill();
  stroke(col);
  strokeWeight(1.5);
  bezier(x + 4.5, y - 26, x + 12, y - 21, x + 13, y - 14, x + 8, y - 9);
}

void drawBeamedEighths(float x1, float y1, float x2, float y2, boolean stemUp, color col, float gap) {
  drawLedgerLineIfNeeded(x1, y1, col, gap);
  drawLedgerLineIfNeeded(x2, y2, col, gap);
  drawNoteHead(x1, y1, true, col);
  drawNoteHead(x2, y2, true, col);

  stroke(col);
  strokeWeight(1.4);
  float top1 = y1 - 26;
  float top2 = y2 - 26;
  line(x1 + 4.5, y1, x1 + 4.5, top1);
  line(x2 + 4.5, y2, x2 + 4.5, top2);

  strokeWeight(3.2);
  line(x1 + 4.5, top1, x2 + 4.5, top2);
}

void drawFourBeamedEighths(float[] xs, float[] ys, color col) {
  float beamY1 = ys[0] - 28;
  float beamY2 = ys[3] - 28;

  for (int i = 0; i < 4; i++) {
    drawNoteHead(xs[i], ys[i], true, col);
    float stemTop = map(i, 0, 3, beamY1, beamY2);
    stroke(col);
    strokeWeight(1.4);
    line(xs[i] + 4.5, ys[i], xs[i] + 4.5, stemTop);
  }
  strokeWeight(3.2);
  line(xs[0] + 4.5, beamY1, xs[3] + 4.5, beamY2);
}

void drawBassChord(float x, float yBot, float[] steps, boolean offsetTopNote, color col, float gap) {
  float minY = 99999;
  float maxY = -99999;
  for (int i = 0; i < steps.length; i++) {
    float ny = yBot + steps[i] * gap;
    float nx = (offsetTopNote && i == 0) ? x - 9 : x;
    drawNoteHead(nx, ny, false, col);
    if (ny < minY) minY = ny;
    if (ny > maxY) maxY = ny;
  }
  stroke(col);
  strokeWeight(1.4);
  line(x - 4.5, minY, x - 4.5, maxY + 24);
}

void drawSlur(float x1, float y1, float x2, float y2, float depth, color col) {
  noFill();
  stroke(col);
  strokeWeight(1.3);
  float midX = (x1 + x2) / 2.0;
  float midY = max(y1, y2) + depth;
  bezier(x1, y1, midX - 6, midY, midX + 6, midY, x2, y2);
}

void drawEighthRest(float x, float y) {
  fill(255);
  noStroke();
  ellipse(x - 2, y - 3, 4.5, 4.5);
  noFill();
  stroke(255);
  strokeWeight(1.5);
  bezier(x - 2, y - 3, x + 2, y - 1, x + 4, y - 4, x + 5, y - 5);
  line(x + 5, y - 5, x + 1, y + 10);
}

void drawQuarterRest(float x, float y) {
  noFill();
  stroke(255);
  strokeWeight(1.8);
  beginShape();
  vertex(x - 2, y - 10);
  vertex(x + 3, y - 4);
  vertex(x - 3, y + 1);
  vertex(x + 3, y + 7);
  bezierVertex(x - 2, y + 8, x - 3, y + 12, x + 2, y + 14);
  endShape();
}
