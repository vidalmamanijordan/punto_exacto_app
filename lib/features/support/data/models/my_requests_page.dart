import 'my_request.dart';

/// Una página de la lista de solicitudes.
class MyRequestsPage {
  final List<MyRequest> items;
  final int currentPage;
  final int lastPage;

  const MyRequestsPage({
    required this.items,
    required this.currentPage,
    required this.lastPage,
  });
}
