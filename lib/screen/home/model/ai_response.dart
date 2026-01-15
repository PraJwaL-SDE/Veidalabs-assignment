class AiResource {
  final String id;
  final AiResourceType type;
  final String title;
  final String subtitle;
  final String url;
  final String? thumbnail;

  AiResource({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.url,
    this.thumbnail,
  });

  factory AiResource.fromJson(Map<String, dynamic> json) {
    return AiResource(
      id: json['id'],
      type: AiResourceTypeExtension.fromString(json['type']),
      title: json['title'],
      subtitle: json['subtitle'],
      url: json['url'],
      thumbnail: json['thumbnail'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'title': title,
      'subtitle': subtitle,
      'url': url,
      'thumbnail': thumbnail,
    };
  }
}

enum AiResourceType {
  powerpoint,
  youtube,
  pdf,
  link,
  image,
  file,
}

extension AiResourceTypeExtension on AiResourceType {
  static AiResourceType fromString(String value) {
    switch (value) {
      case 'powerpoint':
        return AiResourceType.powerpoint;
      case 'youtube':
        return AiResourceType.youtube;
      case 'pdf':
        return AiResourceType.pdf;
      case 'image':
        return AiResourceType.image;
      case 'file':
        return AiResourceType.file;
      default:
        return AiResourceType.link;
    }
  }
}

class AiMeta {
  final String model;
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;
  final int latencyMs;
  final bool fromCache;

  AiMeta({
    required this.model,
    required this.promptTokens,
    required this.completionTokens,
    required this.totalTokens,
    required this.latencyMs,
    required this.fromCache,
  });

  factory AiMeta.fromJson(Map<String, dynamic> json) {
    return AiMeta(
      model: json['model'] ?? '',
      promptTokens: json['prompt_tokens'] ?? 0,
      completionTokens: json['completion_tokens'] ?? 0,
      totalTokens: json['total_tokens'] ?? 0,
      latencyMs: json['latency_ms'] ?? 0,
      fromCache: json['from_cache'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'model': model,
      'prompt_tokens': promptTokens,
      'completion_tokens': completionTokens,
      'total_tokens': totalTokens,
      'latency_ms': latencyMs,
      'from_cache': fromCache,
    };
  }
}
