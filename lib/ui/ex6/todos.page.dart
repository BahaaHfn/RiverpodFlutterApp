import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class TodosPage extends ConsumerWidget {
  const TodosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final todos = ref.watch(todosDataProvider);
    final todos = ref.watch(todosGenProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Todos")),
      body: todos.when(
        data: (data) {
          return ListView.separated(
            itemBuilder: (context, index) {
              return ListTile(
                title: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.amberAccent,
                      child: Text(data[index].userId.toString()),
                    ),
                    SizedBox(width: 10),
                    data[index].completed
                        ? Icon(Icons.check_box)
                        : Icon(Icons.check_box_outline_blank),
                    SizedBox(width: 10),
                    Text(data[index].title.substring(0, 10)),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
            itemCount: data.length,
          );
        },
        error: (error, stackTrace) {
          return Text(error.toString(), style: TextStyle(color: Colors.red));
        },
        loading: () {
          return CircularProgressIndicator();
        },
      ),
    );
  }
}
