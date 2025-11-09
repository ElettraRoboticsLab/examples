/*-----------------------------------------------------
Autore: ELETTRA ROBOTICS LAB
Data: 2020-03-30
Descrizione: PoldinoTank PLUS LCD - controllo LCD I2C 16x2 (PCF8574T)

VERIFICA CHE QUESTE RIGHE SIANO CORRETTE NELLA LIBRERIA lcdi2c.h (righe: 98,99,100 e 101)

#define LCD_BL	PCF8574_data.bits.bit3	// P0
#define LCD_RS	PCF8574_data.bits.bit0	// P1
#define LCD_RW	PCF8574_data.bits.bit1	// P2
#define LCD_EN	PCF8574_data.bits.bit2	// P3
--------------------------------------------------------------------------*/

//-----------------------------------------------------
// DEFINIZIONE DEI PIN
//-----------------------------------------------------

#define PIN_A0 13  // RA0 (disponibile)
#define PIN_A1 14  // RA1 (disponibile)
#define PIN_A2 15  // RA2 (disponibile)
#define PIN_A3 16  // RA3 (disponibile)
// #define USERLED  29 //RA4 (LED giallo della scheda Poldino_Board_Plus_Black)
#define PIN_A5 17  // RA5 (disponibile)

// #define I2C_SDA  0 //RB0 (I2C SDA della scheda Poldino_Board_Plus_Black)(LCD 16x2)
// #define I2C_SCL   1 //RB1 (I2C SCL della scheda Poldino_Board_Plus_Black)(LCD 16x2)
#define PIN_B2 2   // RB2 (disponibile)
#define PIN_B3 3   // RB3 (disponibile)
#define A1_MOTA 4  // RB4 (Comando MotoreA1 della scheda Poldino_Board_Plus_Black)
#define A2_MOTA 5  // RB5 (Comando MotoreA2 della scheda Poldino_Board_Plus_Black)
#define B1_MOTB 6  // RB6 (Comando MotoreB1 della scheda Poldino_Board_Plus_Black)
#define B2_MOTB 7  // RB7 (Comando MotoreB2 della scheda Poldino_Board_Plus_Black)

#define PIN_C0 10  // RC0 (disponibile)
// #define PWM_2  11 //RC1 (PWM2 della scheda Poldino_Board_Plus_Black)
// #define PWM_1  12 //RC2 (PWM1 della scheda Poldino_Board_Plus_Black)
// #define TX  8 //RC6 (Seriale TX della scheda Poldino_Board_Plus_Black)
// #define RX  9 //RC7 (Seriale RX della scheda Poldino_Board_Plus_Black)

#define PUSH 21    // RD0 (Pulsante AUX della scheda Poldino_Board_Plus_Black)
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

int push_val = HIGH;
u16 i = 0;

//-----------------------------------------------------
// SETUP
//-----------------------------------------------------

void setup() {
  lcdi2c.init(16, 2, 0x27);  // display is 2x16, ic2 indirizzo
  lcdi2c.backlight();        // retroilluminazione ON
  lcdi2c.clear();            // pulisci schermo
  lcdi2c.home();             // setta cursore a (0,0)
  lcdi2c.printf("      ERL       ");

}  // end void setup

//-----------------------------------------------------
// LOOP
//-----------------------------------------------------

void loop() {
  lcdi2c.setCursor(0, 1);
  lcdi2c.printf("  LCD I2C DEMO  ");
  delay(1000);

}  // end void loop

/*
        available functions :
                void lcdi2c.init(u8, u8, u8);
                void lcdi2c.backlight();
                void lcdi2c.noBacklight();
                void lcdi2c.clear();
                void lcdi2c.clearLine(u8);
                void lcdi2c.home();
                void lcdi2c.noAutoscroll();
                void lcdi2c.autoscroll();
                void lcdi2c.rightToLeft();
                void lcdi2c.leftToRight();
                void lcdi2c.scrollDisplayRight();
                void lcdi2c.scrollDisplayLeft();
                void lcdi2c.blink();
                void lcdi2c.noBlink();
                void lcdi2c.cursor();
                void lcdi2c.noCursor();
                void lcdi2c.display();
                void lcdi2c.noDisplay();
                void lcdi2c.setCursor(u8, u8);
                void lcdi2c.write(char);
                void lcdi2c.printf(char*, ...);
                void lcdi2c.newchar(const u8 *, u8);
*/
