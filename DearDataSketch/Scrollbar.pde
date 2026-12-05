class Scrollbar {
  float scrollY = 0;
  float totalHeight;
  boolean dragging = false;
  
  float barWidth = 14;
  float margin = 8;

  //requires the total virtual height of the canvas
  Scrollbar(float totalHeight) {
    this.totalHeight = totalHeight;
  }

  //renders scroll bar
  void display() {
    float trackX = width - barWidth - margin;
    float trackY = margin;
    float trackHeight = height - (margin * 2);
    float maxScroll = totalHeight - height;
    
    float thumbHeight = (height / totalHeight) * trackHeight;
    float thumbY = map(scrollY, 0, maxScroll, trackY, trackY + trackHeight - thumbHeight);
    
    noStroke();
    
    //medium-dark coloured semi-transparent track
    fill(70, 180);
    rect(trackX, trackY, barWidth, trackHeight, barWidth / 2);
    
    //light grey pill-shaped handle (easier to see over ASCII image)
    if (dragging || mouseX > width - (barWidth + margin * 2)) {
      fill(245);
    } else {
      fill(210);
    }
    rect(trackX, thumbY, barWidth, thumbHeight, barWidth / 2);
  }

  //updates scrollY on mouse
  void handleWheel(MouseEvent event) {
    scrollY += event.getCount() * 30;
    scrollY = constrain(scrollY, 0, totalHeight - height);
  }

  //checks if user clicked on the scrollbar
  void handlePress() {
    if (mouseX > width - (barWidth + margin * 2)) {
      dragging = true;
    }
  }

  //moves the handle while dragging
  void handleDrag() {
    if (dragging) {
      float trackHeight = height - (margin * 2);
      float maxScroll = totalHeight - height;
      float thumbHeight = (height / totalHeight) * trackHeight;
      
      scrollY = map(mouseY - margin - thumbHeight / 2, 0, trackHeight - thumbHeight, 0, maxScroll);
      scrollY = constrain(scrollY, 0, maxScroll);
    }
  }

  //releases the drag
  void handleRelease() {
    dragging = false;
  }
}
