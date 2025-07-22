abstract class RemoteServicesEvent {
  const RemoteServicesEvent();
}

class FetchServices extends RemoteServicesEvent {
  const FetchServices();
}

class SearchServices extends RemoteServicesEvent {
  final String field;
  final String value;
  const SearchServices({required this.field, required this.value});
}
