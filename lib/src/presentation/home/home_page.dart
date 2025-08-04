import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:macro_global/generated/l10n.dart';
import 'package:macro_global/src/application/bloc/home/home_bloc.dart';
import 'package:macro_global/src/application/bloc/home/home_event.dart';
import 'package:macro_global/src/application/bloc/home/home_state.dart';
import 'package:macro_global/src/presentation/core/theme/base_state.dart';
import 'package:macro_global/src/presentation/core/theme/colors.dart';
import 'package:macro_global/src/presentation/video_player/video_player_page.dart';
import 'package:macro_global/src/presentation/widget/dialog/app_dialog.dart';

class HomePage extends StatefulWidget {
  static const String route = '/home';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BaseState<HomePage> {
  HomeBloc? _bloc;

  void _showFullImage(File imageFile) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.file(imageFile),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    if (_bloc == null) {
      _bloc = BlocProvider.of<HomeBloc>(context);
      _bloc!.message.listen((event) => showMessage(event));
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.logoutStatus) {
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        }
      },
      builder: (context, state) {
        if(state.isLoading){
          return const Center(child: CircularProgressIndicator());
        }
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            title: Text(S.current.labelFiles),
            actions: [
              IconButton(
                onPressed: () {
                  openAppDialog(
                    context,
                    title: S.current.labelLogout,
                    content: S.current.labelLogoutConfirmation,
                    positiveButtonText: S.current.labelYes,
                    negativeButtonText: S.current.labelNo,
                  ).then((value) {
                    if (value == true) {
                      _bloc!.add(LogOutEvent());
                    }
                  });
                },
                icon: Icon(Icons.logout),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              _bloc!.add(PickImageEvent());
            },
            tooltip: 'Pick Image',
            child: Icon(Icons.add_photo_alternate),
          ),
          body: _getBodyLayout(context, state),
        );
      },
    );
  }

  Widget _getBodyLayout(BuildContext context, HomeState state) {
    if (state.imageFiles.isEmpty) {
      return Column(
        children: [
          Center(child: Text(S.current.labelNoImagesAdded)),
          IconButton(onPressed: (){
            Navigator.pushNamed(context, VideoPlayerPage.route);
          }, icon: Icon(Icons.video_collection_outlined))
        ],
      );
    }
    return ListView.builder(
      itemCount: state.imageFiles.length,
      itemBuilder: (context, index) {
        final file = state.imageFiles[index];
        final fileName = file.path.split('/').last;
        return ListTile(
          leading: Icon(Icons.image),
          title: Text(fileName),
          onTap: () => _showFullImage(file),
          trailing: IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              openAppDialog(
                context,
                title: S.current.labelDeleteConfirmation,
                content: S.current.labelAreYouSureWantToDeleteTheImage,
                positiveButtonText: S.current.labelYes,
                negativeButtonText: S.current.labelNo,
              ).then((value) {
                if (value == true) {
                  _bloc!.add(DeleteImage(index));
                }
              });
            },
          ),
        );
      },
    );
  }
}
