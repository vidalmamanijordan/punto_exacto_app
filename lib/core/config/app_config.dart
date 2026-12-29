class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = 'http://192.168.145.8:8000/api';
  /* static const String apiBaseUrl = 'http://192.168.100.12:8000/api'; */

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);

  /// El chat puede tardar más (flujos de soporte, redes lentas). El
  /// servidor reconoce los reintentos, así que esperar más es seguro.
  static const Duration chatReceiveTimeout = Duration(seconds: 45);

  /// Subir una foto con internet lento puede tardar más que un mensaje.
  static const Duration uploadTimeout = Duration(seconds: 90);

  /// Distancia en metros dentro de la cual consideramos que
  /// el usuario "llegó" a su destino.
  static const double arrivalThresholdMeters = 15;

  /// Radio máximo en metros para considerar que el usuario
  /// está dentro de un campus. Si el campus más cercano supera
  /// este umbral, se reporta que no se encontró campus.
  static const double maxCampusRadiusMeters = 500.0;

  /// Tiempo máximo de espera para obtener la posición GPS.
  static const Duration locationTimeout = Duration(seconds: 8);

  /// ID de cliente OAuth "Web" de Google. Con él, Google emite un ID token
  /// cuya audiencia es nuestro backend. Es público, no un secreto.
  static const String googleServerClientId =
      '925789778595-behcglfb3ttu557sbpak7s9j94t3g2s4.apps.googleusercontent.com';
}
