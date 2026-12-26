import "package:flutter/material.dart";
import "package:flutter_glow/flutter_glow.dart";
import "package:weather_app/dataset.dart";
import "package:weather_app/extraWeather.dart";
class DetailPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:Color(0xff030317),
      body:Column(
        children:[
          TommorrowWeather(),
           SevenDays()
        ]
      )
    );
  }
}
class TommorrowWeather extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return GlowContainer(
      color:Color(0xff00A1FF),
      glowColor:Color(0xff00A1FF),
      borderRadius:BorderRadius.only(
        bottomLeft:Radius.circular(60),
        bottomRight:Radius.circular((60))
      ),
      child:Column(
        children:[
          Padding(
            padding:EdgeInsets.only(top:50, right:30, left:30, bottom:20),
            child:Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children:[
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child:Icon(
                    Icons.arrow_back_ios,
                    color:Colors.white
                  )
                ),
                Row(
                  children:[
                    Icon(
                      Icons.calendar_today,
                      color:Colors.white
                    ),
                    SizedBox(width:5),
                    Text(
                      "7 days",
                      style:TextStyle(
                        fontSize:21,
                        fontWeight:FontWeight.bold,
                        color:Colors.white
                      )
                    )
                  ]
                ),
                Icon(
                    Icons.more_vert,
                  color:Colors.white
                )
              ]
            )
          ),
          Padding(
            padding:EdgeInsets.all(8),
            child:Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children:[
                Container(
                  height:MediaQuery.of(context).size.width/2.3,
                  width:MediaQuery.of(context).size.width/2.3,
                  decoration:BoxDecoration(
                    image:DecorationImage(
                      image:AssetImage(tomorrowTemp.image!)
                    )
                  )
                ),
                Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  mainAxisSize:MainAxisSize.min,
                  children:[
                    Text(
                      "Tomorrow",
                      style:TextStyle(fontSize:28,height:0.1,color:Colors.white,fontWeight:FontWeight.w800)
                    ),
                    Container(
                      height:105,
                      child:Row(
                        crossAxisAlignment:CrossAxisAlignment.end,
                        children:[
                          GlowText(
                            tomorrowTemp.max.toString(),
                            style:TextStyle(
                              fontSize:100,
                              fontWeight:FontWeight.bold
                            )
                          ),
                          Text(
                            "/" + tomorrowTemp.min.toString() + "\u00B0",
                            style:TextStyle(
                              color:Colors.black54.withValues(alpha:0.5),
                              fontSize:40,
                              fontWeight:FontWeight.bold
                            )
                          )
                        ]
                      )
                    ),
                    SizedBox(height:10),
                    Text(
                        " " + tomorrowTemp.name!,
                      style:TextStyle(
                        fontSize:19,
                        fontWeight:FontWeight.w800,
                        color:Colors.white
                      )
                    )
                  ]
                )
              ]
            )
          ),
          Padding(
            padding:EdgeInsets.only(
              bottom:20,
              right:50,
              left:50
            ),
            child:Column(
              children:[
                Divider(color:Colors.white),
                SizedBox(height:10),
                ExtraWeather(tomorrowTemp)
              ]
            )
          )
        ]
      )
    );
  }
}
class SevenDays extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Expanded(
      child:ListView.builder(
        itemCount:sevenDay.length,
        itemBuilder:(BuildContext context, int index){
          return Padding(
            padding:EdgeInsets.only(left: 20, right: 20, bottom: 25),
            child:Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children:[
                Text(sevenDay[index].day!,style:TextStyle(fontSize:20,color:Colors.white)),
                Container(
                  width:135,
                  child:Row(
                    mainAxisAlignment:MainAxisAlignment.start,
                    children:[
                      Image(
                        image:AssetImage(sevenDay[index].image!),
                        width:40
                      ),
                      SizedBox(width:6),
                      Text(sevenDay[index].name!,
                        style:TextStyle(fontSize:20, color:Colors.white)
                      )
                    ]
                  )
                ),
                Row(
                  children:[
                    Text(
                      "+" + sevenDay[index].max.toString() + "\u00B0",
                      style:TextStyle(fontSize:20,color:Colors.white)
                    ),
                    SizedBox(width:20.0),
                    Text(
                      "+" + sevenDay[index].min.toString() + "\u00B0",
                      style:TextStyle(fontSize:20,color:Colors.white)
                    )
                  ]
                )

              ]
            )
          );

        }
      )
    );
  }
}