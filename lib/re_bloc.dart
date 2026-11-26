import 'package:bloc_re/re_event.dart';
import 'package:bloc_re/re_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReBloc extends Bloc<ReEvent, ReState> {
  ReBloc() : super(ReState(texts: [])) {
    on<ButtonPressed>((event, emit) {
      if (event.text.trim().isEmpty) {
        return;
      }

      final updatedText = List<String>.from(state.texts);
      updatedText.add(event.text);

      emit(ReState(texts: updatedText));
    });
  }
}