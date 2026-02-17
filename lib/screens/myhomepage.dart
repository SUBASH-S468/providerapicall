import 'package:flutter/material.dart';
 
import 'package:provider/provider.dart';
import 'package:providerapicall/provider/provider/todo_provider.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
       Provider.of<TodoProvider>(context, listen: false).getAll();
    });
  }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Home Page'),
      ),
      body: Consumer<TodoProvider> (builder: ((context,value,child)
      { final todos  = value.Todos;
        return ListView.builder(
          itemCount: value.Todos.length,
          itemBuilder: (context,index){
            final todo = todos[index];
            return ListTile(
              leading: CircleAvatar(child: Text(todo.id.toString()))  ,
              title: Text(todo.title,
              style: TextStyle(
                color: todo.completed? Colors.green:Colors.red,
              ),),
            );
          }
        );
      }
      )
    ),
    );
  }
}

  