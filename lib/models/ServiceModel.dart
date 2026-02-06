class ServiceModel {
  final int id;
  final int categoryId;
  final int subcategoryId;
  final int serviceCityId;
  final String title;
  final String slug;
  final String description;
  final String image;
  final double price;
  final int isServiceOnline;
  final ServiceCity? serviceCity;
  String? imageUrl; // For mapped image URL

  ServiceModel({
    required this.id,
    required this.categoryId,
    required this.subcategoryId,
    required this.serviceCityId,
    required this.title,
    required this.slug,
    required this.description,
    required this.image,
    required this.price,
    required this.isServiceOnline,
    this.serviceCity,
    this.imageUrl,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      subcategoryId: json['subcategory_id'] ?? 0,
      serviceCityId: json['service_city_id'] ?? 0,
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      isServiceOnline: json['is_service_online'] ?? 0,
      serviceCity: json['service_city'] != null
          ? ServiceCity.fromJson(json['service_city'])
          : null,
    );
  }
}

class ServiceCity {
  final int id;
  final String serviceCity;

  ServiceCity({required this.id, required this.serviceCity});

  factory ServiceCity.fromJson(Map<String, dynamic> json) {
    return ServiceCity(
      id: json['id'] ?? 0,
      serviceCity: json['service_city'] ?? '',
    );
  }
}

class ServiceImage {
  final int id;
  final int imageId;
  final String imgUrl;

  ServiceImage({
    required this.id,
    required this.imageId,
    required this.imgUrl,
  });

  factory ServiceImage.fromJson(Map<String, dynamic> json) {
    return ServiceImage(
      id: json['id'] ?? 0,
      imageId: json['image_id'] ?? 0,
      imgUrl: json['img_url'] ?? '',
    );
  }
}
