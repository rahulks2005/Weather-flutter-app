import 'dart:convert';
import 'dart:ui';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/secret.dart';
import 'add_info.dart';
import 'hoursly_widget.dart';

class weatherscreen extends StatefulWidget {
  const weatherscreen({super.key});

  @override
  State<weatherscreen> createState() => _weatherscreenState();
}

class _weatherscreenState extends State<weatherscreen> {

  Future <Map<String,dynamic >> getCurrentWeather() async {
    try {
      String cityname = "London";
      final res = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$cityname&appid=$openweatherkey',
        ),
      );
      final data = jsonDecode(res.body);
      if (data['cod'] != '200') {
        throw 'error';
      }
        return data;
       //  data['list'][0]['main']['temp']);


    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            "Weather app"
        ),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        actions: [

          IconButton(onPressed:(
              ){

            setState(() {

            });
            print("refreshed");
          },
            icon: Icon(Icons.refresh,),
          ),
        ],
      ),

      body:  FutureBuilder(
        future: getCurrentWeather(),
        builder: (context,snapshot) {
          print(snapshot);
          if (snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError){
            return Text(snapshot.error.toString()) ;
          }
          // data['list'][0]['main']['temp']);

          final data = snapshot.data !;
          final currentweather = data['list'][0];
          final currenttemp =data['list'][0]['main']['temp'] ;
          final currentsky = data['list'][0]['weather'][0]['main'];
          final pressure = currentweather['main']['pressure'];
          final windspeed = currentweather['wind']['speed'];
          final humidity = currentweather['main']['humidity'];
          return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // main card
              Align(
                alignment: Alignment.topLeft,
                child:  Text(
                  "Location : London",
                ),

              ),

              SizedBox(
                width: double.infinity,
              child : Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15,sigmaY: 15),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 16,),
                          Text(
                            "${(currenttemp - 273.15).toStringAsFixed(1)}°C",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 16,),
                          Icon(
                              currentsky == 'Clouds' || currentsky == 'rain' ? Icons.cloud: Icons.sunny,
                              size: 64),
                          const SizedBox(height: 16,),
                           Text(
                            currentsky,
                            style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              ),

              SizedBox(height: 25,),
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "hourly  forecast",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    )
                ),
              ),
              SizedBox(height: 16,),

              SizedBox(
                height: 120,
              child:
              ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context , index){
                    final HourlyForecast = data['list'][index+1];
                    final hourlysky = data['list'][index+1]['weather'][0]['main'];
                    final hourlytemp = (HourlyForecast['main']['temp'] - 273.15).toStringAsFixed(1);
                    final time = DateTime.parse(HourlyForecast['dt_txt']);
                    return HourlyForecastItem(
                      time: DateFormat.j().format(time),
                      temperature: "$hourlytemp °C",
                      icon: hourlysky == 'Clouds' || hourlysky == 'Rain'
                          ? Icons.cloud
                          : Icons.sunny,
                    );
                  }
              ),
              ),

              SizedBox(height: 16,),
               Align(
                 alignment: Alignment.centerLeft,
                 child: Text(
                     "Additional information",
                     style: TextStyle(
                       color: Colors.white,
                       fontWeight: FontWeight.normal,
                       fontSize: 25,
                     ),
                   ),
                 ),
                  SizedBox(height: 16,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    add_info(
                      icon: Icons.water_drop,
                      label: "humidity",
                      value: humidity.toString(),
                    ),
                    add_info(
                      icon: Icons.air,
                      label: "windspeed",
                      value: windspeed.toString(),
                    ),
                    add_info(
                      icon: Icons.beach_access,
                      label: "pressure",
                      value: pressure.toString(),
                    ),
                  ],
                ),


            ],
          ),
        );
        },
      ),
    );
  }
}





