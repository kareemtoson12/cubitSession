import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/features/task/cubit/logic.dart';
import 'package:p1/features/task/cubit/states.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: BlocBuilder<NameCubit, NameStates>(
          builder: (context, state) {
            final cubit = context.read<NameCubit>();
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  onChanged: (value) {
                    cubit.changeName(value);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text('enter your Name'),
                  ),
                ),
                Text('my name is ${cubit.name}'),
              ],
            );
          },
        ),
      ),
    );
  }
}
