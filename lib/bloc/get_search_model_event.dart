part of 'get_search_model_bloc.dart';

@immutable
sealed class GetSearchModelEvent {}

class FetchGetSearchEvent extends GetSearchModelEvent {

  final String language;

  FetchGetSearchEvent({required this.language});
}




