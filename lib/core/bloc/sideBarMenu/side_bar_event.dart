part of 'side_bar_bloc.dart';

abstract class SidebarEvent extends Equatable {
  const SidebarEvent();

  @override
  List<Object> get props => [];
}

class SidebarItemSelected extends SidebarEvent {
  final int selectedIndex;

  const SidebarItemSelected(this.selectedIndex);

  @override
  List<Object> get props => [selectedIndex];
}
