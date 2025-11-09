/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 2020-03-30
Description: PoldinoTankmini Demo03 Program - obstacle avoidance with SRF_05
Sensors on pins RD1 & RD2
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

#define PUSH 21  // RD0 (Pulsante AUX della scheda Poldino_Board)
// #define triggerPort  22 //RD1 (SRF_05 TRIGGER)
// #define echoPort  23 //RD2 (SRF_05 ECHO)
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

int push_val = HIGH;
int i;
const int triggerPort = 22;
const int echoPort = 23;
long durata;
long distanza;
long distanza_SX;
long distanza_DX;

//-----------------------------------------------------
// SETUP
//-----------------------------------------------------

void setup() {
  pinMode(USERLED, OUTPUT);
  pinMode(A1_MOTA, OUTPUT);
  pinMode(A2_MOTA, OUTPUT);
  pinMode(B1_MOTB, OUTPUT);
  pinMode(B2_MOTB, OUTPUT);
  pinMode(triggerPort, OUTPUT);
  pinMode(echoPort, INPUT);
  pinMode(PUSH, INPUT);

  m_fermo();
  for (i = 0; i < 3; i++) {
    digitalWrite(USERLED, LOW);
    delay(300);
    digitalWrite(USERLED, HIGH);
    delay(300);
  }
  digitalWrite(USERLED, LOW);
  // m_avanti();

  PWM.setFrequency(3000);       // 3KHz
  PWM.setDutyCycle(CCP1, 370);  // DX
  PWM.setDutyCycle(CCP2, 370);  // SX

}  // end void setup

//-----------------------------------------------------
// LOOP
//-----------------------------------------------------

void loop() {
  while (push_val == HIGH) {
    push_val = digitalRead(PUSH);
  }

  digitalWrite(USERLED, HIGH);
  m_avanti();

  while (true) {
    delay(100);
    leggi_ultra();

    if (distanza < 15) {
      digitalWrite(USERLED, HIGH);
      leggi_ultra();

      if (distanza < 15) {
        m_fermo();
        delay(100);
        m_indietro();
        delay(500);
        m_fermo();
        delay(100);

        m_ruota_dx();
        delay(500);
        m_fermo();
        delay(100);
        leggi_ultra();
        distanza_DX = distanza;

        m_ruota_sx();
        delay(1000);
        m_fermo();
        delay(100);
        leggi_ultra();
        distanza_SX = distanza;

        if (distanza_SX < 35 && distanza_DX < 35) {
          m_ruota_sx();
          delay(500);
          m_avanti();
        }

        else {
          if (distanza_SX < distanza_DX) {
            m_ruota_dx();
            delay(1000);
            m_avanti();
          } else {
            m_avanti();
          }
        }  // if else
      } else {
        digitalWrite(USERLED, LOW);
        m_avanti();
      }  // if else

    }  // end if(distanza < 10)

    else {
      digitalWrite(USERLED, LOW);
      m_avanti();
    }  // if else

  }  // end while
}  // end void loop

//-----------------------------------------------------
// SUBROUTINE
//-----------------------------------------------------

void leggi_ultra() {
  // porta bassa l'uscita del trigger
  digitalWrite(triggerPort, LOW);
  delayMicroseconds(2);
  // invia un impulso di 10microsec su trigger
  digitalWrite(triggerPort, HIGH);
  delayMicroseconds(10);
  digitalWrite(triggerPort, LOW);

  durata = pulseIn(echoPort, HIGH, 10000);
  distanza = durata / 29 / 2;
}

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