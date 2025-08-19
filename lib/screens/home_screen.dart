import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:todo_app_hive/model/todo_model.dart';
import 'package:todo_app_hive/screens/add_todo.dart';
import 'package:todo_app_hive/service/hive_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TodoModel> todoList = <TodoModel>[];

  @override
  void initState() {
    todoList = HiveService.getAllTodos();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: todoList.isNotEmpty
          ? ListView.builder(
              itemBuilder: (context, index) {
                return _buildTodoList(index);
              },
              itemCount: todoList.length,
            )
          : Center(child: Text("No todo found")),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true, // important to prevent overflow
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (context) => Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(
                context,
              ).viewInsets.bottom, // keyboard safe area
            ),
            child: AddTodo(
              onCallBack: () {
                getAllTodos();
              },
              atIndex: todoList.isNotEmpty ? todoList.length : 0,
            ),
          ),
        ),
        backgroundColor: Colors.red,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildTodoList(int index) {
    return Container(
      // height: 100,
      margin: EdgeInsetsGeometry.symmetric(vertical: 12, horizontal: 12),
      padding: EdgeInsetsGeometry.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Colors.grey.withAlpha(60),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(todoList[index].id.toString()),
                  Text(todoList[index].title),
                  Text(todoList[index].description),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () async {
              if (kDebugMode) {
                print("Index->$index");
              }
              await HiveService.deleteTodo(index);
              getAllTodos();
            },
            icon: Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  void getAllTodos() {
    setState(() {
      todoList = HiveService.getAllTodos();
    });
  }
}
