import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';
import 'package:yallalearn/modele/Category.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yallalearn/modele/quizQestion.dart';
import 'package:yallalearn/pagesFormateur/QuestionForm.dart';

class CreateFormation extends StatefulWidget {
  const CreateFormation({super.key});

  @override
  State<CreateFormation> createState() => _CreateFormationState();
}

class _CreateFormationState extends State<CreateFormation> {
  // المتحكمات في حقول النص
  final TextEditingController FormtionName = TextEditingController();
  final TextEditingController DescriptionFormation = TextEditingController();
  final TextEditingController DescriptionVideo = TextEditingController();
  final TextEditingController TitelVideo = TextEditingController();

  // ملفات الوسائط
  PlatformFile? selectedVideo;
  PlatformFile? tpFile;

  // إعدادات Cloudinary
  final String cloudinaryUploadPreset = 'yallaLearn';
  final String cloudinaryCloudName = 'dehxyyd7z';

  // حالات واجهة المستخدم
  String? uploadedImageUrl;
  String uploadImage = "Upload a photo of the course";
  String uploadVideos = "Upload course videos";

  // بيانات المستخدم والدورة
  final String uid = FirebaseAuth.instance.currentUser!.uid;
  List<String> uploadedVideoIds = [];
  List<String> CommentaireId = [];
  List<Map<String, String>> addedVideos = [];
  String? tpDownloadUrl;
  Quiz? quiz;

  // الفئات والمستويات
  List<Category> categories = [];
  List<Niveau> niveaux = [];
  Category? selectedCategory;
  Niveau? selectedNiveau;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // ========== الطرق الرئيسية ==========

