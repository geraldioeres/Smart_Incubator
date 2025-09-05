#include <LiquidCrystal_I2C.h>
#include <PZEM004Tv30.h>
#include <Wire.h>
#include <SoftwareSerial.h>
#include <Adafruit_INA219.h>
SoftwareSerial serialCom(37, 39);  //rxpin, txpin

// -------------- START PZEM-004T Initialization ----------------
#if !defined(PZEM_RX_PIN) && !defined(PZEM_TX_PIN)
#define PZEM_RX_PIN 18
#define PZEM_TX_PIN 19
#endif
#if !defined(PZEM_SERIAL)
#define PZEM_SERIAL Serial1
#endif
#if defined(ESP32)
PZEM004Tv30 pzem(PZEM_SERIAL, PZEM_RX_PIN, PZEM_TX_PIN);  //PZEM-004T Initialization
#elif defined(ESP8266)
#else
PZEM004Tv30 pzem(PZEM_SERIAL);
#endif
// ----------------END PZEM-004T Initialization -----------------

Adafruit_INA219 ina219;

LiquidCrystal_I2C lcd(0x27, 20, 4);  //For 20x4 LCD

#define relayPLN1 26
#define relayPLN2 28
#define relayInverter1 30
#define relayInverter2 32
#define relayDischarging 51
#define relayCharging 53
#define analogVoltageIn A6
#define pwmPin 6
#define relayON LOW
#define relayOFF HIGH


//----- Initialize 3-Step Charging Mode -----
byte stage = 0;
byte bulkStage = 0;
byte absorptionStage = 1;
byte floatStage = 2;

//----- Initialize ATS Mode -----
byte powerMode = 3;
byte plnMode = 3;
byte invMode = 4;
byte emgMode = 5;

//----- Initialize Button -----
byte autoButton = 50;
byte changeButton = 52;
byte nextButton = 48;
byte prevButton = 46;
byte pageNumber = 1;

//----- Initialize Actuator and Manual Mode -----
bool chargingCutOff = false;
bool autoMode = true;
bool changeMode = true;
bool currentNextState = false;
bool prevNextState = false;
bool prevBackState = false;
bool currentBackState = false;

//----- Initialize SoC Estimation -----
//--- Coulomb Counting ---
float stateOfCharge;
float dischargeCurrent = 5.063;
float batteryCapacity = 9;

//--- Open Circuit Voltage ---
float maxVoltage = 13.60;
float minVoltage = 11.74;

unsigned long ccPrevMillis;
unsigned long ccInterval;


//----- Charging Constants Initialization -----
const float chargingVoltage = 14.6;  // Charging voltage for constant voltage stage (VRLA range 14,5 - 14,9 V)
const float standbyVoltage = 13.6;   // Standby voltage for float charging stage (VRLA range 13,6 - 13,8 V)
const float chargingCurrent = 1.6;   // Charging current for constant current stage (VRLA standard < 2,7A), 10% of battery capacity for safety
const float standbyCurrent = 0.3;    // Standby current for float charging stage, Current < 0,3 A

int pwmValue = 20;

//---- Sensor Data Variable ----
float batteryVoltage = 0;
float boostCurrent = 0;
float gridVoltage = 0.00;
float vRef = 4.935;
float temperature;
float humidity;
float intensity;
byte crying = 1;

//---- Serial Communication Variable ----
String delimiter = ",";
String d = ",";
String startMarker = "<";
String endMarker = ">";

//---- System Interval ----
unsigned long prevChargingTime = 0;
unsigned long chargingInterval = 500;

unsigned long prevSendTime = 0;
unsigned long sendInterval = 1000;

unsigned long prevLcdRefresh = 0;
unsigned long intervalLdcRefresh = 500;

void setup() {
  Serial.begin(9600);
  serialCom.begin(9600);

  lcd.init();
  lcd.clear();
  lcd.backlight();

  TCCR4B = 0;
  TCCR4B |= (1 << CS40);  // Change PWM frequency to 31350 Hz

  pinMode(pwmPin, OUTPUT);
  pinMode(analogVoltageIn, INPUT);
  pinMode(relayCharging, OUTPUT);
  pinMode(relayDischarging, OUTPUT);
  pinMode(relayInverter1, OUTPUT);
  pinMode(relayInverter2, OUTPUT);
  pinMode(relayPLN1, OUTPUT);
  pinMode(relayPLN2, OUTPUT);

  pinMode(autoButton, INPUT_PULLUP);
  pinMode(changeButton, INPUT_PULLUP);

  digitalWrite(relayCharging, relayOFF);
  digitalWrite(relayDischarging, relayOFF);
  digitalWrite(relayInverter1, relayON);
  digitalWrite(relayInverter2, relayON);
  digitalWrite(relayPLN1, relayON);
  digitalWrite(relayPLN2, relayON);

  if (!ina219.begin()) {
    Serial.println("Failed to find INA219 chip");
    while (1) {
      delay(10);
    }
  }
}

