class Weather{
  final int? max;
  final int? min;
  final int? current;
  final String? name;
  final String? day;
  final int? wind;
  final int? humidity;
  final int? chanceRain;
  final String? image;
  final String? time;
  final String? location;

  Weather(
      {this.max,
        this.current,
        this.name,
        this.day,
        this.wind,
        this.humidity,
        this.location,
        this.time,
        this.image,
        this.chanceRain,
        this.min});

}
List<Weather> todayWeather = [
  Weather(current:23, image:"assets/rainy.png",time:"10:00am"),
  Weather(current:21, image:"assets/thunder.png", time:"11:00am"),
  Weather(current:22, image:"assets/rainy.png", time:"12:00pm"),
  Weather(current:19, image:"assets/snow.png",time:"01:00pm")
];

Weather currentTemp=Weather(
  current:21,
  image:"assets/thunder.png",
  name:"Thunderstorm",
  day:"Wednesday, 30 Sept",
  wind: 13,
  humidity: 24,
  chanceRain: 87,
  location:"Kyanja"
);

Weather tomorrowTemp = Weather(
  max:20,
  min:17,
  image:"assets/sunny.png",
  name:"Sunny",
  wind: 9,
  humidity: 31,
  chanceRain: 20,
);
List<Weather> sevenDay = [
  Weather(
    max: 20,
    min: 14,
    image:"assets/rainy.png",
    day:"Mon",
    name:"Rainy"
  ),
  Weather(
      max: 22,
      min: 16,
      image:"assets/thunder.png",
      day:"Tue",
      name:"Cloudy"
  ),
  Weather(
      max: 19,
      min: 13,
      image:"assets/rainy.png",
      day:"Wed",
      name:"Rainy"
  ),
  Weather(
      max: 18,
      min: 12,
      image:"assets/snow.png",
      day:"Thur",
      name:"Snow"
  ),
  Weather(
      max: 23,
      min: 19,
      image:"assets/sunny.png",
      day:"Fri",
      name:"Sunny"
  ),
  Weather(
      max: 25,
      min: 17,
      image:"assets/rainy.png",
      day:"Sat",
      name:"Rainy"
  ),
  Weather(
      max: 27,
      min: 19,
      image:"assets/thunder.png",
      day:"Sun",
      name:"Thunder"
  ),
];