// To parse this JSON data, do
//
//     final animeSearchResults = animeSearchResultsFromJson(jsonString);

import 'dart:convert';

class AnimeSearchResults {
  AnimeSearchResults({
    required this.pagination,
    required this.data,
  });

  Pagination pagination;
  List<Result> data;

  factory AnimeSearchResults.fromRawJson(String str) => AnimeSearchResults.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AnimeSearchResults.fromJson(Map<String, dynamic> json) => AnimeSearchResults(
        pagination: Pagination.fromJson(json["pagination"]),
        data: List<Result>.from(json["data"].map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "pagination": pagination.toJson(),
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };

  // Helper getter for backwards compatibility
  List<Result> get results => data;
  int get lastPage => pagination.lastVisiblePage;
}

class Pagination {
  Pagination({
    required this.lastVisiblePage,
    required this.hasNextPage,
    required this.currentPage,
  });

  int lastVisiblePage;
  bool hasNextPage;
  int currentPage;

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        lastVisiblePage: json["last_visible_page"] ?? 1,
        hasNextPage: json["has_next_page"] ?? false,
        currentPage: json["current_page"] ?? 1,
      );

  Map<String, dynamic> toJson() => {
        "last_visible_page": lastVisiblePage,
        "has_next_page": hasNextPage,
        "current_page": currentPage,
      };
}

class Result {
  Result({
    required this.malId,
    required this.url,
    required this.images,
    required this.title,
    this.airing,
    this.synopsis,
    this.type,
    this.episodes,
    this.score,
    this.aired,
    this.members,
    this.rating,
  });

  int malId;
  String url;
  Images images;
  String title;
  bool? airing;
  String? synopsis;
  String? type;
  int? episodes;
  double? score;
  Aired? aired;
  int? members;
  String? rating;

  // Helper getter for backwards compatibility
  String get imageUrl => images.jpg.imageUrl ?? '';

  factory Result.fromRawJson(String str) => Result.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        malId: json["mal_id"],
        url: json["url"],
        images: Images.fromJson(json["images"]),
        title: json["title"],
        airing: json["airing"],
        synopsis: json["synopsis"],
        type: json["type"],
        episodes: json["episodes"],
        score: json["score"]?.toDouble(),
        aired: json["aired"] != null ? Aired.fromJson(json["aired"]) : null,
        members: json["members"],
        rating: json["rating"],
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "url": url,
        "images": images.toJson(),
        "title": title,
        "airing": airing,
        "synopsis": synopsis,
        "type": type,
        "episodes": episodes,
        "score": score,
        "aired": aired?.toJson(),
        "members": members,
        "rating": rating,
      };
}

class Images {
  Images({
    required this.jpg,
    required this.webp,
  });

  ImageFormat jpg;
  ImageFormat webp;

  factory Images.fromJson(Map<String, dynamic> json) => Images(
        jpg: ImageFormat.fromJson(json["jpg"]),
        webp: ImageFormat.fromJson(json["webp"]),
      );

  Map<String, dynamic> toJson() => {
        "jpg": jpg.toJson(),
        "webp": webp.toJson(),
      };
}

class ImageFormat {
  ImageFormat({
    this.imageUrl,
    this.smallImageUrl,
    this.largeImageUrl,
  });

  String? imageUrl;
  String? smallImageUrl;
  String? largeImageUrl;

  factory ImageFormat.fromJson(Map<String, dynamic> json) => ImageFormat(
        imageUrl: json["image_url"],
        smallImageUrl: json["small_image_url"],
        largeImageUrl: json["large_image_url"],
      );

  Map<String, dynamic> toJson() => {
        "image_url": imageUrl,
        "small_image_url": smallImageUrl,
        "large_image_url": largeImageUrl,
      };
}

class Aired {
  Aired({
    this.from,
    this.to,
  });

  DateTime? from;
  DateTime? to;

  factory Aired.fromJson(Map<String, dynamic> json) => Aired(
        from: json["from"] != null ? DateTime.parse(json["from"]) : null,
        to: json["to"] != null ? DateTime.parse(json["to"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "from": from?.toIso8601String(),
        "to": to?.toIso8601String(),
      };
}

