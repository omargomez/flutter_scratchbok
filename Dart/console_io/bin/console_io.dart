import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:math'; // for readline

const String version = '0.0.1';

void hello() {
  print("Hello world");
}

void withParams() {
  var str = "Tales";
  var anInt = 100;
  var aFloat = 3.14;
  print(
      "str: $str, int: $anInt, aFloat: $aFloat, precision: ${aFloat.toStringAsFixed(1)}");
}

void readFromConsole() {
  print('1 + 1 = ...');
  var line = stdin.readLineSync(encoding: utf8);
  print(line?.trim() == '2' ? 'Yup!' : 'Nope :(');
}

void basicTypes() {
// NO Floats (small doubles)
  int days = 7;
  int java = 0xCAFEBABE;
  num intOrDoble = 3.14;
  num intOrDoble2 = 3;
  double pi = 3.1416;
  bool flag = true;

  // Records
  (num, num) point2d = (3, 1.14);
  ({num x, num y, num z}) point3d = (x: 1, y: 2.1, z: 3.4);

  // Strings
  var s1 = "My string";
  var multiLineStr = "A very "
      "long "
      "string.";

  var multiLineStr2 = """
    A multi line 
    string
""";
}

void optionals() {
  int? optInt = null;
  print(optInt ?? 1); // 1 if left op is null
  optInt ??= 2; // Only assign if null
  print(optInt);
}

enum State { ying, yang }

void enums() {
  var e1 = State.ying;
  print(e1.index); // 0
  print(State.values.length); // 2
  print("1");

  // Enhanced enums are more complicated ....
}

void operators() {
  var a = 1, b = 2;

  int c;

  c = b; // assign
  print(c++); // unary  posfix
  print(a + b); // Add
  print(a * b); // Multiplicative
  print(a == b); // Equality
  print(c == 0 ? a : b); // conditional
  print(a is Float); // Relational

  print(pi / 2.0);
  print(pi ~/ 2.0); // return integer
}

void strings() {
  final s1 = 'Single quotes work well for string literals.';
  final s2 = "Double quotes work just as well.";
  final s3 = 'It\'s easy to escape the string delimiter.';
  final s4 = "It's even easier to use the other delimiter.";
  final trimmed = '\tDart is fun\n';

  print(s1.length);
  print(s1.isEmpty);
  print(trimmed.trim()); // 'Dart is fun'
  print(s1.startsWith("Single")); // true
  print(s2.endsWith(".")); // true

  // find

  print(s1.contains("Single")); // true
  print(s2.indexOf("work")); // 14
  print(s2.indexOf("o", 2)); // 9

  // replace
  print(s2.replaceAll("work", "WORK")); // Double quotes WORK just as well.

  // split
  print(s2.split(" ").length); // 6

  // Regex
  RegExp expr = RegExp(r'\.$');
  print(expr.hasMatch(s1)); // true
}

void myDelay(Function() f) {
  Future.delayed(Duration(milliseconds: 600), f);
}

void myCallback(Function(int) callback) {
  final random = Random();
  Future.delayed(Duration(milliseconds: random.nextInt(1000)), () {
    callback(random.nextInt(100));
  });
}

void lambdas() {
  void simple() => {print("Hello world")};
  simple();

  int beast() => 666;
  print("${beast()}");

  int square(int n) => n * n;
  print("${square(2)}");

  myDelay(simple);
  myCallback((value) {
    print("Callback result: $value");
  });
}

void maps() {
  final myMap = {"name": "Omar", "age": 34};
  print(myMap["name"]);

  Map<String, Object> empty = {};

  print(empty.isEmpty); // true

  empty["color"] = "black";
  empty["count"] = 12;

  print(empty.length); // 2
  print(empty.containsKey("planet")); // false

  empty["planet"] = "venus";

  print(empty.keys.length); // 2
  print(empty.keys.length); // 2
  print(empty.values.join(", ")); // print values

  for (var item in empty.entries) {
    print("key: ${item.key}, v: ${item.value}");
  }
}

void lists() {
  const primes = [1, 2, 3, 5, 7, 11, 13];

  print(primes.length); // 7
  print(primes.contains(3)); // t
  print(primes.join(", ")); // as single string

  List<int> fibo = [];

  print(fibo.isEmpty); // true
  fibo.add(1);
  fibo.addAll([2, 3, 5, 8]);
  fibo.remove(1); // remove frist occurrence of 1
  fibo.insert(0, 1); // add at front
  print(fibo.join(", "));
}

