class Cup {
  int tea = 100;
  void drink() {
    if (tea >= 10) {
      tea -= 20;
      print('Осталось $tea мл');
    } else {
      print('Кружка пустая');
    }
  }
}

class Person {
  String name;
  int age;
  Person(this.name, this.age);
  void drinkFromCup(Cup c) {
    print('$name ($age лет) пьёт');
    c.drink();
  }
}

class Shelf {
  Map<String, String> items = {};
  void put(String key, String value) {
    items[key] = value;
    print('"$value" положена на полку с "$key"');
  }
  String? take(String key) {
    if (items.containsKey(key)) {
      String value = items[key]!;
      items.remove(key);
      print('"$value" взята с полки');
      return value;
    } else {
      print('На полке нет вещей с ключом "$key"');
      return null;
    }
  }
}

class Cabinet {
  List<Shelf> shelves = [];
  void addShelf(Shelf shelf) {
    shelves.add(shelf);
    print("Полка добавлена. Всего полок: ${shelves.length}");
  }
  void putInCabinet(int index, String key, String value) {
    if (index < shelves.length) {
      shelves[index].put(key, value);
    } else {
      print("Полки $index не существует");
    }
  }
  String? takeFromCabinet(int index, String key) {
    if (index < shelves.length) {
      return shelves[index].take(key);
    } else {
      print("Полки $index не существует");
      return null;
    }
  }
}

class Pancake {
  double weight;
  Pancake(this.weight);
}

class Bar {
  double maxWeight;
  double currentWeight = 0;
  List<Pancake> leftSide = [];
  List<Pancake> rightSide = [];
  Bar(this.maxWeight);
  bool addPancake(Pancake pancake, String side) {
    if (currentWeight + pancake.weight <= maxWeight) {
      if (side == 'left') {
        leftSide.add(pancake);
      } else {
        rightSide.add(pancake);
      }
      currentWeight += pancake.weight;
      print('Блин ${pancake.weight}кг на $side сторону. Вес: $currentWeight/$maxWeight кг');
      return true;
    } else {
      print('Перегруз! Свободно: ${maxWeight - currentWeight}кг');
      return false;
    }
  }
}

class CurrencyConverter {
  double rate;
  CurrencyConverter(this.rate);
  double convert(double amount, String from, String to) {
    double result = amount * rate;
    print('$amount $from = $result $to');
    return result;
  }
  void setRate(double newRate) {
    rate = newRate;
    print('Курс обновлён: $rate');
  }
}

class Garage<T> {
  List<T> items = [];
  void put(T item) {
    items.add(item);
    print('$item стоит в гараж');
  }
  T? take() {
    if (items.isNotEmpty) {
      return items.removeLast();
    } else {
      print("Гараж пуст");
      return null;
    }
  }
}

class MyNumber {
  int value;
  MyNumber(this.value);
  MyNumber operator +(MyNumber other) => MyNumber(value + other.value);
  MyNumber operator -(MyNumber other) => MyNumber(value - other.value);
  MyNumber operator *(MyNumber other) => MyNumber(value * other.value);
  MyNumber operator /(MyNumber other) => MyNumber(value ~/ other.value);
  @override
  String toString() => '$value';
}

enum CarState { stop, drive, turn }

class Car {
  CarState state = CarState.stop;
  
  void stop() {
    state = CarState.stop;
    print('Машина остановилась');
  }
  
  void drive() {
    state = CarState.drive;
    print('Машина поехала');
  }
  
  void turn() {
    state = CarState.turn;
    print('Машина повернула');
  }
  
  void showState() {
    print('Текущее состояние: $state');
  }
}

abstract class Shape {
  double get area;
  void info() {
    print('Площадь фигуры: ${area.toStringAsFixed(2)}');
  }
}

class Rectangle extends Shape {
  double width;
  double height;
  
  Rectangle(this.width, this.height);
  
  @override
  double get area => width * height;
}

class Triangle extends Shape {
  double base;
  double height;
  
  Triangle(this.base, this.height);
  
  @override
  double get area => 0.5 * base * height;
}

class Circle extends Shape {
  double radius;
  
  Circle(this.radius);
  
  @override
  double get area => 3.14159 * radius * radius;
}

