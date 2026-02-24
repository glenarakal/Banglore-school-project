class FeeStructure {
  final String id;
  final int annualFee;
  final int admissionFee;
  final int transportationFee;
  final int tuitionFee;
  final int booksFee;
  final String description;

  FeeStructure({
    required this.id,
    required this.annualFee,
    required this.admissionFee,
    required this.transportationFee,
    required this.tuitionFee,
    required this.booksFee,
    required this.description,
  });

  factory FeeStructure.fromJson(Map<String, dynamic> json) {
    return FeeStructure(
      id: json['id'],
      annualFee: json['annualFee'],
      admissionFee: json['admissionFee'],
      transportationFee: json['transportationFee'],
      tuitionFee: json['tuitionFee'],
      booksFee: json['booksFee'],
      description: json['description'],
    );
  }
}

class SchoolInfrastructure {
  final String campusSize;
  final int classrooms;
  final bool hasLaboratories;
  final bool hasLibrary;
  // Add more fields as needed

  SchoolInfrastructure({
    required this.campusSize,
    required this.classrooms,
    required this.hasLaboratories,
    required this.hasLibrary,
  });

  factory SchoolInfrastructure.fromJson(Map<String, dynamic> json) {
    return SchoolInfrastructure(
      campusSize: json['campusSize'],
      classrooms: json['classrooms'],
      hasLaboratories: json['hasLaboratories'],
      hasLibrary: json['hasLibrary'],
    );
  }
}
