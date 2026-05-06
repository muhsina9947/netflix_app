

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:netflix_app/repository/api/GetSearchModel/Get_Search_Model_api.dart';
import 'package:netflix_app/repository/api/model/Get_Search_Model.dart';

part 'get_search_model_event.dart';
part 'get_search_model_state.dart';

class GetSearchModelBloc extends Bloc<GetSearchModelEvent, GetSearchModelState> {
  late GetSearchModel getSearchModel; 
  GetSearchModelApi getSearchModelApi =GetSearchModelApi();
  GetSearchModelBloc() : super(GetSearchModelInitial()) {
    on<FetchGetSearchEvent>((event, emit) async {

  emit(GetSearchModelLoading());

  try {

    final data = await getSearchModelApi.get(event.language);

    emit(GetSearchModelLoaded(getSearchModel: data));

  } catch (e) {

    emit(GetSearchModelError(e.toString()));
  }
});
  }
}



