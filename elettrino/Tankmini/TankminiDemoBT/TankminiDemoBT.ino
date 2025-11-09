/*-----------------------------------------------------
Author: ELETTRA ROBOTICS LAB
Date: 05/10/2025
Description: Elettrino DemoBT
NB Lasciare i pin 0 ed 1 liberi quando si usa il modulo BT
Collegare i sensori come nella definizione dei pin
Per avviare premere AUX quanto il LED USER (RUN) si accende
Il LED_USER è comandato dall'app
ROBOT: PoldinoTankmini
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
#define S_SX 2      // sensore SX
#define S_DX 3      // sensore DX
// #define SEL   2  // selettore
// #define LIN_SX    4   // sensoreLine  SX
// #define LIN_DX   1   // sensore Linea DX pin 12 nelle versioni precedenti
#define LED_AUX 12  // LED Ausiliario
#define PUSH 7      // PULSANTE
#define USERLED 13

#define BIANCO 1
#define NERO 0

#define TX 1
#define RX 0

//-----------------------------------------------------
// DICHIARAZIONE VARIABILI
//-----------------------------------------------------
int senssx, sensdx, push_val = HIGH;
char dato;
boolean stato_nos = true;
boolean stato_led = false;

//-----------------------------------------------------
// SETUP
//-----------------------------------------------------
void setup() {
  Serial1.begin(9600);

  // I/O Settings
  pinMode(USERLED, OUTPUT);
  pinMode(PWM_MOTA, OUTPUT);
  pinMode(PWM_MOTB, OUTPUT);
  pinMode(M_B1, OUTPUT);
  pinMode(M_B2, OUTPUT);
  pinMode(M_A1, OUTPUT);
  pinMode(M_A2, OUTPUT);
  pinMode(S_DX, INPUT);
  pinMode(S_SX, INPUT);
  // pinMode(LIN_DX,INPUT);
  // pinMode(LIN_SX, INPUT);
  pinMode(LED_AUX, OUTPUT);
  pinMode(PUSH, INPUT);

  digitalWrite(USERLED, HIGH);
  m_fermo();
  delay(1000);
  //    m_avanti();
  digitalWrite(LED_AUX, HIGH);  // accendo LED AUX nella DemoBT
  analogWrite(PWM_MOTA, 160);
  analogWrite(PWM_MOTB, 160);
}

//-----------------------------------------------------
// LOOP
//-----------------------------------------------------
void loop() {
  while (push_val == HIGH) {
    push_val = digitalRead(PUSH);
  }
  digitalWrite(USERLED, LOW);
  digitalWrite(LED_AUX, LOW);
  while (true) {
    if (Serial1.available()) {
      dato = Serial1.read();

      if (dato == 'L') {
        stato_led = !stato_led;
        digitalWrite(LED_AUX, stato_led);
      }

      if (dato == 'Y') {
        digitalWrite(USERLED, LOW);
        m_avanti();
        delay(100);
        digitalWrite(USERLED, HIGH);
      }

      if (dato == 'y') {
        digitalWrite(USERLED, LOW);
        m_fermo();
        delay(100);
        digitalWrite(USERLED, HIGH);
      }

      if (dato == 'W') {
        digitalWrite(USERLED, LOW);
        m_indietro();
        delay(100);
        digitalWrite(USERLED, HIGH);
      }

      if (dato == 'B') {
        digitalWrite(USERLED, LOW);
        digitalWrite(LED_AUX, HIGH);
        m_NOS();
        delay(100);
        digitalWrite(USERLED, HIGH);
        digitalWrite(LED_AUX, LOW);
      }

      if (dato == 'V') {
        digitalWrite(USERLED, LOW);
        m_ruota_dx();
        delay(100);
        digitalWrite(USERLED, HIGH);
        ;
      }

      if (dato == 'U') {
        digitalWrite(USERLED, LOW);
        m_ruota_sx();
        delay(100);
        digitalWrite(USERLED, HIGH);
      }
    }  // end if serial.available
  }  // end while
}  // end void loop

//-----------------------------------------------------
// FUNZIONI
//-----------------------------------------------------

void m_NOS() {
  stato_nos = !stato_nos;
  if (stato_nos == true) {
    analogWrite(PWM_MOTA, 150);
    analogWrite(PWM_MOTB, 150);
    digitalWrite(LED_AUX, HIGH);
  } else {
    analogWrite(PWM_MOTA, 120);
    analogWrite(PWM_MOTA, 120);
    digitalWrite(LED_AUX, LOW);
  }
}

void m_fermo() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, LOW);
}

void m_avanti() {
  digitalWrite(PB4, HIGH);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, HIGH);
  digitalWrite(PB7, LOW);
}

void m_indietro() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, HIGH);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, HIGH);
}

void m_ruota_sx() {
  digitalWrite(PB4, HIGH);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, HIGH);
}

void m_ruota_dx() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, HIGH);
  digitalWrite(PB6, HIGH);
  digitalWrite(PB7, LOW);
}

void m_gira_sx() {
  digitalWrite(PB4, HIGH);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, LOW);
}

void m_gira_dx() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, HIGH);
  digitalWrite(PB7, LOW);
}

void m_gira_sx_ind() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, LOW);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, HIGH);
}

void m_gira_dx_ind() {
  digitalWrite(PB4, LOW);
  digitalWrite(PB5, HIGH);
  digitalWrite(PB6, LOW);
  digitalWrite(PB7, LOW);
}
