import 'dart:convert';


import 'package:http/http.dart' as http;
import 'package:providerapicall/Model/todoss.dart';
class TodoService {
 Future <List<Todoss>> getAll() async{
    final url = 'https://jsonplaceholder.typicode.com/todos';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    if(response.statusCode == 200){
      final json = jsonDecode(response.body) as List;
      final todos = json.map((e)
      {
        return Todoss(id: e['id'], 
        userid: e['userId'],
         title: e['title'],
          completed: e['completed']);
      }).toList();
      return todos;
  }
  
    return [];
  
    
  }
 }
  