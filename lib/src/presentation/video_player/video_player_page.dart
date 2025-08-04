import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:macro_global/src/application/bloc/video_player/video_player_bloc.dart';
import 'package:macro_global/src/presentation/core/theme/base_state.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerPage extends StatefulWidget {
  static const String route='/videoPlayer';
  const VideoPlayerPage({super.key});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends BaseState<VideoPlayerPage> {
  VideoPlayerBloc? _bloc;
  late VideoPlayerController _controller;
  bool _isVideoPlaying = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller=VideoPlayerController.networkUrl(Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4'))..initialize().then((_){
      setState(() {
        _isVideoPlaying=true;

      });
      _controller.play();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_bloc == null) {
      _bloc = BlocProvider.of<VideoPlayerBloc>(context);
      _bloc!.message.listen((event) => showMessage(event));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Player'),
      ),
      body: Center(
        child: _isVideoPlaying?AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ):CircularProgressIndicator(),

      ),
      floatingActionButton: _isVideoPlaying
          ? FloatingActionButton(
        onPressed: () {
          setState(() {
            _controller.value.isPlaying
                ? _controller.pause()
                : _controller.play();
          });
        },
        child: Icon(
          _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      )
          : null,
    );
  }
}
