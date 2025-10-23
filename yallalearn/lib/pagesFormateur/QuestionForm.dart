import 'package:flutter/material.dart';
import 'package:yallalearn/modele/Category.dart';
import 'package:yallalearn/modele/quizQestion.dart';
import 'package:yallalearn/pagesFormateur/CustomTextFaild.dart';


class QuestionForm extends StatefulWidget {
  final Question question;
  final int index;

  const QuestionForm({required this.question, required this.index});

  @override
  State<QuestionForm> createState() => _QuestionFormState();
}

class _QuestionFormState extends State<QuestionForm> {
  late TextEditingController questionController;
  late TextEditingController optionAController;
  late TextEditingController optionBController;
  late TextEditingController optionCController;
  late TextEditingController optionDController;
  int correctOptionIndex = 0;

  @override
  void initState() {
    super.initState();

    // كنترولر ديال السؤال
    questionController = TextEditingController(text: widget.question.text);

    // نجهزو كنترولرات كل اختيار على حدة
    optionAController = TextEditingController(
      text:
          widget.question.options.length > 0 ? widget.question.options[0] : '',
    );
    optionBController = TextEditingController(
      text:
          widget.question.options.length > 1 ? widget.question.options[1] : '',
    );
    optionCController = TextEditingController(
      text:
          widget.question.options.length > 2 ? widget.question.options[2] : '',
    );
    optionDController = TextEditingController(
      text:
          widget.question.options.length > 3 ? widget.question.options[3] : '',
    );

    // تحديد الجواب الصحيح من الاختيارات
    correctOptionIndex = widget.question.options.indexOf(
      widget.question.correct,
    );
    if (correctOptionIndex == -1) correctOptionIndex = 0;
  }

  @override
  void dispose() {
    questionController.dispose();
    optionAController.dispose();
    optionBController.dispose();
    optionCController.dispose();
    optionDController.dispose();
    super.dispose();
  }

  void updateQuestionModel() {
    // تحديث البيانات داخل الكائن الأصلي
    widget.question.text = questionController.text;

    widget.question.options = [
      optionAController.text,
      optionBController.text,
      optionCController.text,
      optionDController.text,
    ];

    // نحطو الجواب الصحيح من الاختيارات حسب الإندكس
    widget.question.correct = widget.question.options[correctOptionIndex];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 169, 169, 169),
      margin: EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${widget.index + 1}",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 10),

            // السؤال
            CustomTextFaild(
              TextHint: "Entrer la question",
              myController: questionController,
              onChanged: (_) => updateQuestionModel(),
            ),

            SizedBox(height: 10),

            // كل اختيار بوحدو
            CustomTextFaild(
              TextHint: "Option A",
              myController: optionAController,
              onChanged: (_) => updateQuestionModel(),
            ),
            SizedBox(height: 10),

            CustomTextFaild(
              TextHint: "Option B",
              myController: optionBController,
              onChanged: (_) => updateQuestionModel(),
            ),
            SizedBox(height: 10),

            CustomTextFaild(
              TextHint: "Option C",
              myController: optionCController,
              onChanged: (_) => updateQuestionModel(),
            ),
            SizedBox(height: 10),

            CustomTextFaild(
              TextHint: "Option D",
              myController: optionDController,
              onChanged: (_) => updateQuestionModel(),
            ),
            SizedBox(height: 15),

            // السبينر لاختيار الجواب الصحيح
            Text("Bonne réponse", style: TextStyle(color: Colors.white)),
            SizedBox(height: 6),
            DropdownButtonFormField<int>(
              value: correctOptionIndex,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: [
                DropdownMenuItem(value: 0, child: Text("A")),
                DropdownMenuItem(value: 1, child: Text("B")),
                DropdownMenuItem(value: 2, child: Text("C")),
                DropdownMenuItem(value: 3, child: Text("D")),
              ],
              onChanged: (val) {
                setState(() {
                  correctOptionIndex = val!;
                  updateQuestionModel();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
