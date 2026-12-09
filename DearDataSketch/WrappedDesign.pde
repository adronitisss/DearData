  //design features

void drawWrappedBackdrop(float startY) {
  //subtle indigo gradient for section 3 
  noStroke();
  for (int y = 0; y < 800; y += 2) {
    float t = y / 800.0;
    fill(lerpColor(color(24, 20, 44), color(10, 9, 18), t));
    rect(0, startY + y, width, 2);
  }
}

void drawSectionDivider(float y) {
  stroke(255, 45);
  strokeWeight(1);
  line(65, y, width - 65, y);
}

void drawWrappedHeader(float startY, String title, String subtitle) {
  fill(255);
  noStroke();
  textAlign(CENTER, CENTER);
  textSize(28);
  text(title, width / 2.0, startY + 55);

  fill(180);
  textSize(13);
  text(subtitle, width / 2.0, startY + 84);
}

void drawFramedWrappedCard(PImage img, float x, float y, float w, float h, String badgeLabel, color accentCol, String missingName) {
  //rank badge
  noStroke();
  fill(accentCol);
  textAlign(CENTER, CENTER);
  textSize(17);
  text(badgeLabel, x + w / 2.0, y - 14);

  //drop shadow behind card
  fill(0, 140);
  rect(x + 5, y + 7, w, h, 14);

  //card image placeholder
  if (img != null) {
    imageMode(CORNER);
    image(img, x, y, w, h);
  } else {
    fill(25);
    stroke(255, 80);
    rect(x, y, w, h, 12);
    fill(200);
    noStroke();
    textAlign(CENTER, CENTER);
    textSize(12);
    text("Add " + missingName + "\nto your data folder", x + w / 2.0, y + h / 2.0);
  }

  //accent border
  noFill();
  stroke(accentCol, 110);
  strokeWeight(1.5);
  rect(x, y, w, h, 12);
}

//proportional bar and tables
void drawProjectionPanel(float panelY, int mins2025, int samplePlays, float sampleMins, int projected2026, int actual2026, float dropPercent) {
  float margin = 65;
  float totalW = width - margin * 2;
  float gap = 16;
  float cardW = (totalW - gap * 2) / 3.0;
  float cardH = 148;

  //section labels
  noStroke();
  fill(175);
  textAlign(LEFT, CENTER);
  textSize(14.2);
  text("TAME IMPALA LISTENING PROJECTION  •  10-DAY SAMPLE × 33.7 (JAN 1 – DEC 3, 2026)", margin, panelY - 14);

  //card 1 - baseline stat
  drawStatCard(
    margin, panelY, cardW, cardH,
    "2025 ACTUAL",
    nfc(mins2025) + " mins",
    "~111 mins / day",
    "Last year's baseline",
    color(140, 165, 220)
  );

  //card 2 - projected stats for 2026
  drawStatCard(
    margin + cardW + gap, panelY, cardW, cardH,
    "2026 PROJECTED",
    nfc(projected2026) + " mins",
    samplePlays + " plays (" + nf(sampleMins, 0, 1) + "m) × 33.7",
    nf(dropPercent, 0, 1) + "% vs. 2025",
    color(215, 110, 235)
  );

  //card 3 - actual spotify stats 2026
  drawStatCard(
    margin + (cardW + gap) * 2, panelY, cardW, cardH,
    "2026 WRAPPED",
    nfc(actual2026) + " mins",
    "#3 Artist (Top 6% fan)",
    "Sample ran ~2.1× higher",
    color(244, 196, 92)
  );
}

void drawStatCard(float x, float y, float w, float h, String tag, String bigNum, String detail1, String detail2, color accent) {
  //card bg
  fill(22, 20, 38, 225);
  stroke(accent, 95);
  strokeWeight(1.2);
  rect(x, y, w, h, 12);

  //top accent bar
  noStroke();
  fill(accent);
  rect(x + 14, y + 12, 28, 3, 2);

  //label
  fill(accent);
  textAlign(LEFT, TOP);
  textSize(12);
  text(tag, x + 14, y + 22);

  //primary num
  fill(255);
  textSize(24);
  text(bigNum, x + 14, y + 42);

  //supporting lines
  fill(200);
  textSize(13);
  text(detail1, x + 14, y + 82);

  fill(145);
  textSize(13);
  text(detail2, x + 14, y + 104);
}

void drawSheetMusicBackdrop(float startY) {
  //same indigo gradient to continue in section 2
  noStroke();
  for (int y = 0; y < 800; y += 2) {
    float t = y / 800.0;
    fill(lerpColor(color(8, 7, 15), color(24, 20, 44), t));
    rect(0, startY + y, width, 2);
  }
}
