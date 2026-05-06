void drawFace(float x, float y, float sz) {
  drawFace(x, y, sz, selectedSkin);
}

void drawFace(float x, float y, float sz, int skin) {
  float r = sz / 2;

  // Face circle
  fill(255, 248, 220);
  stroke(30);
  strokeWeight(2.5);
  ellipse(x, y, sz, sz);
  noStroke();

  if (skin == 0) { // Me Gusta
    // Eyes
    fill(255); stroke(30); strokeWeight(1.5);
    ellipse(x - sz*0.14, y - sz*0.08, sz*0.22, sz*0.16);
    ellipse(x + sz*0.14, y - sz*0.08, sz*0.22, sz*0.16);
    fill(30); noStroke();
    ellipse(x - sz*0.14, y - sz*0.07, sz*0.10, sz*0.10);
    ellipse(x + sz*0.14, y - sz*0.07, sz*0.10, sz*0.10);
    // Brows
    stroke(30); strokeWeight(2); noFill();
    arc(x - sz*0.14, y - sz*0.22, sz*0.22, sz*0.12, PI+0.3, TWO_PI-0.3);
    arc(x + sz*0.14, y - sz*0.22, sz*0.22, sz*0.12, PI+0.3, TWO_PI-0.3);
    // Smile
    arc(x, y + sz*0.05, sz*0.4, sz*0.25, 0.2, PI-0.2);

  } else if (skin == 1) { // Troll
    fill(255); stroke(30); strokeWeight(1.5);
    ellipse(x - sz*0.15, y - sz*0.08, sz*0.25, sz*0.20);
    ellipse(x + sz*0.15, y - sz*0.08, sz*0.25, sz*0.20);
    fill(30); noStroke();
    ellipse(x - sz*0.17, y - sz*0.07, sz*0.12, sz*0.12);
    ellipse(x + sz*0.17, y - sz*0.07, sz*0.12, sz*0.12);
    // Evil brows
    stroke(30); strokeWeight(2.5); noFill();
    line(x - sz*0.30, y - sz*0.22, x - sz*0.05, y - sz*0.14);
    line(x + sz*0.05, y - sz*0.14, x + sz*0.30, y - sz*0.22);
    // Big grin
    noStroke(); fill(30);
    arc(x, y + sz*0.1, sz*0.55, sz*0.35, 0, PI);

  } else { // Rage
    fill(255); stroke(30); strokeWeight(1.5);
    ellipse(x - sz*0.14, y - sz*0.06, sz*0.22, sz*0.18);
    ellipse(x + sz*0.14, y - sz*0.06, sz*0.22, sz*0.18);
    fill(30); noStroke();
    ellipse(x - sz*0.14, y - sz*0.06, sz*0.10, sz*0.10);
    ellipse(x + sz*0.14, y - sz*0.06, sz*0.10, sz*0.10);
    // Angry brows — slant inward
    stroke(30); strokeWeight(3);
    line(x - sz*0.28, y - sz*0.20, x - sz*0.05, y - sz*0.14);
    line(x + sz*0.05, y - sz*0.14, x + sz*0.28, y - sz*0.20);
    // Open scream mouth
    noStroke(); fill(40);
    ellipse(x, y + sz*0.18, sz*0.30, sz*0.22);
    fill(255);
    rect(x - sz*0.12, y + sz*0.10, sz*0.08, sz*0.10);
    rect(x - sz*0.04, y + sz*0.10, sz*0.08, sz*0.10);
    rect(x + sz*0.04, y + sz*0.10, sz*0.08, sz*0.10);
  }
  noStroke();
}
