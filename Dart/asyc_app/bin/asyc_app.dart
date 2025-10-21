import 'dart:async';

List<String> fetchCityList() {
  print("[SIMULATED NETWORK I/O]");
  return ['Bangkok', 'Beijing', 'Cairo', 'Delhi', 'Guangzhou', 'Jakarta', 'Kolkāta', 'Manila', 'Mexico City', 'Moscow', 'Mumbai', 'New York', 'São Paulo', 'Seoul', 'Shanghai', 'Tokyo'];
}

Future<List<String>> fetchSlowCityList() async {
  print("Loading...");
  await Future.delayed(Duration(seconds: 2));
  return fetchCityList();
}

void printCities(List<String> cities) {
  print("Cities:");
  for (final city in cities) {
    print("   " + city);
  }
}

Stream<String> loadCityStream() async* {
  for(final city in fetchCityList()) {
    await Future.delayed(Duration(milliseconds: 75));
    yield city;
  }
}

int calculatePopulationOf(String city) {
  final populations = {'Tokyo': 37274000, 'Delhi': 32065760, 'Shanghai': 28516904, 'São Paulo': 22429800, 'Mexico City': 22085140, 'Cairo': 21750020, 'Beijing': 21333332, 'Mumbai': 20961472, 'Kolkāta': 15133888, 'Manila': 14406059, 'Guangzhou': 13964274, 'Moscow': 12640818, 'Jakarta': 11074811, 'Bangkok': 10899698, 'Seoul': 9975709, 'London': 9540576, 'New York': 8177025};
  return populations[city] ?? -1;
}

Future<int> slowCalculatePopulationOf(String city) async {
  final result = calculatePopulationOf(city);
  await Future.delayed(Duration(seconds: 2));
  return result;
}

class LoginError implements Exception{}

Stream<String> failingStream() async* {
  throw LoginError();
}

void mainSync() {
  print("Welcome to the Cities program!");
  final cities = fetchCityList();
  printCities(cities);
}

void mainAsync() async { // 👀 async
  print("Welcome to the Cities program!");
  final cities = await fetchSlowCityList(); // 👀 await
  printCities(cities);
}

void mainStream() async {
  await for (final city in loadCityStream()) {
    print(city);
  }
}

void mainStreamOperations() async {
  print("CITY: POPULATION");    
  loadCityStream()
    .map((city) => "$city: " + calculatePopulationOf(city).toString())
    .forEach(print);

  loadCityStream()
    .map(calculatePopulationOf)
    .reduce((value, element) => value + element)
    .then((total) => print("Total known population: $total"));
}

void mainBrodacastStreams() async {
  final stream = loadCityStream().asBroadcastStream();

  print("CITY: POPULATION");    
  stream
    .map((city) => "$city: " + calculatePopulationOf(city).toString())
    .forEach(print);

  stream
    .map(calculatePopulationOf)
    .reduce((value, element) => value + element)
    .then((total) => print("Total known population: $total"));
}

void mainSubscriptions() async {

  final subscription = loadCityStream().listen(
     (city) => print("loaded `$city`"),
     onDone: () => print("all cities loaded"));

  await Future.delayed(Duration(milliseconds: 200));
  subscription.pause();
  await Future.delayed(Duration(milliseconds: 600));
  subscription.resume();
  await Future.delayed(Duration(milliseconds: 250));
  subscription.cancel();

}

void mainStreamQuickFlush() async {
  final cities = await loadCityStream().toList();
  printCities(cities);
}

void mainErrorHandling() async {
  try {
    await for (final city in failingStream()) {
      print(city);
    }
  } catch (e) {
    print("Caught error: $e");
  }
}

void mainParallel() async {
  late List<String> cities;
  late int population;
  await Future.wait(
    [fetchSlowCityList().then((result) => cities = result), 
    slowCalculatePopulationOf('Shanghai').then((result) => population = result)]
  );
  print("Num cities: ${cities.length}, Population for Shanhai: $population");
}

void main() async {
  mainAsync();
}
