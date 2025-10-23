import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/modele/formation.dart';
import 'package:yallalearn/modele/video.dart';
import 'package:yallalearn/views/widget/vedioPlayer.dart';

class Videopalce extends StatefulWidget {
  final FormationTest formation;
  const Videopalce({super.key, required this.formation});

  @override
  State<Videopalce> createState() => _VideopalceState();
}

class _VideopalceState extends State<Videopalce> {
  bool isListSelected = true;
  List<VideoModel> videos = [];
  bool isLoading = true;

  Future<List<VideoModel>> fetchVideosByIds(List<String> videoIds) async {
    List<VideoModel> fetchedVideos = [];
    for (String id in videoIds) {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection('video').doc(id).get();
      if (doc.exists) {
        fetchedVideos.add(VideoModel.fromFirestore(doc));
      }
    }
    return fetchedVideos;
  }

  @override
  void initState() {
    super.initState();
    fetchVideosByIds(widget.formation.videoId).then((fetchedVideos) {
      setState(() {
        videos = fetchedVideos;
        isLoading = false;
      });
    });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Welcome to the part of videos",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20, right: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isListSelected = true;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  isListSelected
                                      ? const Color(0xFF1E3A8A)
                                      : Colors.white,
                              border: Border.all(
                                color: const Color(0xFF1E3A8A),
                              ),
                            ),
                            child: Icon(
                              Icons.list,
                              size: 28,
                              color:
                                  isListSelected
                                      ? Colors.white
                                      : const Color(0xFF1E3A8A),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isListSelected = false;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  !isListSelected
                                      ? const Color(0xFF1E3A8A)
                                      : Colors.white,
                              border: Border.all(
                                color: const Color(0xFF1E3A8A),
                              ),
                            ),
                            child: Icon(
                              Icons.grid_view_outlined,
                              size: 28,
                              color:
                                  !isListSelected
                                      ? Colors.white
                                      : const Color(0xFF1E3A8A),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child:
                        videos.isEmpty
                            ? const Center(child: Text("No videos found."))
                            : isListSelected
                            ? ListView.builder(
                              itemCount: videos.length,
                              padding: const EdgeInsets.all(20),
                              itemBuilder: (context, index) {
                                final video = videos[index];
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.play_circle_fill,
                                      size: 40,
                                    ),
                                    title: Text(video.title),
                                    subtitle: Text(video.description),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                                  Vedioplayer(video: video),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            )
                            : GridView.builder(
                              itemCount: videos.length,
                              padding: const EdgeInsets.all(20),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 3 / 2,
                                  ),
                              itemBuilder: (context, index) {
                                final video = videos[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                Vedioplayer(video: video),
                                      ),
                                    );
                                  },
                                  child: Card(
                                    elevation: 10,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.play_circle_fill,
                                            size: 30,
                                          ),
                                          Text(
                                            video.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                          ),
                                          Text(
                                            video.description,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                ],
              ),
    );
  }
}
