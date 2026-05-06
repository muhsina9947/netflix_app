part of 'get_search_model_bloc.dart';

@immutable
sealed class GetSearchModelState {}

final class GetSearchModelInitial extends GetSearchModelState {}

final class GetSearchModelLoading extends GetSearchModelState {}

class GetSearchModelLoaded extends GetSearchModelState {
  final GetSearchModel getSearchModel;

 GetSearchModelLoaded({
    required this.getSearchModel,
  
  });
}

final class GetSearchModelError extends GetSearchModelState {
  final String message;

  GetSearchModelError(this.message);
  
}






