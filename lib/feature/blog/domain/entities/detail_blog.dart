import 'dart:convert';

DetailBlog detailBlogFromJson(String str) => DetailBlog.fromJson(json.decode(str));

String detailBlogToJson(DetailBlog data) => json.encode(data.toJson());

class DetailBlog {
    int postId;
    String title;
    String slug;
    String summary;
    String content;
    String featuredImageUrl;
    String category;
    List<String> tags;
    int viewCount;
    DateTime publishedAt;
    Author author;
    int readingTimeMinutes;
    String metaDescription;
    String metaKeywords;
    List<dynamic> relatedPosts;

    DetailBlog({
        required this.postId,
        required this.title,
        required this.slug,
        required this.summary,
        required this.content,
        required this.featuredImageUrl,
        required this.category,
        required this.tags,
        required this.viewCount,
        required this.publishedAt,
        required this.author,
        required this.readingTimeMinutes,
        required this.metaDescription,
        required this.metaKeywords,
        required this.relatedPosts,
    });

    factory DetailBlog.fromJson(Map<String, dynamic> json) => DetailBlog(
        postId: json["postId"],
        title: json["title"],
        slug: json["slug"],
        summary: json["summary"],
        content: json["content"],
        featuredImageUrl: json["featuredImageUrl"],
        category: json["category"],
        tags: List<String>.from(json["tags"].map((x) => x)),
        viewCount: json["viewCount"],
        publishedAt: DateTime.parse(json["publishedAt"]),
        author: Author.fromJson(json["author"]),
        readingTimeMinutes: json["readingTimeMinutes"],
        metaDescription: json["metaDescription"],
        metaKeywords: json["metaKeywords"],
        relatedPosts: List<dynamic>.from(json["relatedPosts"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "postId": postId,
        "title": title,
        "slug": slug,
        "summary": summary,
        "content": content,
        "featuredImageUrl": featuredImageUrl,
        "category": category,
        "tags": List<dynamic>.from(tags.map((x) => x)),
        "viewCount": viewCount,
        "publishedAt": publishedAt.toIso8601String(),
        "author": author.toJson(),
        "readingTimeMinutes": readingTimeMinutes,
        "metaDescription": metaDescription,
        "metaKeywords": metaKeywords,
        "relatedPosts": List<dynamic>.from(relatedPosts.map((x) => x)),
    };
}

class Author {
    int adminUserId;
    String name;

    Author({
        required this.adminUserId,
        required this.name,
    });

    factory Author.fromJson(Map<String, dynamic> json) => Author(
        adminUserId: json["adminUserId"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "adminUserId": adminUserId,
        "name": name,
    };
}
