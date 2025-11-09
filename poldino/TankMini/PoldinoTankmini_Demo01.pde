/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 2020-03-30
Description: PoldinoTankmini Demo01 Program - obstacle avoidance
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
#define S_prossimita_DX 2  // RB2 (sensore di prossimità DX)
#define S_prossimita_SX 3  // RB3 (sensore di prossimità SX)
#define A1_MOTA 4          // RB4 (Comando MotoreA1 della scheda Poldino_Board)
#define A2_MOTA 5          // RB5 (Comando MotoreA2 della scheda Poldino_Board)
#define B1_MOTB 6          // RB6 (Comando MotoreB1 della scheda Poldino_Board)
#define B2_MOTB 7          // RB7 (Comando MotoreB2 della scheda Poldino_Board)

#define PIN_C0 10  // RC0 (disponibile)
// #define PWM_2  11 //RC1 (PWM2 della scheda Poldino_Board)
// #define PWM_1  12 //RC2 (PWM1 della scheda Poldino_Board)
// #define TX  8 //RC6 (Seriale TX della scheda Poldino_Board)
// #define RX  9 //RC7 (Seriale RX della scheda Poldino_Board)

#define PUSH 21    // RD0 (Pulsante AUX della scheda Poldino_Board)
#define PIN_D1 22  // RD1 (disponibile)
#define PIN_D2 23  // RD2 (disponibile)
#define PIN_D3 24  // RD3 (disponibile)
#define PIN_D4 25  // RD4 (disponibile)
#define PIN_D5 26  // RD5 (disponibile)
#define PIN_D6 27  // RD6 (disponibile)
#define PIN_D7 28  // RD7 (disponibile)

#define PIN_E0 18  // RE0 (disponibile)
#define PIN_E1 19  // RE1 (disponibile)
#define PIN_E2 20  // RE2 (disponibile)

//-----------------------------------------------------
// DICHIARAZIONE VARIABILI
//-----------------------------------------------------

int sensdx = HIGH;
int senssx = HIGH;
int push_val = HIGH;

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
  pinMode(S_prossimita_DX, INPUT);
  pinMode(S_prossimita_SX, INPUT);
  pinMode(PUSH, INPUT);

  digitalWrite(USERLED, LOW);
  m_fermo();
  delay(1000);
  //    m_avanti();

  PWM.setFrequency(3000);       // 3KHz
  PWM.setDutyCycle(CCP1, 950);  // DX
  PWM.setDutyCycle(CCP2, 950);  // SX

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
    sensdx = digitalRead(S_prossimita_DX);
    senssx = digitalRead(S_prossimita_SX);

    if (sensdx == HIGH && senssx == HIGH) {
      m_avanti();
    }

    if (sensdx == HIGH && senssx == LOW)  // attivo sinistro, vado a dx
    {
      m_fermo();
      delay(100);
      m_indietro();
      delay(400);
      m_fermo();
      delay(100);
      m_ruota_dx();
      delay(400);
      m_avanti();
    }

    if (sensdx == LOW)  // attivo DESTRO, vado a Sx
    {
      m_fermo();
      delay(100);
      m_indietro();
      delay(400);
      m_fermo();
      delay(100);
      m_ruota_sx();
      delay(400);
      m_avanti();
    }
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