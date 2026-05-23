#include "Wire.h"          
#include "MPU6050.h"    

MPU6050 mpu;
int16_t ax, ay, az;
int16_t gx, gy, gz;

struct MyData {
  int X;
  int Y;
  int Z;
};

MyData data;

void setup()
{
  Serial.begin(9600);
  Wire.begin();
  mpu.initialize();
  //pinMode(LED_BUILTIN, OUTPUT);
}

void loop()
{
  mpu.getMotion6(&ax, &ay, &az, &gx, &gy, &gz);
  data.X = map(ax, -17000, 17000,   0, 11 ); // X axis data
  data.Y = map(ay, -17000, 17000, 0, 11); 
  data.Z = map(az, -17000, 17000, 0, 11);  // Y axis data
  String s;
  if(Serial.available()){
    s = Serial.readString();
  }
  //delay(500);
  // Serial.print("Axis X = ");
  // Serial.print(data.X);
  // Serial.print("  ");
  // Serial.print("Axis Y = ");
  // Serial.print(data.Y);
  // Serial.print("  ");
  // Serial.print("Axis Z  = ");
  // Serial.println(data.Z);
  char data_to_send[20];
  if(data.X>6){
    Serial.print("L");
  }
  else if(data.X<4){
    Serial.print("R");
  }
  else if(data.Y<4){
    Serial.print("F");
  }
  else if(data.Y>6){
    Serial.print("B");
  }
  else{
    Serial.print("S");
  }
  //speed_variable

  delay(200);
}