void loop() {
  //---------- DC Data Acquisition ----------
  batteryVoltage = 0.08992 + (getVoltage(1000) * 0.9951);

  boostCurrent = ina219.getCurrent_mA() / 1000;
  if (boostCurrent > 0.6) {
    boostCurrent = 0.03873 + (boostCurrent * 0.9147);
  }

  //---------- Dummy Value for Testing Purpose ----------
  temperature = random(33, 36);
  humidity = random(40, 60);
  intensity = random(28, 30);

  //---------- Send Data to Wemos D1 Mini ----------
  String toWemos = startMarker
                   + temperature + d
                   + humidity + d
                   + batteryVoltage + d
                   + boostCurrent + d
                   + stateOfCharge + d
                   + stage + d
                   + powerMode + d
                   + intensity + d
                   + crying
                   + endMarker;

  unsigned long currentSend = millis();
  if (currentSend - prevSendTime >= sendInterval) {
    prevSendTime = currentSend;
    Serial.println(toWemos);
    Serial.println(toWemos.length());
    serialCom.println(toWemos);
  }

  //---------- LCD Display Function ----------
  display();

  //---------- ATS Algorithm ----------
  if (digitalRead(autoButton) == 1) {
    autoMode = !autoMode;
    delay(200);
  }

  if (digitalRead(changeButton) == 1) {
    changeMode = !changeMode;
    delay(200);
  }

  if (autoMode) {
    gridVoltage = pzem.voltage();
    if (isnan(gridVoltage) || gridVoltage == 0.00) {
      if (batteryVoltage > 11.80) {
        powerMode = invMode;
        digitalWrite(relayDischarging, relayON);
        digitalWrite(relayInverter1, relayON);
        digitalWrite(relayInverter2, relayON);
        digitalWrite(relayPLN1, relayOFF);
        digitalWrite(relayPLN2, relayOFF);

      } else {
        powerMode = emgMode;
        digitalWrite(relayDischarging, relayOFF);
        digitalWrite(relayInverter1, relayOFF);
        digitalWrite(relayInverter2, relayOFF);
      }
      digitalWrite(relayCharging, relayOFF);
    } else {
      powerMode = plnMode;
      digitalWrite(relayInverter1, relayOFF);
      digitalWrite(relayInverter2, relayOFF);
      digitalWrite(relayPLN1, relayON);
      digitalWrite(relayPLN2, relayON);
      digitalWrite(relayCharging, relayON);
      digitalWrite(relayDischarging, relayOFF);
    }
  } else {
    if (batteryVoltage > 11.8) {
      if (changeMode) {
        // PLN Manual Mode
        powerMode = plnMode;
        digitalWrite(relayInverter1, relayOFF);
        digitalWrite(relayInverter2, relayOFF);
        digitalWrite(relayPLN1, relayON);
        digitalWrite(relayPLN2, relayON);
        digitalWrite(relayDischarging, relayOFF);
        digitalWrite(relayCharging, relayON);
      } else {
        // Inverter Manual Mode
        powerMode = invMode;
        digitalWrite(relayInverter1, relayON);
        digitalWrite(relayInverter2, relayON);
        digitalWrite(relayPLN1, relayOFF);
        digitalWrite(relayPLN2, relayOFF);
        digitalWrite(relayDischarging, relayON);
        digitalWrite(relayCharging, relayOFF);
      }
    } else {
      powerMode = emgMode;
      digitalWrite(relayInverter1, relayOFF);
      digitalWrite(relayInverter2, relayOFF);
      digitalWrite(relayPLN1, relayOFF);
      digitalWrite(relayPLN2, relayOFF);
      digitalWrite(relayDischarging, relayOFF);
    }
  }

  //---------- State of Charge ----------
  unsigned long ccMillis = millis();
  if (powerMode == invMode) {
    if (ccMillis - ccPrevMillis >= ccInterval) {
      ccPrevMillis = ccMillis;
      stateOfCharge = stateOfCharge - ((dischargeCurrent * 100) / (batteryCapacity * 3600));
    }
  } else {
    stateOfCharge = ((batteryVoltage - minVoltage) / (maxVoltage - minVoltage)) * 100;
  }

  if (stateOfCharge >= 100) {
    stateOfCharge = 100;
  } else if (stateOfCharge < 0) {
    stateOfCharge = 0;
  }

  // ---------- 3-Stage CCCV Charging Algorithm ----------
  // CCCV (Constant Current Constant Voltage) Method charging
  unsigned long currentMillis = millis();

  if (powerMode == 3) {
    if (currentMillis - prevChargingTime >= chargingInterval) {
      prevChargingTime = currentMillis;
      pwmValue = constrain(pwmValue, 20, 254);

      // Float Charging Stage with Constant Voltage 13,6 V and Constant Current < 0,05 A
      if (stage == floatStage) {
        /*
      The battery is used while it is in charge. If power consumption is higher
      than power supplied to the battery it allows for a discharge condition 
      which causes the battery voltage to decrease. To ensure that  battery is
      always fully charged, when battery voltage is less than 12.8,the charging 
      stage will return to bulk mode and start charging again using 3-Stage Charging.
    */
        if (batteryVoltage < 12.8) {
          stage = bulkStage;
        } else {
          if (boostCurrent <= standbyCurrent) {
            batteryVoltage < standbyVoltage ? pwmValue++ : pwmValue--;
            analogWrite(pwmPin, pwmValue);
          }
        }
      }

      // Bulk Charging Stage with Constant Current 1,6 A
      if (stage == bulkStage) {
        if (batteryVoltage < chargingVoltage) {
          // Constant Current 1.0 Ampere
          boostCurrent > chargingCurrent ? pwmValue-- : pwmValue++;
          analogWrite(pwmPin, pwmValue);
        } else {
          stage = absorptionStage;
        }
      }

      // Absorption Charging Stage with Constant Voltage 14,6 V
      if (stage == absorptionStage) {
        if (boostCurrent > chargingCurrent) {
          pwmValue--;
        } else if (boostCurrent > standbyCurrent && boostCurrent < chargingCurrent) {
          // Constant Voltage 14.6 Volt
          batteryVoltage < chargingVoltage ? pwmValue++ : pwmValue--;
          analogWrite(pwmPin, pwmValue);
        } else if (boostCurrent <= standbyCurrent) {
          stage = floatStage;
        }
      }

      analogWrite(pwmPin, pwmValue);
    }
  }
}

