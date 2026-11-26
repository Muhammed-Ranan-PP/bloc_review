import 'package:bloc_re/re_bloc.dart';
import 'package:bloc_re/re_event.dart';
import 'package:bloc_re/re_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReScreen extends StatefulWidget {
  const ReScreen({super.key});

  @override
  State<ReScreen> createState() => _ReScreenState();
}

class _ReScreenState extends State<ReScreen> {
  final textController = TextEditingController();

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task"), centerTitle: true),
      body: SafeArea(
        child: BlocListener<ReBloc, ReState>(
          listener: (context, state) {
            if (state.texts.isNotEmpty) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("Success")));
            } else {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("Not Success")));
            }
          },
          child: Column(
            children: [
              TextField(
                controller: textController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Add Task",
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<ReBloc>().add(
                    ButtonPressed(textController.text),
                  );
                  textController.clear();
                },
                child: Text("Submit"),
              ),
              Expanded(
                child: BlocBuilder<ReBloc, ReState>(
                  builder: (context, state) {
                    return ListView.builder(
                      itemCount: state.texts.length,
                      itemBuilder: (context, index) {
                        return ListTile(title: Text(state.texts[index]));
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
