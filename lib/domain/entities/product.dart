class Product {
  final String nameProduct;
  final String authorProduct;
  final String imageURL;
  final double priceProduct;
  final double ratingProduct;
  final double studentsEnrolled;
  final String description;
  final String lectures;          // schimbat din double în String
  final String learningTime;      // schimbat din double în String
  final String typeCertification;
  final List<String> skills;

  Product({
    required this.authorProduct,
    required this.nameProduct,
    required this.imageURL,
    required this.priceProduct,
    required this.ratingProduct,
    required this.description,
    required this.learningTime,
    required this.lectures,
    required this.skills,
    required this.studentsEnrolled,
    required this.typeCertification,
  });


}