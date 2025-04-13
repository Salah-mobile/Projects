enum UserRole { admin, student, formateur }

class YallaLearn {
  final User admin;
  final List<User> users;
  final List<Category> categories;
  final List<Formation> formations;

  YallaLearn(this.admin, this.users, this.categories, this.formations);

  void addUser(User user) {
    if (!users.contains(user)) users.add(user);
  }

  void removeUser(User user) {
    users.remove(user);
  }

  void addCategory(Category category) {
    if (!categories.contains(category)) categories.add(category);
  }

  void removeCategory(Category category) {
    categories.remove(category);
  }

  void addFormation(Formation formation) {
    if (!formations.contains(formation)) formations.add(formation);
  }

  void removeFormation(Formation formation) {
    formations.remove(formation);
  }
}

class User {
  int id;
  String username;
  String email;
  DateTime dateCreation;
  UserRole role;
  List<Formation> formationsInscrit;
  List<Formation> formationsPublie;

  User(
    this.id,
    this.username,
    this.email,
    this.role,
    this.dateCreation, {
    this.formationsInscrit = const [],
    this.formationsPublie = const [],
  });

  void addFormationInscrit(Formation form) {
    if (!formationsInscrit.contains(form)) formationsInscrit.add(form);
  }

  void removeFormationInscrit(Formation form) {
    formationsInscrit.remove(form);
  }

  void addFormationPublie(Formation form) {
    if (!formationsPublie.contains(form)) formationsPublie.add(form);
  }

  void removeFormationPublie(Formation form) {
    formationsPublie.remove(form);
  }
}

class Category {
  final int id;
  final String name;
  Category(this.id, this.name);
}

class Formation {
  String? id;
  int like = 0;
  List<User> usersInscrit;
  final String title;
  final int categoryId;
  final String description;
  final String imageUrl;
  final int formateurId;
  Course? course;

  Formation(
    this.id,
    this.title,
    this.categoryId,
    this.description,
    this.imageUrl,
    this.formateurId,
    this.course, {
    this.usersInscrit = const [],
    this.like = 0,
  });

  void addUser(User user) {
    if (!usersInscrit.contains(user)) usersInscrit.add(user);
  }

  void doLike() {
    like++;
  }
}

class Course {
  List<Video> videos;

  Course({this.videos = const []});

  void addVideo(Video video) {
    videos.add(video);
  }
}

class Video {
  final String urlVideo;
  List<Comment> comments;

  Video(this.urlVideo, {this.comments = const []});

  void addComment(Comment comment) {
    comments.add(comment);
  }
}

class Comment {
  final String text;
  final String userImageUrl;
  final DateTime date;
  int like;
  int dislike;

  Comment(this.text, this.userImageUrl, this.date, {this.like = 0, this.dislike = 0});

  void doLike() {
    like++;
  }

  void doDislike() {
    dislike++;
  }
}

class Quiz {
  int id;
  int userId;
  int formationId;
  List<Question> questions;
  List<Answer> answers;
  int score;
  bool reussit;
  int certifId;

  Quiz(
    this.id,
    this.userId,
    this.formationId,
    this.questions,
    this.answers,
    this.score,
    this.reussit,
    this.certifId,
  );
}

class Question {
  int id;
  String text;
  int quizId;
  String correct;
  List<String> options;

  Question(this.id, this.quizId, this.text, this.options, this.correct);
}

class Answer {
  int id;
  int userId;
  int questionId;
  String answer;
  String correct;

  Answer(this.id, this.userId, this.questionId, this.answer, this.correct);
}

class Certificate {
  int id;
  int userId;
  int formationId;
  int score;
  String description;

  Certificate(this.id, this.userId, this.formationId, this.description, this.score);
}
