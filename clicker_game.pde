void drawPause() {
  background(40);

  // Still draw the frozen target
  drawFace(tx, ty, targetSize);

  // Dim overlay
  fill(0, 0, 0, 150);
  rect(0, 0, width, height);

  fill(255, 220, 0);
  textSize(52);
  textAlign(CENTER);
  text("PAUSED", width/2, height/2 - 20);

  // Resume button
  fill(50, 200, 100);
  noStroke();
  rect(width/2 - 70, height/2 + 20, 140, 50, 8);
  fill(255);
  textSize(22);
  text("RESUME", width/2, height/2 + 52);
}

void pauseClick() {
  if (mouseX > width/2 - 70 && mouseX < width/2 + 70 &&
      mouseY > height/2 + 20 && mouseY < height/2 + 70) {
    mode = 1;
  }
}
