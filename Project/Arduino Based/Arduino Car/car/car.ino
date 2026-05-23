// Pin Definitions 
const int ENA = 3; 
const int ENB = 6; 
const int IN1 = 8;  // Input 1 for Motor 1 
const int IN2 = 7;  // Input 2 for Motor 1 
const int IN3 = 5;  // Input 1 for Motor 2 
const int IN4 = 4;  // Input 2 for Motor 2 
 
const int speed=160;
const int speed_rotate=100;
// char command;  // Variable to store incoming command from Bluetooth 
 
void setup() { 
  // Initialize motor control pins 
  pinMode(ENA, OUTPUT); 
  pinMode(IN1, OUTPUT); 
  pinMode(IN2, OUTPUT); 
  pinMode(ENB, OUTPUT); 
  pinMode(IN3, OUTPUT); 
  pinMode(IN4, OUTPUT); 
 
  // Initialize serial communication for Bluetooth module 
  Serial.begin(9600); 
 
  // Set initial motor directions 
  digitalWrite(IN1, LOW); 
  digitalWrite(IN2, HIGH); 
  digitalWrite(IN3, LOW); 
  digitalWrite(IN4, HIGH); 
  analogWrite(ENA,0);
  analogWrite(ENB,0);
} 
 
void loop() { 
  // Check if data is available from Bluetooth module 
  char command;
  if (Serial.available()) { 
    // command = Serial.read();  // Read the incoming command 
    command=Serial.read();
    //delay(200);
    //Serial.print("found ");
    //Serial.print(command);
    //digitalWrite()
  }
  //Serial.print('n');
    // // Process the command 
    // switch (command) { 
    //   case 'F':  // Forward 
    //     moveForward(); 
    //     Serial.println("Forward"); 
    //     break; 
    //   case 'B':  // Backward 
    //     moveBackward(); 
    //     Serial.println("Back");
    //     break; 
    //   case 'L':  // Left 
    //     moveLeft(); 
    //     Serial.println("Left");
    //     break; 
    //   case 'R':  // Right 
    //     moveRight(); 
    //     Serial.println("Right");
    //     break; 
    //   default: 
    //     //stopMotors();
    //     Serial.println("tham re chudir vai");
    //     break; 
    if(command=='F'){
      moveForward();
    }
    else if(command=='B'){
      moveBackward();
    }
    else if(command=='L'){
      moveLeft();
    }
    else if(command=='R'){
      moveRight();
    }
    else{
      stopMotors();
    }
    delay(200);
} 
 
void moveForward() { 
  // Set both motors to move forward 
  digitalWrite(IN1, LOW); 
  digitalWrite(IN2, HIGH); 
  digitalWrite(IN3, LOW); 
  digitalWrite(IN4, HIGH); 
 
  // Set motor speeds 
  analogWrite(ENA, speed);  // Adjust speed as needed 
  analogWrite(ENB, speed);  // Adjust speed as needed 
} 
 
void moveBackward() { 
  // Set both motors to move backward 
  digitalWrite(IN1, HIGH); 
  digitalWrite(IN2, LOW); 
  digitalWrite(IN3, HIGH); 
  digitalWrite(IN4, LOW); 
 
  // Set motor speeds 
  analogWrite(ENA, speed);  // Adjust speed as needed 
  analogWrite(ENB, speed);  // Adjust speed as needed 
} 
 
void moveLeft() { 
  // Set motor 1 to move backward and motor 2 to move forward for left turn 
  digitalWrite(IN1, HIGH); 
  digitalWrite(IN2, LOW); 
  digitalWrite(IN3, LOW); 
  digitalWrite(IN4, HIGH); 
 
  // Set motor speeds 
  analogWrite(ENA, speed_rotate);  // Adjust speed as needed 
  analogWrite(ENB, speed_rotate);  // Adjust speed as needed 
} 
 
void moveRight() { 
  // Set motor 1 to move forward and motor 2 to move backward for right turn 
  digitalWrite(IN1, LOW); 
  digitalWrite(IN2, HIGH); 
  digitalWrite(IN3, HIGH); 
  digitalWrite(IN4, LOW); 
 
  // Set motor speeds 
  analogWrite(ENA, speed_rotate);  // Adjust speed as needed 
  analogWrite(ENB, speed_rotate);  // Adjust speed as needed 
} 
 
void stopMotors() { 
  // Stop both motors 
  digitalWrite(IN1, LOW); 
  digitalWrite(IN2, LOW); 
  digitalWrite(IN3, LOW); 
  digitalWrite(IN4, LOW); 
 
  // Set motor speeds to 0 
  analogWrite(ENA, 0); 
  analogWrite(ENB, 0); 
}