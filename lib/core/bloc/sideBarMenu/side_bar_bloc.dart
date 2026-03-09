import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'side_bar_event.dart';
part 'side_bar_state.dart';


class SidebarBloc extends Bloc<SidebarEvent, SidebarState> {
  SidebarBloc() : super(const SidebarState()) {
    on<SidebarItemSelected>((event, emit) {
      emit(state.copyWith(selectedIndex: event.selectedIndex));
    });
  }
}
