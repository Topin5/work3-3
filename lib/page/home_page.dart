import 'package:flutter/material.dart';
import 'package:lesson3/models/todo_models.dart';
import 'package:lesson3/models/user_models.dart';
import 'package:lesson3/widget/todo_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<UserModel> users = [
    UserModel(name: 'bek', phone: '2131'),
    UserModel(name: 'remi', phone: '2140'),
  ];

  void chek(){
    if(textEditingController.text.isEmpty){
      showDialog(context: context, builder: (context){
        return AlertDialog(
          title: Text('ошибка'),
          content: Text('поле должно содержать больше 2 значений'),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('назад'))
          ],
        );
      });
    }else{
      print('Текст ${textEditingController.text}');
    }
  }

  List<TodoModels> todo_models = [];
  TextEditingController textEditingController = TextEditingController();
  int editIndex =-1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: textEditingController),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('вы добавили'))
              );
              setState(() {
                if(editIndex > -1){
                  todo_models[editIndex].title = textEditingController.text;
                  editIndex =-1;
                }else{                  
                todo_models.add(
                  TodoModels(done: false, title: textEditingController.text),
                );}
                textEditingController.clear();
              });
            },
            child: Text(editIndex > -1 ? 'edit':'add'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todo_models.length,
               itemBuilder: (context, index) {
                return TodoCard(todoModel: todo_models[index],
                delete: (){
                  setState(() {
                    todo_models.removeAt(index);
                  });
                  
                },edit: (count, name){
                  textEditingController.text = todo_models[index].title;
                  setState(() {
                    editIndex = index;
                  });
                },
                );
              //   var todo = todo_models[index];
              //   return CheckboxListTile(
              //     value: todo.done,
              //     onChanged: (_) {
              //       setState(() {
              //       todo.done = !todo_models[index].done;

              //       });
              //     },
              //   );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Text(users[index].name),
                  subtitle: Text(users[index].phone),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
