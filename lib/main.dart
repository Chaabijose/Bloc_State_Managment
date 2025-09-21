import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_counter/controllers/task_bloc.dart';
import 'package:flutter_counter/controllers/task_event.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: BlocProvider(
        create: (BuildContext context) => TaskBloc(),
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            final controllerCubit = context.read<TaskBloc>();
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(hintText: 'Enter a task'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.isNotEmpty) {
                        controllerCubit.add(AddTaskEvent(controller.text));
                        controller.clear(); // Clear after adding
                      }
                    },
                    child: Text("Add Task"),
                  ),
                  Expanded(child: ListView.builder(
                      itemCount: state.taskList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          title: Text(
                              state.taskList[index].title
                          ),
                          leading: Checkbox(
                              value: state.taskList[index].isCompleted,
                              onChanged: (value) {
                                controllerCubit.add(ToggleTaskEvent(state.taskList[index].id));
                              },
                          ),
                          trailing: IconButton(
                              onPressed: () {
                                controllerCubit.add(RemoveTaskEvent(state.taskList[index].id));
                              },
                              icon: const Icon(Icons.delete)),
                        );
                      }
                  ))
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
