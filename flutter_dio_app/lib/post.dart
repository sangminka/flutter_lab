class Post {
  int id;
  String title;
  String body;
  int userId;

  Post.fromMap(Map<String, dynamic> m)
    : this.id = m["id"],
      this.title = m["title"],
      this.body = m["body"],
      this.userId = m["userId"];

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });
}
