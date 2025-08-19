import 'package:flutter/material.dart';
import 'package:todo_app_hive/model/todo_model.dart';
import 'package:todo_app_hive/service/hive_service.dart';

class AddTodo extends StatefulWidget {
  final void Function() onCallBack;
  final int atIndex;

  const AddTodo({super.key, required this.onCallBack, required this.atIndex});

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Form(
          child: Column(
            spacing: 12,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(hintText: "Title"),
              ),
              TextField(
                controller: descController,
                decoration: InputDecoration(hintText: "Description"),
              ),
              ElevatedButton(
                onPressed: () =>
                    HiveService.addTodo(
                      TodoModel(
                        id: widget.atIndex,
                        title: titleController.text.trim(),
                        description: descController.text.trim(),
                      ),
                    ).then((value) {
                      Navigator.pop(context);
                      titleController.clear();
                      descController.clear();
                      widget.onCallBack();
                    }),
                child: Text("Save Todo"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    descController.dispose();
  }
}
