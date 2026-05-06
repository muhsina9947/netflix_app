
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:netflix_app/repository/api/GetSearchModel/Get_languages_Model_api.dart';
import 'package:netflix_app/repository/api/model/Get_Languages_Model.dart';

import '../../repository/api/GetSearchModel/Get_languages_Model_api.dart';

part 'get_languages_model_event.dart';
part 'get_languages_model_state.dart';

class GetLanguagesModelBloc
    extends Bloc<GetLanguagesModelEvent, GetLanguagesModelState> {

  GetLanguagesModelApi getLanguagesModelApi = GetLanguagesModelApi();

  GetLanguagesModelBloc() : super(GetLanguagesModelInitial()) {

    on<FetchGetLanguagesEvent>((event, emit) async {

      emit(GetLanguagesModellLoading());

      try {

        final List<GetLanguagesModel> languages =
            await getLanguagesModelApi.get();

        emit(GetlanguagesmodelLoaded(getLanguagesModel: languages));

      } catch (e, stacktrace) {

        debugPrint("ERROR: $e");
        debugPrint("STACK: $stacktrace");

        emit(GetLanguagesModelError(e.toString()));
      }
    });
  }
}