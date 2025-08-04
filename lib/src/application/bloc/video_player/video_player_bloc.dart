import 'package:macro_global/src/application/bloc/core/base_bloc.dart';
import 'package:macro_global/src/application/bloc/video_player/video_player_event.dart';
import 'package:macro_global/src/application/bloc/video_player/video_player_state.dart';

class VideoPlayerBloc
    extends BaseBloc<VideoPlayerEvent, VideoPlayerState, VideoPlayerUIEvent> {
  VideoPlayerBloc() : super(VideoPlayerState()) {
    on<OnInit>((event, emit) {
      emit(state.copyWith());
    });
  }

  @override
  VideoPlayerUIEvent get getEvent => throw VideoPlayerUIEvent();
}

class VideoPlayerUIEvent extends BaseUIEvent {}
