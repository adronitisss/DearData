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
  textSize(26);
  text(title, width / 2.0, startY + 55);

  fill(180);
  textSize(12);
  text(subtitle, width / 2.0, startY + 84);
}

void drawFramedWrappedCard(PImage img, float x, float y, float w, float h, String badgeLabel, color accentCol, String missingName) {
  //rank badge
  noStroke();
  fill(accentCol);
  textAlign(CENTER, CENTER);
  textSize(12);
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
