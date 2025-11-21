class AppLimitModel {
  final String packageName;
  final int limitMillis; // e.g., 1 hour = 3600000

  AppLimitModel({required this.packageName, required this.limitMillis});

  Map<String, dynamic> toJson() => {
    'packageName': packageName,
    'limitMillis': limitMillis,
  };

  factory AppLimitModel.fromJson(Map<String, dynamic> j) => AppLimitModel(
    packageName: j['packageName'] as String,
    limitMillis: j['limitMillis'] as int,
  );
}
