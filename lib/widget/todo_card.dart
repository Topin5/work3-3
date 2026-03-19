import 'package:flutter/material.dart';
import 'package:lesson3/models/todo_models.dart';

class TodoCard extends StatefulWidget {
  const TodoCard({
    super.key,
    required this.todoModel,
    required this.delete,
    required this.edit,
  });
  final TodoModels todoModel;
  final VoidCallback delete;
  final Function(int count, String name) edit;
  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {

  void showSnackBar(){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('вы редактировали'))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(width: 5)),
      child: Row(
        children: [
          Expanded(child: Text(widget.todoModel.title)),
          Checkbox(
            value: widget.todoModel.done,
            onChanged: (_) {
              setState(() {
                widget.todoModel.done = !widget.todoModel.done;
              });
            },
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    content: Text('вы уверены что хоитите удалить'),
                    actions: [
                      TextButton(onPressed: widget.delete, child: Text('да')),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('назад'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.delete),
          ),
          IconButton(
            onPressed: () {
              widget.edit(1, 'a');
              showSnackBar();
            },
            icon: Icon(Icons.edit),
          ),
        ],
      ),
    );
  }
}
