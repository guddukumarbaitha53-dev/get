// class ProductPostModel {
//   int? id;
//   String? title;
//   dynamic price;
//   String? description;
//   String? category;
//   String? image;
//
//   ProductPostModel(
//     this.id,
//     this.title,
//     this.price,
//     this.category,
//     this.description,
//     this.image,
//   );
//
//   static ProductPostModel fromJson(Map<String, dynamic> data) {
//     return ProductPostModel(
//       data["id"],
//       data["title"],
//       data["price"],
//       data["category"],
//       data["description"],
//       data["image"],
//     );
//   }
// }

class ProductPostModel {
  int? id;
  ProductPostModel(
      this.id
      );

  static ProductPostModel fromJson(Map<String, dynamic> data) {
    return ProductPostModel(
      data["id"]
    );
  }
}
