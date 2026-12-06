// void main(List<String> args) {
//   if (args.isEmpty)
//     print('No name given');
//   else
//     print("${args}");
// }

// void helloName(String name) {
//   print('Hello ${name}');
// }

// void main() {
//   List<String> names = ["Nora", "Asma", "Hania"];
//   for (var name in names) {
//     helloName(name);
//   }
// }

// void main() {
//   print("object".toUpperCase());
//   print("object".contains('T'));
//   print("    ob ject    ".trim().split(' '));
// }

// import "dart:io";

// void main() {
//   stdout.writeln('Enter the marks: ');
//   int? input = int.tryParse(stdin.readLineSync() ?? '');
//   print('Hello, ${input ?? 'Guest'}');
// }

// class StaticCheck {
//   static const double pi = 3.14;
//   static int square(int n) => n * n;
// }

// void main() {
//   print("${StaticCheck.pi}");
//   print("${StaticCheck.square(25)}");
// }

// void main() {
//   String name = 'nora';
//   String? nickName;
//   late String description;
//   print(nickName!.length);
// }

// void main() {
//   var cat = <int>[]
//     ..add(1)
//     ..add(2)
//     ..add(3);
//   print("${cat}");
// }

// void log({required String msg, required int line}) {
//   print('Line:$line , Message:$msg');
// } // named parameter

// void main() {
//   log(msg: 'Go to hell', line: 5);
// }

// int namedParams(int a, int b, [int c=0]) {
//   return a + b + c;
// } // Optional parameter

// String greet(String name) => 'Hi ${name}'; // Arrow Function

// void main() {
//   var multiply = (int a, int b) => a * b;
//   print('${multiply(4, 5)}');
// }//named functions

// void func(Function fn) {
//   print(fn(2, 3));
//   print(fn(4, 5));
// }
// void main() {
//   var multiply = (int a, int b) => a * b;
//   func(multiply);
// } // Function as a callback

// Closure
// Function makeCounter() {
//   int count = 0;
//   return () => ++count;
// }
// Function makeAdd(int x) {
//   return (int y) => x + y;
// }
// void main() {
//   var adder = makeAdd(5);
//   print('${adder(5)}');
//   print('${adder(4)}');
// }
// void main() {
//   var func = makeCounter();
//   print(func());
//   print(func);
// }

// Recursion
// int factorial(int n) => (n <= 1) ? 1 : n * factorial(n - 1);
// void main() {
//   print('${factorial(5)}');
// }

//List
// void main() {
//   var nums = [2, 1, 3, 4];
//   nums.add(5);
//   nums.remove(4);
//   nums.sort();
//   print(nums);
// }

// map, where, reduce, fold
// void main() {
//   List<String> l = ["a", "s", "d", "f"];
//   l.map((n) => n + 'b');
//   print(l.map((n) => n + 'b'));
//   print(l.where((n) => n.isEmpty));
// }

// map
// void main() {
//   Map<String, int> ages = {'Nora': 30, 'Sam': 25};

//   ages['Alex'] = 40;

//   print(ages['Nora']);
//   print(ages.containsKey('Sam'));
//   print(ages);
// }

// Generics
// class Box<T> {
//   T value;
//   Box(this.value);
// }

// void main() {
//   Box b1 = Box("str");
//   print(b1.value);
// }

// class InsufficientFundsException implements Exception {
//   final String message;
//   InsufficientFundsException(this.message);
// }

// void main() {
//   try {
//     throw InsufficientFundsException('Balance too low');
//   } on InsufficientFundsException catch (e) {
//     print(e.message); // Balance too low
//   }
// }

//async await and future
// Future<String> func() async {
//   await Future.delayed(Duration(seconds: 2));
//   return 'nora';
// }

// void main() async {
//   print(await func());
// }

// Named constructor
// class Product {
//   String title;
//   String price;
//   Product({required this.title, required this.price});
//   Product.fromJson(Map<String, dynamic> json)
//     : title = json['title'],
//       price = (json['price'] as num).toDouble();
// }

// Factory constructor
// class Logger {
//   static Logger? _instance;
//   Logger._internal();
//   factory Logger() {
//     return _instance ??= Logger._internal();
//   }
// }
// void main() {
//   var a = Logger();
//   var b = Logger();
//   print(identical(a, b));
// }

// class Rectangle {
//   late double _length, _width;
//   Rectangle(this._length, this._width);
//   double get length => _length;
//   double get width => _width;
//   void set length(double l) => this._length = l;
//   void set width(double w) => this._width = w;
//   double get Area => _length * _width;
// }

// void main() {
//   var r1 = Rectangle(4, 5);
//   print(r1.Area);
// }

// class Animal {
//   void speak() {
//     print('...');
//   }
// }
// class Dog extends Animal {
//   @override
//   void speak() {
//     super.speak();
//     print("Woof");
//   }
// }
// void main() {
//   Dog.speak();
// }

// abstract class
// import 'dart:math';

// abstract class Shape() {
//   double area();
// }

// class Circle implements Shape {
//   final double radius;
//   static const PI = 3.14;
//   Circle(this.radius);
//   @override
//   double area() => radius * radius * PI;
// }

// Contract
// abstract class PaymentMethod {
//   void pay(double value);
// }

// class Card extends PaymentMethod {
//   @override
//   void pay(double x) => print('Card: $x');
// }

// class Cash extends PaymentMethod {
//   @override
//   void pay(double x) => print('Cash: $x');
// }

// void checkout(PaymentMethod m) {
//   m.pay(50);
// }

// void main() {
//   checkout(Card());
//   checkout(Cash());
// }

// mixin
// mixin Flyer {
//   void fly() => print("flying");
// }

// abstract class Animal {}

// class Bird extends Animal with Flyer {}

// class Airplane with Flyer {}

// void main() {
//   Bird().fly();
//   Airplane().fly();
// }

//Enums
// enum Status { active, pending, done }

// enum Planet {
//   earth(9.8),
//   mercury(7.6);

//   final double gravity;
//   const Planet(this.gravity);
// }

// void main() {
//   print(Status.active);
//   print(Planet.earth.gravity);
//   const a = Planet(10);
// }

// Extension methods
// extension NumberParsing on String {
//   int toIntOrZero() {
//     return int.tryParse(this) ?? 0;
//   }
// }

// void main() {
//   var a = "24";
//   print(a.toIntOrZero());
// }

// extension IntHelper on int {
//   bool isAdult() => this >= 18;
//   int double() => this * 2;
// }

// void main() {
//   print(24.isAdult());
//   print(24.double());
// }

//Operator overloading
// class Vector {
//   final double x, y;
//   Vector(this.x, this.y);
//   Vector operator +(Vector other) => Vector(x + other.x, y + other.y);
//   Vector operator -(Vector other) => Vector(x - other.x, y - other.y);
// }

// void main() {
//   var v = Vector(4, 5) + Vector(4, 6);
//   print(v.x);
//   print(v.y);
// }

// class Student {
//   int marks;
//   Student(this.marks);
//   bool operator >(Student s) => (this.marks > s.marks);
// }

// void main() {
//   print(Student(80) > Student(60));
// }

class Point {
  final int x, y;

  const Point(this.x, this.y);
}

void main() {
  const a = Point(0, 0);
  const b = Point(3, 6);
  print(identical(a, b));
}
