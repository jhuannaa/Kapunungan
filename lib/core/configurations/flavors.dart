enum Flavor {
  qat,
  uat,
  prod,
}

class F {
  static Flavor? appFlavor;

  static String get name =>
      appFlavor.toString().split('.').last.toUpperCase();
}
