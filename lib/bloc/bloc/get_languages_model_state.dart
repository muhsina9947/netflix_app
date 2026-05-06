part of 'get_languages_model_bloc.dart';

@immutable
sealed class GetLanguagesModelState {}

final class GetLanguagesModelInitial extends GetLanguagesModelState {}
final class GetLanguagesModellLoading extends GetLanguagesModelState {}
class GetlanguagesmodelLoaded extends GetLanguagesModelState {

  final List<GetLanguagesModel> getLanguagesModel;

  GetlanguagesmodelLoaded({
    required this.getLanguagesModel,
  });
}


final class   GetLanguagesModelError  extends  GetLanguagesModelState {
   final String message;
 GetLanguagesModelError (this.message);
}