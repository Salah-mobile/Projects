import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:yallalearn/modele/video.dart';

class Vedioplayer extends StatefulWidget {
  final VideoModel video;
  const Vedioplayer({super.key,required this.video});

  @override
  State<Vedioplayer> createState() => _VedioplayerState();
}

class _VedioplayerState extends State<Vedioplayer> {
  late VideoPlayerController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(
        widget.video.urlVideo,
      )
      ..initialize()
          .then((_) {
            setState(() {
              _isLoading = false;
            });
          })
          .catchError((e) {
            print("Error loading video: $e");
            setState(() => _isLoading = false);
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Player")),
      body: Center(
        child:
            _isLoading
                ? const CircularProgressIndicator()
                : _controller.value.isInitialized
                ? AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                )
                : const Text("Failed to load video."),
      ),
      floatingActionButton:
          _controller.value.isInitialized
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
