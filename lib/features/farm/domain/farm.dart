class Farm {
  final String id;
  final String farmName;
  final String ownerName;
  final String location;
  final bool isPartner;

  Farm({
    required this.id,
    required this.farmName,
    required this.ownerName,
    required this.location,
    required this.isPartner,
  });

  factory Farm.fromJson(Map<String, dynamic> json) {
    return Farm(
      id: json['id'].toString(),
      farmName: json['farmName']?.toString() ?? '',
      ownerName: json['ownerName']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      isPartner: json['isPartner'] == true,
    );
  }
}
