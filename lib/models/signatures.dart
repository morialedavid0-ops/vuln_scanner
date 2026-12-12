class Signature {
  final String id;
  final String softwareName;
  final String signatureHash;
  final Map<String, dynamic> structurePattern;
  final String? version;
  final String? description;

  Signature({
    required this.id,
    required this.softwareName,
    required this.signatureHash,
    required this.structurePattern,
    this.version,
    this.description,
  });

  factory Signature.fromJson(Map<String, dynamic> json) {
    return Signature(
      id: json['id'] as String,
      softwareName: json['software_name'] as String,
      signatureHash: json['signature_hash'] as String,
      structurePattern: Map<String, dynamic>.from(json['structure_pattern']),
      version: json['version'] as String?,
      description: json['description'] as String?,
    );
  }
}
