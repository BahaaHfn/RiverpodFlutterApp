import 'dart:convert';
import 'dart:io';

import 'package:riverpod_app/data/model/todo.model.dart';
import 'package:http/http.dart' as http;

class TodosRepository {
  Future<List<TodoModel>> getTodos() async {
    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/todos");
    var headers = {"Content-Type": "application/json"};
    try {
      http.Response response = await http.get(uri, headers: headers);
      switch (response.statusCode) {
        case 200:
          var json = jsonDecode(response.body);
          List<TodoModel> todos =
              (json as List).map((item) => TodoModel.fromMap(item)).toList();
          return todos;
        default:
          throw Exception("Error ${response.statusCode}");
      }
    } on SocketException catch (_) {
      rethrow;
    }
  }
}
