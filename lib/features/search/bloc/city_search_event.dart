sealed class CitySearchEvent {}

class CitySearchRequestedEvent extends CitySearchEvent {
  final String cityName;

  CitySearchRequestedEvent(this.cityName);
}
