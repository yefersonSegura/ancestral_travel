import 'dart:convert';

BlogEntitie blogEntitieFromJson(String str) =>
    BlogEntitie.fromJson(json.decode(str));

String blogEntitieToJson(BlogEntitie data) => json.encode(data.toJson());

class BlogEntitie {
  List<Post> posts;
  int totalPosts;
  int currentPage;
  int pageSize;
  int totalPages;
  bool hasPreviousPage;
  bool hasNextPage;

  BlogEntitie({
    required this.posts,
    required this.totalPosts,
    required this.currentPage,
    required this.pageSize,
    required this.totalPages,
    required this.hasPreviousPage,
    required this.hasNextPage,
  });

  factory BlogEntitie.fromJson(Map<String, dynamic> json) => BlogEntitie(
    posts: List<Post>.from(json["posts"].map((x) => Post.fromJson(x))),
    totalPosts: json["totalPosts"],
    currentPage: json["currentPage"],
    pageSize: json["pageSize"],
    totalPages: json["totalPages"],
    hasPreviousPage: json["hasPreviousPage"],
    hasNextPage: json["hasNextPage"],
  );

  Map<String, dynamic> toJson() => {
    "posts": List<dynamic>.from(posts.map((x) => x.toJson())),
    "totalPosts": totalPosts,
    "currentPage": currentPage,
    "pageSize": pageSize,
    "totalPages": totalPages,
    "hasPreviousPage": hasPreviousPage,
    "hasNextPage": hasNextPage,
  };
}

class Post {
  int postId;
  String title;
  String slug;
  String summary;
  String featuredImageUrl;
  String category;
  List<String> tags;
  int viewCount;
  DateTime publishedAt;
  Author author;
  int readingTimeMinutes;

  Post({
    required this.postId,
    required this.title,
    required this.slug,
    required this.summary,
    required this.featuredImageUrl,
    required this.category,
    required this.tags,
    required this.viewCount,
    required this.publishedAt,
    required this.author,
    required this.readingTimeMinutes,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    postId: json["postId"],
    title: json["title"],
    slug: json["slug"],
    summary: json["summary"],
    featuredImageUrl: json["featuredImageUrl"],
    category: json["category"],
    tags: List<String>.from(json["tags"].map((x) => x)),
    viewCount: json["viewCount"],
    publishedAt: DateTime.parse(json["publishedAt"]),
    author: Author.fromJson(json["author"]),
    readingTimeMinutes: json["readingTimeMinutes"],
  );

  Map<String, dynamic> toJson() => {
    "postId": postId,
    "title": title,
    "slug": slug,
    "summary": summary,
    "featuredImageUrl": featuredImageUrl,
    "category": category,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "viewCount": viewCount,
    "publishedAt": publishedAt.toIso8601String(),
    "author": author.toJson(),
    "readingTimeMinutes": readingTimeMinutes,
  };
}

class Author {
  int adminUserId;
  String name;

  Author({required this.adminUserId, required this.name});

  factory Author.fromJson(Map<String, dynamic> json) =>
      Author(adminUserId: json["adminUserId"], name: json["name"]);

  Map<String, dynamic> toJson() => {"adminUserId": adminUserId, "name": name};
}

class QueryBlog {
  final int page;
  final int pagueSize;
  final String? category;
  final String? tag;
  final String? search;
  QueryBlog({
    this.page = 1,
    this.pagueSize = 10,
    this.tag,
    this.category,
    this.search,
  });
}
