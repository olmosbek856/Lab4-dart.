// Lab 4 Solutions
// Author: Olmosbek Rustamov
// This file contains my answers for Lab 4 (4 sections, 4 tasks each).
// I solved: Classes, Enums, Inheritance, Exceptions

//  CLASSES
// Task 2: Book class
class Book {
  String title;
  String author;
  int pages;

  Book(this.title, this.author, this.pages);
}

// Task 3: Student class
class Student {
  String name;
  int age;
  List<double> grades;

  Student(this.name, this.age, this.grades);

  double average() {
    if (grades.isEmpty) return 0;
    double sum = 0;
    for (var g in grades) {
      sum += g;
    }
    return sum / grades.length;
  }
}

// Task 4: BankAccount
class BankAccount {
  String accountNumber;
  String owner;
  double balance;

  BankAccount(this.accountNumber, this.owner, [this.balance = 0]);

  void deposit(double amount) {
    balance += amount;
    print("Deposited $amount, new balance = $balance");
  }

  void withdraw(double amount) {
    if (amount > balance) {
      print("Not enough money to withdraw!");
    } else {
      balance -= amount;
      print("Withdrew $amount, new balance = $balance");
    }
  }
}

// Task 5: Rectangle
class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double get area => width * height;
  double get perimeter => 2 * (width + height);
}

void runClasses() {
  print("\n--CLASSES -");

  var b = Book("1984", "George Orwell", 328);
  print("Book: ${b.title}, ${b.author}, ${b.pages} pages");

  var s = Student("Ali", 20, [90, 85, 78]);
  print("Student: ${s.name}, avg grade = ${s.average()}");

  var acc = BankAccount("ACC001", "Nilufar", 100);
  acc.deposit(50);
  acc.withdraw(30);
  acc.withdraw(200); // should fail

  var r = Rectangle(4, 6);
  print("Rectangle area = ${r.area}, perimeter = ${r.perimeter}");
}

// ENUMS
// Task 2: OrderStatus
enum OrderStatus { pending, processing, shipped, delivered, cancelled }

// Task 3 + 5: TrafficLight with actions and duration
enum TrafficLight {
  red(30),
  yellow(5),
  green(45);

  final int seconds;
  const TrafficLight(this.seconds);

  String action() {
    switch (this) {
      case TrafficLight.red:
        return "Stop";
      case TrafficLight.yellow:
        return "Caution";
      case TrafficLight.green:
        return "Go";
    }
  }
}

// Task 4: User roles
enum UserRole { admin, editor, guest }

class User {
  String name;
  UserRole role;

  User(this.name, this.role);

  bool canEdit() {
    return role == UserRole.admin || role == UserRole.editor;
  }
}

void runEnums() {
  print("\nENUMS");

  // Task 2
  var order = OrderStatus.shipped;
  print("Order status: $order");

  // Task 3 + 5
  for (var light in TrafficLight.values) {
    print(
        "Light: $light, action: ${light.action()}, duration: ${light.seconds}s");
  }

  // Task 4
  var u1 = User("Sardor", UserRole.admin);
  var u2 = User("Farangiz", UserRole.editor);
  var u3 = User("Behzod", UserRole.guest);

  print("${u1.name} can edit? ${u1.canEdit()}");
  print("${u2.name} can edit? ${u2.canEdit()}");
  print("${u3.name} can edit? ${u3.canEdit()}");
}

// INHERITANCE
// Task 2: Animal sounds
class Animal {
  void makeSound() {
    print("Some animal sound");
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    print("Woof!");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("Meov!");
  }
}

// Task 3: Shape hierarchy
class Shape {
  String color;
  Shape(this.color);
}

class Circle extends Shape {
  double radius;
  Circle(this.radius, String color) : super(color);

  double area() => 3.14 * radius * radius;
}

class Square extends Shape {
  double side;
  Square(this.side, String color) : super(color);

  double area() => side * side;
}

// Task 4: Employee & Manager
class Employee {
  String name;
  double baseSalary;
  Employee(this.name, this.baseSalary);

  double salary() => baseSalary;
}

class Manager extends Employee {
  double bonus;
  Manager(String name, double base, this.bonus) : super(name, base);

  @override
  double salary() => baseSalary + bonus;
}

// Task 5: Library items
abstract class LibraryItem {
  String title;
  int id;
  LibraryItem(this.title, this.id);

  String details();
}

class BookItem extends LibraryItem {
  String author;
  BookItem(String title, int id, this.author) : super(title, id);

  @override
  String details() => "Book: $title by $author (id=$id)";
}

class DVD extends LibraryItem {
  String director;
  DVD(String title, int id, this.director) : super(title, id);

  @override
  String details() => "DVD: $title by $director (id=$id)";
}

void runInheritance() {
  print("\nINHERITANCE");

  // Task 2
  var d = Dog();
  var c = Cat();
  d.makeSound();
  c.makeSound();

  // Task 3
  var cir = Circle(3, "red");
  var sq = Square(4, "blue");
  print("Circle area = ${cir.area()}");
  print("Square area = ${sq.area()}");

  // Task 4
  var e = Employee("Anvar", 1200);
  var m = Manager("Dilbar", 2000, 500);
  print("Employee salary = ${e.salary()}");
  print("Manager salary = ${m.salary()}");

  // Task 5
  var b = BookItem("The Hobbit", 101, "Tolkien");
  var dvd = DVD("Inception", 202, "Nolan");
  print(b.details());
  print(dvd.details());
}

//EXCEPTIONS
// Task 2: Index out of bounds
void printElement(List list, int index) {
  try {
    print("Element: ${list[index]}");
  } on RangeError {
    print("Error: Invalid index");
  }
}

// Task 3: FormatException
void parseAge(String input) {
  try {
    int age = int.parse(input);
    print("Age = $age");
  } on FormatException {
    print("Not a valid number!");
  }
}

// Task 4: Custom exception
class InvalidInputException implements Exception {
  String msg;
  InvalidInputException(this.msg);
  @override
  String toString() => msg;
}

void checkText(String text) {
  if (text.isEmpty) throw InvalidInputException("Text cannot be empty");
  print("Text is fine: $text");
}

// Task 5: finally block
void simulateDB({bool fail = false}) {
  print("Connecting to DB...");
  try {
    if (fail) throw Exception("DB error!");
    print("Data read successful");
  } catch (e) {
    print("Error happened: $e");
  } finally {
    print("Connection closed");
  }
}

void runExceptions() {
  print("\n--EXCEPTIONS --");

  // Task 2
  var nums = [10, 20, 30];
  printElement(nums, 1);
  printElement(nums, 5);

  // Task 3
  parseAge("25");
  parseAge("abc");

  // Task 4
  try {
    checkText("Hello");
    checkText("");
  } catch (e) {
    print("Caught: $e");
  }

  // Task 5
  simulateDB();
  simulateDB(fail: true);
}

// ----MAIN---
void main() {
  print("Lab 4 Solutions\n");

  runClasses();
  runEnums();
  runInheritance();
  runExceptions();
}
