class Waterfall {
  final String id;
  final String name;
  final String localTerm; // Sampuran, Curup, Sarasah
  final String province;
  final String regency;
  final String fullAddress;
  final int heightMeters;
  final String heightNote;
  final int elevationMdpl;
  final String accessibility; // Mudah, Sedang, Sulit
  final String terrainCharacteristic;
  final String estimatedTrek;
  final String description;
  final List<String> facilities;
  final String imageUrl;

  const Waterfall({
    required this.id,
    required this.name,
    required this.localTerm,
    required this.province,
    required this.regency,
    required this.fullAddress,
    required this.heightMeters,
    this.heightNote = '',
    required this.elevationMdpl,
    required this.accessibility,
    required this.terrainCharacteristic,
    required this.estimatedTrek,
    required this.description,
    required this.facilities,
    required this.imageUrl,
  });
}