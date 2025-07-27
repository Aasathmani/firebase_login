import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:macro_global/src/application/bloc/core/base_bloc.dart';
import 'package:macro_global/src/application/bloc/core/process_state.dart';
import 'package:macro_global/src/application/bloc/home/home_event.dart';
import 'package:macro_global/src/data/auth/auth_repository.dart';
import 'package:macro_global/src/data/home/home_repository.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState, HomeUIEvent> {
  final HomeRepository homeRepository;
  final AuthRepository authRepository;
  final ImagePicker _picker = ImagePicker();
  HomeBloc({required this.homeRepository, required this.authRepository})
    : super(HomeState()) {
    on<HomeInit>((event, emit) async {
      await loadImagePathsFromPrefs(event, emit);
    });
    on<LogOutEvent>((event, emit) {
      _getLogout(event, emit);
    });
    on<PickImageEvent>((event, emit)async {
      await pickImage(event, emit);
    });
    on<DeleteImage>((event, emit) async {
      await deleteImage(event, emit);
    });
    on<DeleteAllImages>((event,emit)async{
      await deleteAllImages(event,emit);
    });
    add(HomeInit());
  }

  void _getLogout(LogOutEvent event, Emitter<HomeState> emit) async{
    try {
      authRepository.clearUserFromSharedPrefs();
      add(DeleteAllImages());
      emit(state.copyWith(logoutStatus: true));
    } catch (e) {
      showMessage(e.toString());
    }
  }

  Future<void> pickImage(PickImageEvent event, Emitter<HomeState> emit) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      File tempImage = File(pickedFile.path);
      File savedImage = await _saveImageToLocal(tempImage);
      await _addImagePathToPrefs(savedImage.path);

      final List<File> updatedImages = List.from(state.imageFiles)
        ..add(savedImage);
      emit(state.copyWith(imageFiles: updatedImages));
    }
  }

  Future<File> _saveImageToLocal(File image) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = '${directory.path}/$timestamp.jpg';
    return await image.copy(path);
  }

  Future<void> _addImagePathToPrefs(String path) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> paths = prefs.getStringList('imagePaths') ?? [];
    paths.add(path);
    await prefs.setStringList('imagePaths', paths);
  }

  Future<void> loadImagePathsFromPrefs(
    HomeInit event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith()..processState=ProcessState.busy());
    final prefs = await SharedPreferences.getInstance();
    final List<String> paths = prefs.getStringList('imagePaths') ?? [];

    List<File> files = [];
    for (String path in paths) {
      final file = File(path);
      if (await file.exists()) {
        files.add(file);
      }
    }
    emit(state.copyWith(imageFiles: files));
  }

  Future<void> deleteImage(DeleteImage event, Emitter<HomeState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> paths = prefs.getStringList('imagePaths') ?? [];

    String deletedPath = state.imageFiles[event.index].path;
    paths.remove(deletedPath);
    await prefs.setStringList('imagePaths', paths);

    File fileToDelete = File(deletedPath);
    if (await fileToDelete.exists()) {
      await fileToDelete.delete();
    }
    emit(
      state.copyWith(
        imageFiles: List.from(state.imageFiles)..removeAt(event.index),
      ),
    );
  }

  Future<void> deleteAllImages(DeleteAllImages event, Emitter<HomeState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> paths = prefs.getStringList('imagePaths') ?? [];

    for (String path in paths) {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }

    // Clear from shared preferences
    await prefs.remove('imagePaths');

    // Update state
    emit(state.copyWith(imageFiles: []));
  }

  @override
  HomeUIEvent get getEvent => HomeUIEvent();
}

class HomeUIEvent extends BaseUIEvent {}
