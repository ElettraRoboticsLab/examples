/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 03/10/2019
Description: Servo motor
BOARD: Elettrino, ElettrinoPlus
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
#define SERVO 13

#include <Servo.h>

Servo myservo;  // crea un oggetto servo per controllare un servo
// sulla maggior parte delle schede possono essere creati dodici oggetti servo

int pos = 0;  // variabile per memorizzare la posizione del servo

void setup() {
  myservo.attach(SERVO);  // collega il servo al pin 9 all'oggetto servo
}

void loop() {
  for (pos = 0; pos <= 180; pos += 1) {  // va da 0 gradi a 180 gradi
    // a passi di 1 grado
    myservo.write(pos);  // indica al servo di andare alla posizione nella variabile 'pos'
    delay(15);           // attende 15 ms affinché il servo raggiunga la posizione
  }
  for (pos = 180; pos >= 0; pos -= 1) {  // va da 180 gradi a 0 gradi
    myservo.write(pos);                  // indica al servo di andare alla posizione nella variabile 'pos'
    delay(15);                           // attende 15 ms affinché il servo raggiunga la posizione
  }
}