  // حفظ الاختبار والأسئلة في Firestore
  Future<void> saveQuizAndQuestions(Quiz quiz) async {
    try {
      final formationRef = FirebaseFirestore.instance.collection('Formation').doc();
      final formationId = formationRef.id;

      // حفظ الأسئلة
      List<String> questionIds = [];
      for (Question q in quiz.questions) {
        final docRef = FirebaseFirestore.instance.collection('Qestion').doc();
        await docRef.set({
          'Text': q.text,
          'options': q.options,
          'answerCorrect': q.correct,
        });
        questionIds.add(docRef.id);
      }

      // حفظ الاختبار
      await FirebaseFirestore.instance.collection('Quiz').add({
        'UserId': quiz.userId,
        'FormationId': formationId,
        'QuestionId': questionIds,
        'score': quiz.score,
        'Result': quiz.reussit,
        'idCertif': quiz.certifId.toString(),
      });

      // حفظ الدورة
      await formationRef.set({
        'title': FormtionName.text,
        'description': DescriptionFormation.text,
        'formateurId': uid,
        'categoryName': selectedCategory?.name,
        'niveauName': selectedNiveau?.name,
        'VideoId': uploadedVideoIds,
        'documentsIds': tpDownloadUrl != null ? [tpDownloadUrl!] : [],
        'imageUrl': uploadedImageUrl ?? "https://res.cloudinary.com/dehxyyd7z/image/upload/v1745104200/pqmthjt2mxry16isndbw.png",
        'favoriteCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });

      showSuccessMessage("The course has been saved successfully.");
      Navigator.of(context).pushReplacementNamed("AcceuilFormateur");
    } catch (e) {
      showErrorMessage("An error occurred while saving the course.");
    }
  }


  Future<void> _uploadVideo() async {
    if (selectedVideo == null) return;

    final tempVideoId = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() {
      addedVideos.add({
        'title': TitelVideo.text,
        'description': DescriptionVideo.text,
        'urlVideo': 'uploading',
        'status': 'جاري الرفع...',
        'tempId': tempVideoId,
      });
      uploadVideos = "Video is being uploaded..." ;
    });

    try {
      final url = await uploadVideoToCloudinaryFromBytes(
        selectedVideo!.bytes!, 
        selectedVideo!.name
      );

      if (url != null) {
        final docRef = FirebaseFirestore.instance.collection('video').doc();
        await docRef.set({
          'uid': docRef.id,
          'title': TitelVideo.text,
          'description': DescriptionVideo.text,
          'urlVideo': url,
          'formateurId': uid,
          'CommentaireId': [],
          'uploadDate': FieldValue.serverTimestamp(),
        });

        setState(() {
          // تحديث الفيديو في القائمة
          final index = addedVideos.indexWhere((v) => v['tempId'] == tempVideoId);
          if (index != -1) {
            addedVideos[index] = {
              'title': TitelVideo.text,
              'description': DescriptionVideo.text,
              'urlVideo': url,
              'status': '✅ Uploaded successfully',
            };
          }
          uploadedVideoIds.add(docRef.id);
          uploadVideos = "Ready to add new video";
          selectedVideo = null;
          TitelVideo.clear();
          DescriptionVideo.clear();
        });
      } else {
        // في حالة الفشل
        setState(() {
          final index = addedVideos.indexWhere((v) => v['tempId'] == tempVideoId);
          if (index != -1) {
            addedVideos[index]['status'] = '❌ Failed to upload';
          }
          uploadVideos = "Failed to upload - try again";
        });
      }
    } catch (e) {
      setState(() {
        final index = addedVideos.indexWhere((v) => v['tempId'] == tempVideoId);
        if (index != -1) {
          addedVideos[index]['status'] = '❌ error: ${e.toString()}';
        }
        uploadVideos = "error: ${e.toString()}";
      });
    }
  }

  // حذف الفيديو من القائمة
  void _removeVideo(Map<String, String> video) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete video"),
        content: const Text("Do you really want to delete this video?"),
        actions: [
          TextButton(
            child: const Text("cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
            onPressed: () {
              setState(() => addedVideos.remove(video));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // ========== طرق التعامل مع الصور ==========

  // اختيار صورة ورفعها
  Future<void> pickAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() => uploadImage = "Uploading image...");
      
      final imageUrl = await uploadImageToCloudinary(pickedImage);
      
      if (imageUrl != null) {
        setState(() {
          uploadedImageUrl = imageUrl;
          uploadImage = "✅ Image uploaded";
        });
        showSuccessMessage("Image uploaded successfully");
      } else {
        setState(() => uploadImage = "Failed to upload image");
        showErrorMessage("Failed to upload image");
      }
    }
  }

  // ========== طرق التعامل مع ملفات PDF ==========

  // اختيار ملف PDF
  Future<void> pickTPFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    
    if (result != null) {
      setState(() => tpFile = result.files.first);
      // يمكنك هنا إضافة كود لرفع الملف إلى Firebase Storage
    }
  }

  // ========== طرق مساعدة ==========

  // طلب عدد الأسئلة من المستخدم
  Future<int?> askNumberOfQuestions(BuildContext context) async {
    final controller = TextEditingController();
    return showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Number of questions"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: "Ex: 5"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, int.tryParse(controller.text)),
            child: const Text("Ok"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("cancel"),
          ),
        ],
      ),
    );
  }

  // عرض رسالة نجاح
  void showSuccessMessage(String message) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      title: Text(message),
      autoCloseDuration: const Duration(seconds: 5),
    );
  }

  // عرض رسالة خطأ
  void showErrorMessage(String message) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      title: Text(message),
      autoCloseDuration: const Duration(seconds: 5),
    );
  }

  // ========== طرق التهيئة ==========

  // تحميل البيانات الأولية (الفئات والمستويات)
  Future<void> loadData() async {
    final fetchedCategories = await fetchCategories();
    final fetchedNiveaux = await fetchNiveaux();

    if (mounted) {
      setState(() {
        categories = fetchedCategories;
        niveaux = fetchedNiveaux;
        if (categories.isNotEmpty) selectedCategory = categories.first;
        if (niveaux.isNotEmpty) selectedNiveau = niveaux.first;
      });
    }
  }

  // جلب المستويات من Firestore
  Future<List<Niveau>> fetchNiveaux() async {
    final snapshot = await FirebaseFirestore.instance.collection('niveaux').get();
    return snapshot.docs.map((doc) => Niveau(doc['name'] ?? '')).toList();
  }

  // جلب الفئات من Firestore
  Future<List<Category>> fetchCategories() async {
    final snapshot = await FirebaseFirestore.instance.collection('categories').get();
    return snapshot.docs.map((doc) => Category(doc['name'] ?? '')).toList();
  }

  // ========== طرق Cloudinary ==========

  // رفع صورة إلى Cloudinary
  Future<String?> uploadImageToCloudinary(XFile imageFile) async {
    final uri = Uri.parse("https://api.cloudinary.com/v1_1/$cloudinaryCloudName/image/upload");
    final request = http.MultipartRequest("POST", uri);

    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        await imageFile.readAsBytes(),
        filename: imageFile.name,
      ),
    );
    request.fields['upload_preset'] = cloudinaryUploadPreset;

    final response = await request.send();
    if (response.statusCode == 200) {
      final data = json.decode(await response.stream.bytesToString());
      return data['secure_url'];
    }
    return null;
  }

  // رفع فيديو إلى Cloudinary من بايتات الملف
  Future<String?> uploadVideoToCloudinaryFromBytes(Uint8List fileBytes, String fileName) async {
    final uri = Uri.parse("https://api.cloudinary.com/v1_1/$cloudinaryCloudName/video/upload");
    final request = http.MultipartRequest("POST", uri);

    request.files.add(http.MultipartFile.fromBytes('file', fileBytes, filename: fileName));
    request.fields['upload_preset'] = cloudinaryUploadPreset;

    final response = await request.send();
    if (response.statusCode == 200) {
      final data = json.decode(await response.stream.bytesToString());
      return data['secure_url'];
    }
    return null;
  }

  // ========== واجهة المستخدم ==========

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create a new course"),
        backgroundColor: Colors.blue,
      ),
      body: quiz == null ? _buildFormationForm() : _buildQuizForm(),
    );
  }

  // بناء واجهة إنشاء الدورة
  Widget _buildFormationForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildImageUploadSection(),
          const SizedBox(height: 20),
          _buildBasicInfoSection(),
          const SizedBox(height: 20),
          _buildCategorySection(),
          const SizedBox(height: 20),
          _buildVideoUploadSection(),
          if (addedVideos.isNotEmpty) _buildUploadedVideosSection(),
          const SizedBox(height: 20),
          _buildPDFUploadSection(),
          const SizedBox(height: 30),
          _buildNextButton(),
        ],
      ),
    );
  }

  // قسم رفع صورة الدورة
  Widget _buildImageUploadSection() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(
                uploadedImageUrl ?? "https://res.cloudinary.com/dehxyyd7z/image/upload/v1745104200/pqmthjt2mxry16isndbw.png",
              ),
            ),
            Text(
              uploadImage,
              style: TextStyle(
                color: uploadImage.contains("✅") ? Colors.green : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.upload, size: 30),
              onPressed: pickAndUploadImage,
            ),
          ],
        ),
      ),
    );
  }

  // قسم المعلومات الأساسية
  Widget _buildBasicInfoSection() {
    return Column(
      children: [
        TextField(
          controller: FormtionName,
          decoration: InputDecoration(
            labelText: "Course Title",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: DescriptionFormation,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: "Description",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }

  // قسم اختيار الفئة والمستوى
  Widget _buildCategorySection() {
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<Niveau>(
            value: selectedNiveau,
            items: niveaux.map((niveau) => DropdownMenuItem(
              value: niveau,
              child: Text(niveau.name),
            )).toList(),
            onChanged: (val) => setState(() => selectedNiveau = val),
            decoration: InputDecoration(
              labelText: "Level",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: DropdownButtonFormField<Category>(
            value: selectedCategory,
            items: categories.map((cat) => DropdownMenuItem(
              value: cat,
              child: Text(cat.name),
            )).toList(),
            onChanged: (val) => setState(() => selectedCategory = val),
            decoration: InputDecoration(
              labelText: "Category",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
      ],
    );
  }

  // قسم رفع الفيديوهات
  Widget _buildVideoUploadSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          TextField(
            controller: TitelVideo,
            decoration: const InputDecoration(
              labelText: "Video Title",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: DescriptionVideo,
            decoration: const InputDecoration(
              labelText: "Video Description",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  uploadVideos,
                  style: TextStyle(
                    color: uploadVideos.contains("✅") ? Colors.green :
                           uploadVideos.contains("error") ? Colors.red :
                           Colors.black,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.video_library),
                onPressed: () async {
                  final result = await FilePicker.platform.pickFiles(type: FileType.video);
                  if (result != null) {
                    setState(() {
                      selectedVideo = result.files.first;
                      uploadVideos = "Ready to upload: ${selectedVideo!.name}";
                    });
                  }
                },
              ),
            ],
          ),
          if (selectedVideo != null && !uploadVideos.contains("✅"))
            ElevatedButton(
              onPressed: _uploadVideo,
              child: const Text("Upload video"),
            ),
        ],
      ),
    );
  }

  // قسم عرض الفيديوهات المرفوعة
  Widget _buildUploadedVideosSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Uploaded videos:",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...addedVideos.map((video) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: _buildVideoLeadingIcon(video),
            title: Text(video['title']!),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(video['description']!),
                const SizedBox(height: 4),
                Text(
                  video['status'] ?? "Waiting...",
                  style: TextStyle(
                    color: _getStatusColor(video['status']),
                  ),
                ),
              ],
            ),
            trailing: _buildVideoTrailingIcons(video),
          ),
        )).toList(),
      ],
    );
  }

  // بناء أيقونة الحالة للفيديو
  Widget _buildVideoLeadingIcon(Map<String, String> video) {
    if (video['urlVideo'] == 'uploading') {
      return const SizedBox(
        width: 40,
        height: 40,
        child: CircularProgressIndicator(),
      );
    } else if (video['urlVideo']!.startsWith('http')) {
      return const Icon(Icons.video_library, color: Colors.blue);
    } else {
      return const Icon(Icons.error, color: Colors.red);
    }
  }

  // بناء أيقونات التحكم بالفيديو
  Widget _buildVideoTrailingIcons(Map<String, String> video) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (video['urlVideo']!.startsWith('http'))
          IconButton(
            icon: const Icon(Icons.play_arrow),
            onPressed: () => launchUrl(Uri.parse(video['urlVideo']!)),
          ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _removeVideo(video),
        ),
      ],
    );
  }

  // تحديد لون حالة الفيديو
  Color _getStatusColor(String? status) {
    if (status == null) return Colors.grey;
    if (status.contains('✅')) return Colors.green;
    if (status.contains('❌')) return Colors.red;
    return Colors.orange;
  }

  // قسم رفع ملف PDF
  Widget _buildPDFUploadSection() {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: pickTPFile,
          icon: const Icon(Icons.picture_as_pdf),
          label: Text(tpFile == null ? "Add PDF file": "Selected: ${tpFile!.name}"),
          style: ElevatedButton.styleFrom(
            backgroundColor: tpFile == null ? null : Colors.green[100],
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
        if (tpFile != null)
          const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              "The PDF file will be uploaded upon final saving.",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
      ],
    );
  }

  // زر التالي
  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          if (FormtionName.text.isEmpty) {
            showErrorMessage("Please enter a course title.");
            return;
          }
          
          if (addedVideos.isEmpty) {
            showErrorMessage("Please add at least one video.");
            return;
          }

          // التحقق من وجود فيديوهات قيد الرفع
          if (addedVideos.any((v) => v['urlVideo'] == 'uploading')) {
            showErrorMessage("Please wait until all videos have finished uploading.");
            return;
          }

          // التحقق من وجود فيديوهات فاشلة
          if (addedVideos.any((v) => v['status']?.contains('❌') ?? false)) {
            showErrorMessage("There are videos that failed to upload, please process them first.");
            return;
          }

          final count = await askNumberOfQuestions(context);
          if (count != null && count > 0) {
            setState(() {
              quiz = Quiz(
                uid,
                '',
                List.generate(count, (i) => Question("", ["", "", "", ""], "")),
                0,
                false,
                0,
              );
            });
          }
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        child: const Text("Next →"),
      ),
    );
  }

  // واجهة إنشاء الاختبار
  Widget _buildQuizForm() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: quiz!.questions.length,
            itemBuilder: (context, index) {
              return QuestionForm(
                question: quiz!.questions[index],
                index: index,
              );
            },
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => saveQuizAndQuestions(quiz!),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text("Save the course"),
          ),
        ),
      ],
    );
  }
}

