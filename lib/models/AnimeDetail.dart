// To parse this JSON data, do
//
//     final animeDetail = animeDetailFromJson(jsonString);

import 'dart:convert';

class AnimeDetailResponse {
  AnimeDetailResponse({
    required this.data,
  });

  AnimeDetail data;

  factory AnimeDetailResponse.fromRawJson(String str) => AnimeDetailResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AnimeDetailResponse.fromJson(Map<String, dynamic> json) => AnimeDetailResponse(
        data: AnimeDetail.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class AnimeDetail {
  AnimeDetail({
    required this.malId,
    required this.url,
    required this.images,
    required this.trailer,
    required this.title,
    this.titleEnglish,
    this.titleJapanese,
    this.titleSynonyms,
    this.type,
    this.source,
    this.episodes,
    this.status,
    this.airing,
    this.aired,
    this.duration,
    this.rating,
    this.score,
    this.scoredBy,
    this.rank,
    this.popularity,
    this.members,
    this.favorites,
    this.synopsis,
    this.background,
    this.season,
    this.year,
    this.broadcast,
    this.relations,
    this.producers,
    this.licensors,
    this.studios,
    this.genres,
    this.themes,
  });

  int malId;
  String url;
  Images images;
  Trailer trailer;
  String title;
  String? titleEnglish;
  String? titleJapanese;
  List<String>? titleSynonyms;
  String? type;
  String? source;
  int? episodes;
  String? status;
  bool? airing;
  Aired? aired;
  String? duration;
  String? rating;
  double? score;
  int? scoredBy;
  int? rank;
  int? popularity;
  int? members;
  int? favorites;
  String? synopsis;
  String? background;
  String? season;
  int? year;
  Broadcast? broadcast;
  List<Relation>? relations;
  List<Producer>? producers;
  List<Producer>? licensors;
  List<Producer>? studios;
  List<Genre>? genres;
  List<Genre>? themes;

  // Helper getters for backwards compatibility
  String get imageUrl => images.jpg.imageUrl ?? '';
  String get trailerUrl => trailer.url ?? '';
  String get premiered => season != null && year != null ? '$season $year' : '';
  Related get related => Related(relations: relations ?? []);
  List<String> get openingThemes => [];
  List<String> get endingThemes => [];

  factory AnimeDetail.fromRawJson(String str) {
    final json = jsonDecode(str);
    if (json.containsKey("data")) {
      return AnimeDetailResponse.fromJson(json).data;
    }
    return AnimeDetail.fromJson(json);
  }

  String toRawJson() => json.encode(toJson());

  factory AnimeDetail.fromJson(Map<String, dynamic> json) => AnimeDetail(
        malId: json["mal_id"],
        url: json["url"],
        images: Images.fromJson(json["images"]),
        trailer: Trailer.fromJson(json["trailer"] ?? {}),
        title: json["title"],
        titleEnglish: json["title_english"],
        titleJapanese: json["title_japanese"],
        titleSynonyms: json["title_synonyms"] != null ? List<String>.from(json["title_synonyms"]) : null,
        type: json["type"],
        source: json["source"],
        episodes: json["episodes"],
        status: json["status"],
        airing: json["airing"],
        aired: json["aired"] != null ? Aired.fromJson(json["aired"]) : null,
        duration: json["duration"],
        rating: json["rating"],
        score: json["score"]?.toDouble(),
        scoredBy: json["scored_by"],
        rank: json["rank"],
        popularity: json["popularity"],
        members: json["members"],
        favorites: json["favorites"],
        synopsis: json["synopsis"],
        background: json["background"],
        season: json["season"],
        year: json["year"],
        broadcast: json["broadcast"] != null ? Broadcast.fromJson(json["broadcast"]) : null,
        relations: json["relations"] != null ? List<Relation>.from(json["relations"].map((x) => Relation.fromJson(x))) : null,
        producers: json["producers"] != null ? List<Producer>.from(json["producers"].map((x) => Producer.fromJson(x))) : null,
        licensors: json["licensors"] != null ? List<Producer>.from(json["licensors"].map((x) => Producer.fromJson(x))) : null,
        studios: json["studios"] != null ? List<Producer>.from(json["studios"].map((x) => Producer.fromJson(x))) : null,
        genres: json["genres"] != null ? List<Genre>.from(json["genres"].map((x) => Genre.fromJson(x))) : null,
        themes: json["themes"] != null ? List<Genre>.from(json["themes"].map((x) => Genre.fromJson(x))) : null,
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "url": url,
        "images": images.toJson(),
        "trailer": trailer.toJson(),
        "title": title,
        "title_english": titleEnglish,
        "title_japanese": titleJapanese,
        "title_synonyms": titleSynonyms,
        "type": type,
        "source": source,
        "episodes": episodes,
        "status": status,
        "airing": airing,
        "aired": aired?.toJson(),
        "duration": duration,
        "rating": rating,
        "score": score,
        "scored_by": scoredBy,
        "rank": rank,
        "popularity": popularity,
        "members": members,
        "favorites": favorites,
        "synopsis": synopsis,
        "background": background,
        "season": season,
        "year": year,
        "broadcast": broadcast?.toJson(),
        "relations": relations?.map((x) => x.toJson()).toList(),
        "producers": producers?.map((x) => x.toJson()).toList(),
        "licensors": licensors?.map((x) => x.toJson()).toList(),
        "studios": studios?.map((x) => x.toJson()).toList(),
        "genres": genres?.map((x) => x.toJson()).toList(),
        "themes": themes?.map((x) => x.toJson()).toList(),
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

class Trailer {
  Trailer({
    this.youtubeId,
    this.url,
    this.embedUrl,
  });

  String? youtubeId;
  String? url;
  String? embedUrl;

  factory Trailer.fromJson(Map<String, dynamic> json) => Trailer(
        youtubeId: json["youtube_id"],
        url: json["url"],
        embedUrl: json["embed_url"],
      );

  Map<String, dynamic> toJson() => {
        "youtube_id": youtubeId,
        "url": url,
        "embed_url": embedUrl,
      };
}

class Aired {
  Aired({
    this.from,
    this.to,
    this.prop,
  });

  DateTime? from;
  DateTime? to;
  Prop? prop;

  String get string => from != null ? from.toString() : '';

  factory Aired.fromJson(Map<String, dynamic> json) => Aired(
        from: json["from"] != null ? DateTime.parse(json["from"]) : null,
        to: json["to"] != null ? DateTime.parse(json["to"]) : null,
        prop: json["prop"] != null ? Prop.fromJson(json["prop"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "from": from?.toIso8601String(),
        "to": to?.toIso8601String(),
        "prop": prop?.toJson(),
      };
}

class Prop {
  Prop({
    this.from,
    this.to,
  });

  DateDetails? from;
  DateDetails? to;

  factory Prop.fromJson(Map<String, dynamic> json) => Prop(
        from: json["from"] != null ? DateDetails.fromJson(json["from"]) : null,
        to: json["to"] != null ? DateDetails.fromJson(json["to"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "from": from?.toJson(),
        "to": to?.toJson(),
      };
}

class DateDetails {
  DateDetails({
    this.day,
    this.month,
    this.year,
  });

  int? day;
  int? month;
  int? year;

  factory DateDetails.fromJson(Map<String, dynamic> json) => DateDetails(
        day: json["day"],
        month: json["month"],
        year: json["year"],
      );

  Map<String, dynamic> toJson() => {
        "day": day,
        "month": month,
        "year": year,
      };
}

class Broadcast {
  Broadcast({
    this.day,
    this.time,
    this.timezone,
    this.string,
  });

  String? day;
  String? time;
  String? timezone;
  String? string;

  factory Broadcast.fromJson(Map<String, dynamic> json) => Broadcast(
        day: json["day"],
        time: json["time"],
        timezone: json["timezone"],
        string: json["string"],
      );

  Map<String, dynamic> toJson() => {
        "day": day,
        "time": time,
        "timezone": timezone,
        "string": string,
      };
}

class Relation {
  Relation({
    required this.relation,
    required this.entry,
  });

  String relation;
  List<RelationEntry> entry;

  factory Relation.fromJson(Map<String, dynamic> json) => Relation(
        relation: json["relation"],
        entry: List<RelationEntry>.from(json["entry"].map((x) => RelationEntry.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "relation": relation,
        "entry": entry.map((x) => x.toJson()).toList(),
      };
}

class RelationEntry {
  RelationEntry({
    required this.malId,
    required this.type,
    required this.name,
    required this.url,
  });

  int malId;
  String type;
  String name;
  String url;

  factory RelationEntry.fromJson(Map<String, dynamic> json) => RelationEntry(
        malId: json["mal_id"],
        type: json["type"],
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "type": type,
        "name": name,
        "url": url,
      };
}

// Backwards compatibility wrapper
class Related {
  Related({
    required this.relations,
  });

  List<Relation> relations;

  List<Genre>? get adaptation => _getRelationEntries("Adaptation");
  List<Genre>? get sideStory => _getRelationEntries("Side story");
  List<Genre>? get summary => _getRelationEntries("Summary");
  List<Genre>? get prequel => _getRelationEntries("Prequel");
  List<Genre>? get sequel => _getRelationEntries("Sequel");
  List<Genre>? get other => _getRelationEntries("Other");

  List<Genre>? _getRelationEntries(String relationType) {
    final relation = relations.where((r) => r.relation == relationType).firstOrNull;
    if (relation == null) return null;
    return relation.entry.map((e) => Genre(
      malId: e.malId,
      type: e.type,
      name: e.name,
      url: e.url,
    )).toList();
  }

  Map<String, dynamic> toJson() => {};
}

class Producer {
  Producer({
    required this.malId,
    required this.type,
    required this.name,
    required this.url,
  });

  int malId;
  String type;
  String name;
  String url;

  factory Producer.fromJson(Map<String, dynamic> json) => Producer(
        malId: json["mal_id"],
        type: json["type"],
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "type": type,
        "name": name,
        "url": url,
      };
}

class Genre {
  Genre({
    required this.malId,
    required this.type,
    required this.name,
    required this.url,
  });

  int malId;
  String type;
  String name;
  String url;

  factory Genre.fromJson(Map<String, dynamic> json) => Genre(
        malId: json["mal_id"],
        type: json["type"],
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "type": type,
        "name": name,
        "url": url,
      };
}

extension FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull {
    final iterator = this.iterator;
    if (iterator.moveNext()) {
      return iterator.current;
    }
    return null;
  }
}
