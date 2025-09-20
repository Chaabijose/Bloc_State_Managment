import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_counter/models/task_model.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  addTask(String title) {
    final model = TaskModel(id: const Uuid().v4(), title: title, isCompleted: false);
    print(state.taskList);
    emit(UpdateTask([...state.taskList, model]));
    print(state.taskList);
  }

  removeTask(String id) {
    final List<TaskModel> newList = state.taskList.where((task) => task.id != id).toList();
    emit(UpdateTask(newList));
  }

  toggleTask(String id) {
    final List<TaskModel> newList = state.taskList.map((task) {
      return task.id == id ? task.copyWith(isCompleted: !task.isCompleted) : task ;
    }).toList();
    emit(UpdateTask(newList));
  }
}
