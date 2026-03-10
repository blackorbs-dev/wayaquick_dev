enum Environment {
  staging(
      baseUrl: 'https://services.staging.wayapay.ng'
  ),
  prod(
    baseUrl: 'https://services.staging.wayapay.ng'
  );

  final String baseUrl;

  const Environment({
    required this.baseUrl
  });
}

extension X on Environment {
  bool get isProd => this == Environment.prod;
}
