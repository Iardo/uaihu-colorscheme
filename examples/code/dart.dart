// comment
/// Doc comment
import 'dart:async';
import 'package:flutter/material.dart';

const int MAX_COUNT = 10;

enum Status { active, inactive }

mixin Walker {
  void walk() => print('walking');
}

abstract class Animal {
  final String name;
  int _age;

  Animal(this.name, [this._age = 0]);

  String speak();

  int get age => _age;
  set age(int value) => _age = value;
}

class Dog extends Animal with Walker {
  Dog(String name) : super(name);

  @override
  String speak() => '$name says ${'woof'.toUpperCase()}';
}

extension Square on int {
  int get squared => this * this;
}

Future<int> fetch_value(String? input) async {
  final list = <int>[1, 2, 3];
  final map = {'key': 1, "other": 2.5};
  var text = r'raw \n string';
  late String lazy;
  const ratio = 3.14;

  try {
    await Future.delayed(const Duration(seconds: 1));
    for (final item in list) {
      if (item.isEven && input != null) continue;
    }
    lazy = input ?? 'default';
  } on FormatException catch (e) {
    print(e);
  } finally {
    print('done');
  }

  return switch (list.length) { 0 => -1, _ => list.first.squared };
}

void main() => runApp(const MaterialApp());
