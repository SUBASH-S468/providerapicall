import 'package:flutter/material.dart';

import 'package:providerapicall/Model/todoss.dart';
import 'package:providerapicall/services/todo_service.dart';

class TodoProvider extends ChangeNotifier {
  
  final service = TodoService();
  bool isLoading = false;
  List<Todoss> _todos =[];
  List<Todoss> get Todos => _todos;

  Future<void> getAll()async{
    isLoading=true;
    notifyListeners();
   final Response = await service.getAll();
    _todos = Response;
    isLoading = false;
   notifyListeners();

  }
}