void sets() {
  var favoriteGenres = {"Rock", "Classical", "Hip hop"}; // from a literal

  print("I have ${favoriteGenres.length} favorite music genres.");
  if (favoriteGenres.isEmpty) {
    print("As far as music goes, I'm not picky.");
  } else {
    print("I have particular music preferences.");
  }

  favoriteGenres.add("Jazz");
  // favoriteGenres now contains 4 items

  if (favoriteGenres.contains("Funk")) {
    print("I get up on the good foot.");
  } else {
    print("It's too funky in here.");
  }

  favoriteGenres.remove("Rock"); // True if removed
  
  final oddDigits = {1, 3, 5, 7, 9};
  final evenDigits = {0, 2, 4, 6, 8};
  final singleDigitPrimeNumbers = {2, 3, 5, 7};
  
  print("Union: ${oddDigits.union(evenDigits)}");
  print("intersection: ${oddDigits.intersection(evenDigits)}");
  print("Difference: ${oddDigits.difference(singleDigitPrimeNumbers)}");

}

void mapFilterReduce() {
  const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  final asPairs = numbers.map((n) => n * 2).toList();
  print(asPairs.join(", "));

  final pairSelection = numbers.where((n) => n % 2 == 0).toList();
  print(pairSelection.join(", "));

  final sum = numbers.reduce((value, element) => value + element);
  print(sum);

  final max =
      numbers.reduce((value, element) => (element > value) ? element : value);
  print(max);
}

class Point {
  // instance variables
  num x = 0;
  num y = 0;

  // Unnamed constructor
  Point(this.x, this.y);

  // named constructor
  Point.origin()
      : x = 0,
        y = 0;

  // methods
  num distance(Point other) {
    return sqrt(pow(other.x - x, 2) + pow(other.y - y, 2));
  }
}

void classBasics() {
  final p1 = Point.origin();
  final p2 = Point(2, 3);

  print(p1.distance(p2));
}

class Cat {
  String name;
  String color;

  static int count = 0;

  // private
  Cat._cat(this.name, this.color);

  factory Cat(String name, String color) {
    final result = Cat._cat(name, color);
    Cat.count += 1;
    return result;
  }
}

void classVariables() {
  final c1 = Cat("felix", "black");
  final c2 = Cat("Hello Kitty", "white");
  print("count: ${Cat.count}"); // 2
}

abstract class Shape {
  Point center;

  Shape(this.center);
  Shape.fromCoords(num x, num y) : center = Point(x, y);

  num area();
}

class Circle extends Shape {
  num radius;

  Circle(super.point, this.radius);
  Circle.fromCoords(int super.x, int super.y, this.radius) : super.fromCoords();
  Circle.atOrigin(this.radius) : super.fromCoords(0, 0);

  @override
  num area() => pi * radius * radius;
}

void classInheritance() {
  final circle = Circle.atOrigin(3);
  print("Area: ${circle.area()}");
}

mixin UpperMixin {
  String asUpper() {
    return toString().toUpperCase();
  }
}

mixin LowerMixin {
  String asLower() {
    return toString().toLowerCase();
  }
}

class Person with UpperMixin {
  String first;
  String last;

  Person(this.first, this.last);

  @override
  String toString() => "$first $last";
}

class Dog with LowerMixin {
  String name;
  String breed;

  Dog(this.name, this.breed);

  @override
  String toString() => "$name the $breed";
}

class Employee extends Person with LowerMixin {
  num salary;

  Employee(super.first, super.last, this.salary);
}

void mixinInheritance() {
  final p1 = Person("Omar", "Gomez");
  final d1 = Dog("Blondie", "German Shepard");
  final e1 = Employee("Ivan", "Gomez", 100.000);

  print("Upper person: ${p1.asUpper()}");
  print("Lower Dog: ${d1.asLower()}");
  print("Employee: ${e1.asLower()}, ${e1.asUpper()}");
}

abstract class QuackBehavior {
  void quack();
}

abstract class FlyBehavior {
  void fly();
}

class Duck implements QuackBehavior, FlyBehavior {
  @override
  void quack() {
    print("Quack! Quack! ");
  }

  @override
  void fly() {
    print("Flying");
  }
}

void protocols() {
  final someDuck = Duck();

  someDuck.quack();
  someDuck.fly();
}

abstract class NeighBehavior {
  void neigh();
}

mixin NeighMixin implements NeighBehavior {
  @override
  void neigh() {
    print("Neigh sound!");
  }
}

mixin FlyMixin implements FlyBehavior {
  @override
  void fly() {
    print("Flying");
  }
}

class Pegasus with FlyMixin, NeighMixin {}

void protocolsWithMixins() {
  final somePegasus = Pegasus();

  somePegasus.fly();
  somePegasus.neigh();

  FlyBehavior flyer = Pegasus(); // A pegasus is a flyer
  flyer.fly();
}

T add<T extends num>(T a, T b) {
  return (a + b) as T;
}

class Triangle<T extends num> {
  T height;
  T width;

  Triangle(this.height, this.width);

  num area() {
    return ((height * width) / 2.0) as num;
  }
}

void generics() {
  final t1 = Triangle(2, 3);
  final t2 = Triangle(2.3, 4.5);

  print("Add: ${add(2, 3)}");
  print("Area 1: ${t1.area()}");
  print("Area 2: ${t2.area()}");
}

void main(List<String> arguments) {
  sets();
}

//TODO: Switchs 
