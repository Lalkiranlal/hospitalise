class Doctor {
  final String id;
  final String name;
  final String specialization;
  final double rating;
  final int reviews;
  final String experience;
  final String imageUrl;
  final bool isAvailable;
  final String biography;
  final double consultationFee;
  final String? email;
  final String? password;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.imageUrl,
    this.isAvailable = true,
    required this.biography,
    required this.consultationFee,
    this.email,
    this.password,
  });
}
