/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 4/10/2025
Description: Elettrino Demo01 Evitaostacoli
Collegare i sensori come nella definizione dei pin
Per avviare premere AUX quanto il LED USER (RUN) si accende
Il LED_USER si accende quando uno dei sensori è attivo
ROBOT: PoldinoBot
-----------------------------------------------------*/

//-----------------------------------------------------
// DEFINIZIONE DEI PIN
//-----------------------------------------------------
#define PWM_MOTA 6  // PWM2
#define PWM_MOTB 5  // PWM1
#define M_B1 10     // PB6 MotB-Mot2-MotSx Avanti
#define M_B2 11     // PB7 MotB-Mot2-MotSx Indietro
#define M_A1 8      // PB4 MotA-Mot1-MotDx Avanti
#define M_A2 9      // M_A2 MotA-Mot1-MotDx Indietro
#define S_SX 2      // sensore distanza SX
#define S_DX 3      // sensore distanza DX
#define LIN_SX 4    // sensore Linea  SX
#define LIN_DX 1    // sensore Linea DX pin 12 nelle versioni precedenti
#define LED_AUX 12  // LED Ausiliario
#define PUSH 7      // PULSANTE
#define USERLED 13  // LED User (RUN)

#define BIANCO 1
#define NERO 0

//-----------------------------------------------------
// DICHIARAZIONE VARIABILI
//-----------------------------------------------------

int senssx, sensdx, push_val = HIGH;

//-----------------------------------------------------
// SETUP
//-----------------------------------------------------
void setup() {
  // I/O Settings
  pinMode(LED_AUX, OUTPUT);
  pinMode(USERLED, OUTPUT);
  pinMode(PWM_MOTA, OUTPUT);
  pinMode(PWM_MOTB, OUTPUT);
  pinMode(M_B1, OUTPUT);
  pinMode(M_B2, OUTPUT);
  pinMode(M_A1, OUTPUT);
  pinMode(M_A2, OUTPUT);
  pinMode(S_DX, INPUT);
  pinMode(S_SX, INPUT);
  pinMode(LIN_DX, INPUT);
  pinMode(LIN_SX, INPUT);
  pinMode(PUSH, INPUT);

  digitalWrite(USERLED, HIGH);
  m_fermo();

  // Impostazione della velocità dei motori
  analogWrite(PWM_MOTA, 140);
  analogWrite(PWM_MOTB, 140);
}

//-----------------------------------------------------
// LOOP
//-----------------------------------------------------

void loop() {
  while (push_val == HIGH) {
    push_val = digitalRead(PUSH);
  }

  digitalWrite(USERLED, LOW);

  while (true) {
    // EVITAOSTACOLI
    sensdx = digitalRead(S_DX);
    senssx = digitalRead(S_SX);

    if (sensdx == LOW || senssx == LOW)  // se uno dei due sensori di ostacolo è attivo, accendo LED_AUX
      digitalWrite(LED_AUX, HIGH);
    else
      digitalWrite(LED_AUX, LOW);

    if (sensdx == HIGH && senssx == HIGH) {
      m_avanti();
    }

    if (sensdx == HIGH && senssx == LOW) {  // attivo sinistro, vado a dx
      m_fermo();
      delay(100);
      m_indietro();
      delay(500);
      m_fermo();
      delay(100);
      m_ruota_dx();
      delay(500);
      m_avanti();
    }

    if (sensdx == LOW) {  // attivo DESTRO, vado a Sx
      m_fermo();
      delay(100);
      m_indietro();
      delay(500);
      m_fermo();
      delay(100);
      m_ruota_sx();
      delay(500);
      m_avanti();
    }

  }  // ciclo

}  // main

//-----------------------------------------------------
// FUNZIONI
//-----------------------------------------------------

void m_fermo() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, LOW);
}

void m_avanti() {
  digitalWrite(M_A1, HIGH);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, HIGH);
  digitalWrite(M_B2, LOW);
}

void m_indietro() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, HIGH);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, HIGH);
}

void m_ruota_sx() {
  digitalWrite(M_A1, HIGH);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, HIGH);
}

void m_ruota_dx() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, HIGH);
  digitalWrite(M_B1, HIGH);
  digitalWrite(M_B2, LOW);
}

void m_gira_sx() {
  digitalWrite(M_A1, HIGH);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, LOW);
}

void m_gira_dx() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, HIGH);
  digitalWrite(M_B2, LOW);
}

void m_gira_sx_ind() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, LOW);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, HIGH);
}

void m_gira_dx_ind() {
  digitalWrite(M_A1, LOW);
  digitalWrite(M_A2, HIGH);
  digitalWrite(M_B1, LOW);
  digitalWrite(M_B2, LOW);
}
//-----------------------------------------------------
