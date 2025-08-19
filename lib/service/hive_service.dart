import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

import '../model/todo_model.dart';

class HiveService{

  static Future<void> initHive() async{

    final applicationDocumentDirectory = await path_provider.getApplicationDocumentsDirectory();
    Hive
      ..init(applicationDocumentDirectory.path)
    ..registerAdapter(TodoModelAdapter());

    await Hive.openBox<TodoModel>('todo');
  }

  static Future<void> addTodo(TodoModel todo) async{
    Hive.box<TodoModel>('todo').add(todo);
  }

  static List<TodoModel> getAllTodos() {
    return Hive.box<TodoModel>('todo').values.toList();
  }

  static Future<void> updateTodo(int index,TodoModel todo) async{
    Hive.box<TodoModel>('todo').put(index, todo);
  }

  static Future<void> deleteTodo(int index) async{
    Hive.box<TodoModel>('todo').deleteAt(index);
  }

}