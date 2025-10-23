import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yallalearn/modele/document.dart';

class DocumentPalce extends StatefulWidget {
  const DocumentPalce({super.key});

  @override
  State<DocumentPalce> createState() => _DocumentPalceState();
}

class _DocumentPalceState extends State<DocumentPalce> {
  bool isListSelected = true;
  List<DocumentModel> documents = [];
  bool isLoading = true;

  Future<void> fetchDocuments() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('document').get();

    final docs =
        snapshot.docs.map((doc) => DocumentModel.fromFirestore(doc)).toList();

    setState(() {
      documents = docs;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchDocuments();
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
                    "Documents",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20, right: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _viewButton(Icons.list, true),
                        const SizedBox(width: 10),
                        _viewButton(Icons.grid_view_outlined, false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child:
                        documents.isEmpty
                            ? const Center(child: Text("No documents found."))
                            : isListSelected
                            ? ListView.builder(
                              padding: const EdgeInsets.all(20),
                              itemCount: documents.length,
                              itemBuilder: (context, index) {
                                final doc = documents[index];
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  child: ListTile(
                                    leading: const Icon(Icons.description),
                                    title: Text(doc.title),
                                    subtitle: Text(doc.contenuUrl),
                                    onTap: () {
                                      _openDocument(doc.contenuUrl);
                                    },
                                  ),
                                );
                              },
                            )
                            : GridView.builder(
                              padding: const EdgeInsets.all(20),
                              itemCount: documents.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 3 / 2,
                                  ),
                              itemBuilder: (context, index) {
                                final doc = documents[index];
                                return GestureDetector(
                                  onTap: () {
                                    _openDocument(doc.contenuUrl);
                                  },
                                  child: Card(
                                    elevation: 3,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.description,
                                            size: 40,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            doc.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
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

  Widget _viewButton(IconData icon, bool list) {
    final isSelected = isListSelected == list;
    return GestureDetector(
      onTap: () {
        setState(() {
          isListSelected = list;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? const Color(0xFF1E3A8A) : Colors.white,
          border: Border.all(color: const Color(0xFF1E3A8A)),
        ),
        child: Icon(
          icon,
          size: 28,
          color: isSelected ? Colors.white : const Color(0xFF1E3A8A),
        ),
      ),
    );
  }

  void _openDocument(String url) async {
    // Check if the URL can be launched (either external browser or PDF viewer)
    if (await canLaunch(url)) {
      // If it's a valid URL, open it (for example, in the browser or PDF viewer)
      await launch(url);
    } else {
      // If the URL cannot be opened, handle the error
      print('Could not open the document: $url');
    }
  }
}
