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
      id: json['id'].toString(),
      softwareName: json['software_name'] ?? 'Inconnu',
      signatureHash: json['signature_hash'] ?? '',
      structurePattern:
      (json['structure_pattern'] as Map?)?.cast<String, dynamic>() ?? {},
      version: json['version'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'software_name': softwareName,
      'signature_hash': signatureHash,
      'structure_pattern': structurePattern,
      'version': version,
      'description': description,
    };
  }
}