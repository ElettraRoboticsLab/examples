/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 03/10/2019
Description: Buzzer Program
BOARD: ElettrinoPlus
-----------------------------------------------------*/

// Pin Definitions
#define PWM_MOTA 6  // PWM2
#define PWM_MOTB 5  // PWM1
#define M_B1 10     // PB6 MotB-Mot2-MotSx Avanti
#define M_B2 11     // PB7 MotB-Mot2-MotSx Indietro
#define M_A1 8      // PB4 MotA-Mot1-MotDx Avanti
#define M_A2 9      // M_A2 MotA-Mot1-MotDx Indietro
#define S_SX 2      // (RB3) sensore SX
#define S_DX 3      // (RB2) sensore DX
// #define SEL   2  // (RE0) selettore
// #define LIN_SX    4   // (RD3) sensoreLine  SX
#define LIN_DX 12  // (RD4) sensore Linea DX
#define PUSH 7     // (RD0) PULSANTE
#define USERLED 13
#define BUZZER 4
#define LEDAUX 12

int val;

void setup() {
  pinMode(BUZZER, OUTPUT);
}

void loop() {
  tone(BUZZER, 1000);
  delay(1000);
  tone(BUZZER, 800);
  delay(1000);
}
