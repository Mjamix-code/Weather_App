import "package:flutter/material.dart";
import "package:flutter/cupertino.dart";
import "package:weather_app/dataset.dart";
class ExtraWeather extends StatelessWidget{
  final Weather temp;
  ExtraWeather(this.temp);
  @override
  Widget build(BuildContext context){
    return Row(
      mainAxisAlignment:MainAxisAlignment.spaceAround,
      children:[
        Column(
          children:[
            Icon(
              CupertinoIcons.wind,
              color:Colors.white
            ),
            SizedBox(
              height:2,
            ),
            Text(
              temp.wind.toString() + "Km/h",
              style:TextStyle(
                fontWeight:FontWeight.w700,
                fontSize:16
              )
            ),
            SizedBox(height:5),
            Text(
              "Wind",
              style:TextStyle(color:Colors.black54, fontSize:15,fontWeight:FontWeight.w700)
            )
          ]
        ),
        Column(
          children: [
            Icon(CupertinoIcons.wind,
            color:Colors.white
            ),
            SizedBox(height:2),
            Text(
              temp.humidity.toString() + "%",
              style:TextStyle(fontWeight:FontWeight.w700, fontSize:16)
            ),
            SizedBox(height:5),
            Text(
              "Humidity",
              style:TextStyle(color:Colors.black54, fontSize:15,fontWeight:FontWeight.w700)
            )
          ]
        ),
        Column(
          children:[
            Icon(
              CupertinoIcons.cloud_rain,
              color:Colors.white,
            ),
            SizedBox(height:2.0),
            Text(
              temp.chanceRain.toString() + "%",
              style:TextStyle(fontWeight:FontWeight.w700, fontSize:16)
            ),
            SizedBox(height:5.0),
            Text(
              "Rain",
              style:TextStyle(color:Colors.black54, fontSize:15, fontWeight:FontWeight.w700)
            )
          ]
        )
      ]
    );

  }
}