class NumberConverter {
  String convert(String number, String fromBase, String toBase) {
    int? decimal;
    
    if (fromBase == 'dec') {
      decimal = int.parse(number);
    } else if (fromBase == 'hex') {
      decimal = int.parse(number, radix: 16);
    } else if (fromBase == 'oct') {
      decimal = int.parse(number, radix: 8);
    } else {
      return 'Ошибка: неизвестная система';
    }
    
    if (toBase == 'dec') {
      return decimal.toString();
    } else if (toBase == 'hex') {
      return decimal.toRadixString(16).toUpperCase();
    } else if (toBase == 'oct') {
      return decimal.toRadixString(8);
    } else {
      return 'Ошибка: неизвестная система';
    }
  }
}

class ShapeCollection {
  List<Shape> shapes = [];
  
  void addShape(Shape shape) {
    shapes.add(shape);
    print('Фигура добавлена');
  }
  
  Shape? getMaxAreaShape() {
    if (shapes.isEmpty) {
      print('Нет фигур');
      return null;
    }
    
    Shape maxShape = shapes[0];
    for (var shape in shapes) {
      if (shape.area > maxShape.area) {
        maxShape = shape;
      }
    }
    return maxShape;
  }
}

abstract class Utensil {
  String name;
  Utensil(this.name);
  void info() {
    print('Столовый прибор: $name');
  }
}

class Fork extends Utensil {
  Fork() : super('Вилка');
}

class Spoon extends Utensil {
  Spoon() : super('Ложка');
}

class Knife extends Utensil {
  Knife() : super('Нож');
}

class Table {
  List<Utensil> utensils = [];
  
  void put(Utensil utensil) {
    utensils.add(utensil);
    print('${utensil.name} поставлен на стол');
  }
  
  void remove(Utensil utensil) {
    if (utensils.remove(utensil)) {
      print('${utensil.name} убран со стола');
    } else {
      print('${utensil.name} нет на столе');
    }
  }
  
  void showAll() {
    if (utensils.isEmpty) {
      print('На столе ничего нет');
    } else {
      print('На столе:');
      for (var item in utensils) {
        print(' - ${item.name}');
      }
    }
  }
}

void main() {
  print('1. Кружка и Человек');
  var cup = Cup();
  var person = Person('Даниил', 25);
  person.drinkFromCup(cup);
  person.drinkFromCup(cup);
  
  print('\n2. Шкаф');
  var shelf = Shelf();
  var cabinet = Cabinet();
  cabinet.addShelf(shelf);
  cabinet.putInCabinet(0, 'Книгами', 'Поколения убийца');
  cabinet.takeFromCabinet(0, 'Книгами');
  
  print('\n3. Гриф и Блины');
  var bar = Bar(100);
  bar.addPancake(Pancake(15), 'слева');
  bar.addPancake(Pancake(15), 'справа');
  
  print('\n4. Конвертер валют');
  var converter = CurrencyConverter(90);
  converter.convert(50, 'USD', 'RUB');
  
  print('\n5. Гараж');
  var garage = Garage<String>();
  garage.put('Мерсердес');
  garage.take();
  
  print('\n6. MyNumber');
  var a = MyNumber(20);
  var b = MyNumber(2);
  print('$a + $b = ${a + b}');
  
  print('\n7. Автомобиль');
  var car = Car();
  car.drive();
  car.turn();
  car.stop();
  car.showState();
  
  print('\n8. Геометрические фигуры');
  var rect = Rectangle(5, 3);
  var triangle = Triangle(4, 6);
  var circle = Circle(2.5);
  rect.info();
  triangle.info();
  circle.info();
  
  print('\n9. Конвертер систем счисления');
  var numConverter = NumberConverter();
  print('255 в hex = ${numConverter.convert('255', 'dec', 'hex')}');
  print('FF в dec = ${numConverter.convert('FF', 'hex', 'dec')}');
  print('377 в oct = ${numConverter.convert('377', 'oct', 'dec')}');
  
  print('\n10. Поиск фигуры с максимальной площадью');
  var collection = ShapeCollection();
  collection.addShape(Rectangle(4, 5));
  collection.addShape(Circle(3));
  collection.addShape(Triangle(6, 4));
  var maxShape = collection.getMaxAreaShape();
  if (maxShape != null) {
    print('Фигура с максимальной площадью: ${maxShape.area.toStringAsFixed(2)}');
  }
  
  print('\n11. Стол со столовыми приборами');
  var table = Table();
  var fork = Fork();
  var spoon = Spoon();
  var knife = Knife();
  table.put(fork);
  table.put(spoon);
  table.put(knife);
  table.showAll();
  table.remove(spoon);
  table.showAll();
}