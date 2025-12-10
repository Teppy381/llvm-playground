#include "sim.h"

#define USED_DELAY_MS 50

#define COLOR_WHITE 0xFFFFFFFF
#define COLOR_BLACK 0xFF000000
#define COLOR_PILE 0xFFAAAAFF

#define WIDTH 800
#define HEIGHT 600
#define SNOWFLAKES 300

int X[SNOWFLAKES];
int Y[SNOWFLAKES];
int Speed[SNOWFLAKES];
int pile[WIDTH];

int IsRunning = 1;

void initSnow() {
  for (int i = 0; i < SNOWFLAKES; i++) {
    X[i] = simRand() % WIDTH;
    Y[i] = simRand() % HEIGHT;
    Speed[i] = 1 + (simRand() % 3);
  }
}

void updateSnow() {
  for (int y = 0; y < HEIGHT; y++) {
    for (int x = 0; x < WIDTH; x++) {
      simPutPixel(x, y, COLOR_BLACK);
    }
  }

  for (int i = 0; i < SNOWFLAKES; i++) {
    Y[i] += Speed[i];
    X[i] += (simRand() % 3) - 1;

    if (X[i] < 0)
      X[i] = 0;
    if (X[i] >= WIDTH)
      X[i] = (WIDTH - 1);

    int x = X[i];
    int y = Y[i];

    if (y >= HEIGHT - pile[x]) {
      if (pile[x] < 10) {
        pile[x]++;
      }
      X[i] = simRand() % WIDTH;
      Y[i] = 0;
      Speed[i] = 1 + simRand() % 3;
    } else {
      simPutPixel(x, y, COLOR_WHITE);
    }
  }

  for (int x = 0; x < WIDTH; x++) {
    for (int y = 0; y < pile[x]; y++) {
      simPutPixel(x, HEIGHT - 1 - y, COLOR_PILE);
    }
  }

  simFlush();
}

void app() {
  initSnow();
  while (!hasQuitSignal()) {
    updateSnow();
    simFlush();
    simDelay(USED_DELAY_MS);
  }
}
