import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0C1C4A),
              const Color(0xFF8A3CB0).withOpacity(0.7)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 60),//Vertical:60 use korsi karon,-"const SizedBox(height: 30)" eita bad disi//
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //const SizedBox(height: 30),// eita use na keno korlam , na korle o to partam?//////
            //NorthAmerica r kaahini shuru//
            Text(
              "North America",
              style: GoogleFonts.poppins(
                  color: Colors.white, fontSize: 20),
            ),
            //NorthAmerica r kaahini shesh//


            const SizedBox(height: 5),
            Text(
              "Max: 24°   Min: 18°",
              style: GoogleFonts.poppins(
                  color: Colors.white70, fontSize: 16),
            ),



            const SizedBox(height: 30),
            Text(
              "7-Days Forecasts",
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),


            const SizedBox(height: 30),

            // Weather Forecast Row//////////

            SizedBox(
              height: 172,

              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  forecastCard("Mon", "19°C"),
                  forecastCard("Tue", "18°C"),
                  forecastCard("Wed", "18°C"),
                  forecastCard("Thu", "19°C"),
                  forecastCard("Fri", "18°C"),
                  forecastCard("Sat", "18°C"),
                  forecastCard("Sun", "19°C"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Air Quality Card
            Container(
              height: 174,
              width: 352,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8134AF), Color(0xFFDA44BB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(CupertinoIcons.scope, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        "AIR QUALITY",
                        style: GoogleFonts.poppins(
                            color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "3 - Low Health Risk",
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 38),
                  Text(
                    "See more ",
                    style: GoogleFonts.poppins(
                        color: Colors.white, fontSize: 14),
                  )
                ],
              ),
            ),

            const SizedBox(height: 80),

            // Sunrise & UV Row
            Row(
              children: [
                Expanded(
                  child: infoCard(
                    icon: Icons.wb_sunny_outlined,
                    title: "SUNRISE",
                    mainText: "5:28 AM",
                    subText: "Sunset: 7:25 PM",
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: infoCard(
                    icon: Icons.sunny,
                    title: "UV INDEX",
                    mainText: "4",
                    subText: "Moderate",
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  //////////Forecast Card Widget////////

  Widget forecastCard(String day, String temp) {
    return Container(
      width: 82,

    ////can't adjust height of my card, height:172 command isn't working, why??////////

      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8DD8FF), Color(0xFF5409DA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            temp,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 1),
          const Icon(
            CupertinoIcons.cloud_sun_fill,
            size: 40,
            color: Colors.white,
          ),
          const SizedBox(height: 5),
          Text(
            day,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }


  ///////// Info Card Widget/////////

  Widget infoCard({
    required IconData icon,
    required String title,
    required String mainText,
    required String subText,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.purple),

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.openSans(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(mainText,
              style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 3),
          Text(subText,
              style: GoogleFonts.openSans(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}
