import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/features/counter/cubit/logic.dart';
import 'package:p1/features/counter/cubit/sates.dart';

class CounterScreen extends StatelessWidget {
  CounterScreen({super.key});

  //int counter = 0;

  @override
  Widget build(BuildContext context) {
    print('*******build*****');
    return Scaffold(
      body: BlocBuilder<CounterLogic, CounterState>(
        builder: (context, state) {
          final cubit = context.read<CounterLogic>();
          print('*******Child build*****');
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text('${cubit.counter}', style: TextStyle(fontSize: 40)),
              ),
              ElevatedButton(
                onPressed: () {
                  cubit.countetIncreament();
                },
                child: Text('Increment'),
              ),
            ],
          );
        },
      ),
    );
  }
}
