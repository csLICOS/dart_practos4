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
}