//----- LCD Display Function -----
void display() {
  currentNextState = debounce(prevNextState, nextButton);
  currentBackState = debounce(prevBackState, prevButton);

  //Go to next page
  if (prevNextState == false && currentNextState == true) {
    lcd.clear();
    pageNumber < 4 ? pageNumber++ : pageNumber = 4;
  }
  prevNextState = currentNextState;

  //Go to previous page
  if (prevBackState == false && currentBackState == true) {
    lcd.clear();
    pageNumber > 1 ? pageNumber-- : pageNumber = 1;
  }
  prevBackState = currentBackState;

  switch (pageNumber) {
    case 1:
      {
        lcd.setCursor(0, 0);
        lcd.print("----POWER STATUS----");
        lcd.setCursor(0, 1);
        lcd.print("MODE :");  //Mode
        lcd.setCursor(6, 1);
        lcd.print(autoMode == true ? "AUTO  " : "MANUAL");
        lcd.setCursor(13, 1);
        lcd.print("SOC:");  //SoC
        lcd.setCursor(17, 1);
        lcd.print(stateOfCharge, 0);
        lcd.setCursor(19, 1);
        lcd.print("%");
        lcd.setCursor(0, 2);
        lcd.print("POWER:");  //Power Used
        lcd.setCursor(6, 2);
        lcd.print(powerMode == 3 ? "PLN" : (powerMode == 4 ? "INV" : "EMG"));
        lcd.setCursor(19, 3);
        lcd.print(">");
      }
      break;
    case 2:
      {
        lcd.setCursor(0, 0);
        lcd.print("---BATTERY STATUS---");
        lcd.setCursor(9, 1);
        lcd.print("STAGE:");
        lcd.setCursor(15, 1);
        lcd.print(stage == 0 ? "BULK " : (stage == 1 ? "ABS  " : "FLOAT"));
        lcd.setCursor(0, 1);
        lcd.print("V:");
        lcd.setCursor(2, 1);
        lcd.print(batteryVoltage);
        lcd.setCursor(0, 2);
        lcd.print("I:");
        lcd.setCursor(2, 2);
        lcd.print(boostCurrent);
        lcd.setCursor(0, 3);
        lcd.print("<");
        lcd.setCursor(19, 3);
        lcd.print(">");
      }
      break;
    case 3:
      {
        lcd.setCursor(0, 0);
        lcd.print("--INCUBATOR STATUS--");
        lcd.setCursor(0, 1);
        lcd.print("TEMP:");
        lcd.setCursor(5, 1);
        lcd.print(temperature);
        lcd.setCursor(0, 2);
        lcd.print("HUM :");
        lcd.setCursor(5, 2);
        lcd.print(humidity);
        lcd.setCursor(0, 3);
        lcd.print("<");
        lcd.setCursor(19, 3);
        lcd.print(">");
      }
      break;
    case 4:
      {
        lcd.setCursor(0, 0);
        lcd.print("----PHOTOTHERAPY----");
        lcd.setCursor(0, 1);
        lcd.print("Intensity:");
        lcd.setCursor(10, 1);
        lcd.print(intensity);
        lcd.setCursor(0, 3);
        lcd.print("<");
      }
      break;
  }
}

//----- Function to get battery voltage -----
float getVoltage(int nSamples) {
  float v = 0;
  for (int i = 0; i < nSamples; i++) {
    v += (analogRead(analogVoltageIn) * (vRef / 1023.0) * 5);  // 5 is voltage divider ratio
  }
  v /= nSamples;
  if (v < 0) {
    v = 0;
  }
  return (v);
}

//----- Debounce function to reduce button noise -----
bool debounce(bool last, int pin) {
  bool current = digitalRead(pin);
  if (last != current) {
    delay(5);
    current = digitalRead(pin);
  }
  return current;
}
