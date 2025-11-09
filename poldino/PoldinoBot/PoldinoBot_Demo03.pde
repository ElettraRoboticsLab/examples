/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 2020-03-30
Description: PoldinoBot Demo03 Program - Line follower
Sensors on pins RD6 & RD7
For PoldinoBot rev 3.0, 3.1, 4.0 Need optional line sensors
-----------------------------------------------------*/

//-----------------------------------------------------
// DEFINIZIONE DEI PIN
//-----------------------------------------------------

#define PIN_A0 13  // RA0 (disponibile)
#define PIN_A1 14  // RA1 (disponibile)
#define PIN_A2 15  // RA2 (disponibile)
#define PIN_A3 16  // RA3 (disponibile)
// #define USERLED  29 //RA4 (LED giallo della scheda Poldino_Board)
#define PIN_A5 17  // RA5 (disponibile)

// #define I2C_SDA  0 //RB0 (I2C SDA della scheda Poldino_Board)
// #define I2C_SCL   1 //RB1 (I2C SCL della scheda Poldino_Board)
#define PIN_B2 2   // RB2 (disponibile)
#define PIN_B3 3   // RB3 (disponibile)
#define A1_MOTA 4  // RB4 (Comando MotoreA1 della scheda Poldino_Board)
#define A2_MOTA 5  // RB5 (Comando MotoreA2 della scheda Poldino_Board)
#define B1_MOTB 6  // RB6 (Comando MotoreB1 della scheda Poldino_Board)
#define B2_MOTB 7  // RB7 (Comando MotoreB2 della scheda Poldino_Board)

#define PIN_C0 10  // RC0 (disponibile)
// #define PWM_2  11 //RC1 (PWM2 della scheda Poldino_Board)
// #define PWM_1  12 //RC2 (PWM1 della scheda Poldino_Board)
// #define TX  8 //RC6 (Seriale TX della scheda Poldino_Board)
// #define RX  9 //RC7 (Seriale RX della scheda Poldino_Board)

#define PUSH 21        // RD0 (Pulsante AUX della scheda Poldino_Board)
#define PIN_D1 22      // RD1 (disponibile)
#define PIN_D2 23      // RD2 (disponibile)
#define PIN_D3 24      // RD3 (disponibile)
#define PIN_D4 25      // RD4 (disponibile)
#define PIN_D5 26      // RD5 (disponibile)
#define S_linea_DX 27  // RD6 (sensore di linea DX)
#define S_linea_SX 28  // RD7 (sensore di linea SX)

#define PIN_E0 18  // RE0 (disponibile)
#define PIN_E1 19  // RE1 (disponibile)
#define PIN_E2 20  // RE2 (disponibile)

//----
#define BIANCO 1
#define NERO 0

//-----------------------------------------------------
// DICHIARAZIONE VARIABILI
//-----------------------------------------------------

int sensdx = HIGH;
int senssx = HIGH;
int push_val = HIGH;
int i;

//-----------------------------------------------------
// SETUP
//-----------------------------------------------------
void setup() {
  // I/O Settings
  pinMode(USERLED, OUTPUT);
  pinMode(A1_MOTA, OUTPUT);
  pinMode(A2_MOTA, OUTPUT);
  pinMode(B1_MOTB, OUTPUT);
  pinMode(B2_MOTB, OUTPUT);
  pinMode(S_linea_DX, INPUT);
  pinMode(S_linea_SX, INPUT);
  pinMode(PUSH, INPUT);

  m_fermo();
  for (i = 0; i < 2; i++) {
    digitalWrite(USERLED, LOW);
    delay(300);
    digitalWrite(USERLED, HIGH);
    delay(300);
  }

  digitalWrite(USERLED, LOW);
  // m_avanti();

  PWM.setFrequency(3000);       // 3KHz
  PWM.setDutyCycle(CCP1, 450);  // DX
  PWM.setDutyCycle(CCP2, 450);  // SX

}  // end void setup

//-----------------------------------------------------
// LOOP
//-----------------------------------------------------

void loop() {
  while (push_val == HIGH) {
    push_val = digitalRead(PUSH);
  }

  digitalWrite(USERLED, HIGH);

  while (true) {
    sensdx = digitalRead(S_linea_DX);
    senssx = digitalRead(S_linea_SX);

    if ((sensdx == BIANCO && senssx == BIANCO) || (sensdx == NERO && senssx == NERO))
      m_avanti();

    if (sensdx == NERO && senssx == BIANCO)
      m_gira_dx();
    if (sensdx == BIANCO && senssx == NERO)
      m_gira_sx();
  }  // end while
}  // end void loop

//-----------------------------------------------------
// SUBROUTINE
//-----------------------------------------------------

void m_fermo() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, LOW);
}

void m_avanti() {
  digitalWrite(A1_MOTA, HIGH);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, HIGH);
  digitalWrite(B2_MOTB, LOW);
}

void m_indietro() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, HIGH);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, HIGH);
}

void m_ruota_sx() {
  digitalWrite(A1_MOTA, HIGH);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, HIGH);
}

void m_ruota_dx() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, HIGH);
  digitalWrite(B1_MOTB, HIGH);
  digitalWrite(B2_MOTB, LOW);
}

void m_gira_sx() {
  digitalWrite(A1_MOTA, HIGH);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, LOW);
}

void m_gira_dx() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, HIGH);
  digitalWrite(B2_MOTB, LOW);
}

void m_gira_sx_ind() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, LOW);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, HIGH);
}

void m_gira_dx_ind() {
  digitalWrite(A1_MOTA, LOW);
  digitalWrite(A2_MOTA, HIGH);
  digitalWrite(B1_MOTB, LOW);
  digitalWrite(B2_MOTB, LOW);
}

//-----------------------------------------------------
//-----------------------------------------------------