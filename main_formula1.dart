import 'dart:io';
import 'package:dart_bd/input.dart';
import 'package:dart_bd/DataBase/SqlLiteRepo.dart';

import 'package:dart_bd/DataBase/Models/User.dart';
import 'package:dart_bd/DataBase/Models/Category.dart';
import 'package:dart_bd/DataBase/Models/Event.dart';
import 'package:dart_bd/DataBase/Models/Exclusive.dart';
import 'package:dart_bd/DataBase/Models/Order.dart';
import 'package:dart_bd/DataBase/Models/Product.dart';
import 'package:dart_bd/DataBase/Models/ProductOrder.dart';
import 'package:dart_bd/DataBase/Models/Role.dart';
import 'package:dart_bd/DataBase/Models/Table.dart' as model;
import 'package:dart_bd/DataBase/Models/TableOrder.dart';

void main() {
  final repo = sqlLiteRepo();

  while (true) {
    print('''
    
===== КОМАНДА ФОРМУЛА-1 =====

1. Сотрудник команды
2. Тип детали болида
3. Гран-при / событие
4. Склад редких деталей
5. Бюджет операции
6. Деталь болида
7. Деталь в операции
8. Должность
9. Пит-бокс
10. Бронирование пит-бокса
0. Выход
''');

    stdout.write('Выбор: ');
    final choice = inputStr();

    if (choice == '0') break;

    if (choice == '1') {
      stdout.write('ID сотрудника: ');
      final id = inputInt();

      stdout.write('ID должности: ');
      final rId = inputInt();

      stdout.write('Имя сотрудника: ');
      final name = inputStr();

      stdout.write('Email сотрудника: ');
      final email = inputStr();

      repo.Users.insert(User(id, rId, name, email));
      print('[Succ] Сотрудник добавлен');
    } 
    
    else if (choice == '2') {
      stdout.write('ID типа детали: ');
      final id = inputInt();

      stdout.write('Название типа: ');
      final name = inputStr();

      stdout.write('Описание: ');
      final desc = inputStr();

      repo.Categories.insert(Category(id, name, desc));
      print('[Succ] Тип детали добавлен');
    }

    else if (choice == '3') {
      stdout.write('ID события: ');
      final id = inputInt();

      stdout.write('Название Гран-при: ');
      final name = inputStr();

      stdout.write('Описание события: ');
      final desc = inputStr();

      repo.Events.insert(Event(id, name, desc));
      print('[Succ] Событие добавлено');
    }

    else if (choice == '4') {
      stdout.write('ID записи склада: ');
      final id = inputInt();

      stdout.write('ID детали: ');
      final pId = inputInt();

      stdout.write('Цена детали: ');
      final price = inputDouble();

      stdout.write('Количество на складе: ');
      final count = inputInt();

      repo.Exclusives.insert(Exclusive(id, pId, price, count));
      print('[Succ] Деталь добавлена на склад');
    }

    else if (choice == '5') {
      stdout.write('ID операции: ');
      final id = inputInt();

      stdout.write('ID сотрудника: ');
      final uId = inputInt();

      stdout.write('Итоговая сумма операции: ');
      final total = inputDouble();

      repo.Orders.insert(Order(id, uId, total));
      print('[Succ] Операция добавлена');
    }

    else if (choice == '6') {
      stdout.write('ID детали: ');
      final id = inputInt();

      stdout.write('ID типа детали: ');
      final cId = inputInt();

      stdout.write('Название детали: ');
      final name = inputStr();

      stdout.write('Цена детали: ');
      final price = inputDouble();

      repo.Products.insert(Product(id, cId, name, price));
      print('[Succ] Деталь болида добавлена');
    }

    else if (choice == '7') {
      stdout.write('ID записи: ');
      final id = inputInt();

      stdout.write('ID детали: ');
      final pId = inputInt();

      stdout.write('Количество деталей: ');
      final count = inputInt();

      repo.ProductOrders.insert(ProductOrder(id, pId, count));
      print('[Succ] Деталь добавлена в операцию');
    }

    else if (choice == '8') {
      stdout.writeln('''
      
===== ДОЛЖНОСТИ =====

1. Добавить должность
2. Удалить должность
3. Изменить должность
''');

      stdout.write('Выбор: ');
      final action = inputInt();

      switch (action) {
        case 1:
          stdout.write('ID должности: ');
          final id = inputInt();

          stdout.write('Название должности: ');
          final name = inputStr();

          stdout.write('Уровень доступа: ');
          final req = inputInt();

          repo.Roles.insert(Role(id, name, req));
          print('[Succ] Должность добавлена');
          break;

        case 2:
          stdout.write('ID должности: ');
          final id = inputInt();

          repo.Roles.delete(id);
          print('[Succ] Должность удалена');
          break;

        case 3:
          stdout.write('ID должности: ');
          final id = inputInt();

          stdout.write('Новое название должности: ');
          final name = inputStr();

          stdout.write('Новый уровень доступа: ');
          final req = inputInt();

          repo.Roles.update(Role(id, name, req));
          print('[Succ] Должность изменена');
          break;

        default:
          print('[Error] Неверный выбор');
          break;
      }
    }

    else if (choice == '9') {
      stdout.write('ID пит-бокса: ');
      final id = inputInt();

      stdout.write('Стоимость обслуживания: ');
      final pay = inputDouble();

      stdout.write('Количество механиков: ');
      final count = inputInt();

      repo.Tables.insert(model.Table(id, pay, count));
      print('[Succ] Пит-бокс добавлен');
    }

    else if (choice == '10') {
      stdout.write('ID бронирования: ');
      final id = inputInt();

      stdout.write('ID сотрудника: ');
      final uId = inputInt();

      stdout.write('Название зоны: ');
      final name = inputStr();

      stdout.write('Зона паддока: ');
      final area = inputStr();

      repo.TableOrders.insert(TableOrder(id, uId, name, area));
      print('[Succ] Бронирование пит-бокса добавлено');
    }

    else {
      print('[Error] Неверный пункт меню');
    }
  }

  repo.close();
}
