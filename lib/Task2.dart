import 'dart:io';
void main(){
  stdout.write("Enter you naeme: ");
  String name = stdin.readLineSync()!;
  stdout.write("Enter you AGe: ");
  int age = int.parse(stdin.readLineSync()!);
if(age < 18){
  print("Sorry $name, you are not eligible to register.");
  return;
}
stdout.write("How many Numbers do you want to enter?");
int n= int.parse(stdin.readLineSync()!);

List<int> numbers = [];
for (int i = 0; i < n;i++){
  stdout.write("Enter Numbers ${i + 1}:");
  int num = int.parse(stdin.readLineSync()!);
  numbers.add(num);
}
//Calculations
int sumOfEven = numbers.where(
  (x) => x % 2 == 0).fold(0,(a,b) => a + b);
  int sumOfOdd = numbers.where(
  (x) => x % 2 != 0).fold(0,(a,b) => a + b);
  int Largest = numbers.reduce(
  (a,b) => a > b ? a:b
  );
   int smallest = numbers.reduce(
  (a,b) => a < b ? a:b
  );
  
//Displaying Results
print("Sumof even Numbers: $sumOfEven");
print("Sumof Odd Numbers: $sumOfOdd");
print("Largest Numbers: $Largest");
print("Smalest Numbers: $smallest");

}