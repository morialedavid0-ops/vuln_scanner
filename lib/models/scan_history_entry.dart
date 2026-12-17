class ScanHistoryEntry {
  final String folderName;
  final String folderPath;
  final bool vulnerable;
  final String? matchedSoftware;
  final DateTime scannedAt;

  var totalAnalyzed;

  ScanHistoryEntry({
    required this.folderName,
    required this.folderPath,
    required this.vulnerable,
    this.matchedSoftware,
    required this.scannedAt,
  });

  Map<String, dynamic> toJson() => {
    'folderName': folderName,
    'folderPath': folderPath,
    'vulnerable': vulnerable,
    'matchedSoftware': matchedSoftware,
    'scannedAt': scannedAt.toIso8601String(),
  };

  factory ScanHistoryEntry.fromJson(Map<String, dynamic> json) =>
      ScanHistoryEntry(
        folderName: json['folderName'] ?? '',
        folderPath: json['folderPath'] ?? '',
        vulnerable: json['vulnerable'] ?? false,
        matchedSoftware: json['matchedSoftware'],
        scannedAt:
        DateTime.tryParse(json['scannedAt'] ?? '') ?? DateTime.now(),
      );

  DateTime? get date => null;

  get vulnerableCount => null;

  get safeCount => null;
}
