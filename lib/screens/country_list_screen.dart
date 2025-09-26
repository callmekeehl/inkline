import 'package:flutter/material.dart';
import 'package:inkline/constants/colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inkline/constants/country_paragraphs.dart';
import 'package:inkline/models/country_model.dart';
import 'package:inkline/widgets/country_card.dart';

import '../constants/images_path.dart';
import '../constants/sites_paragraphes.dart';
import '../models/site_model.dart';
import '../widgets/site_card.dart';

class CountryListScreen extends StatelessWidget {
  const CountryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    // sites list
    List <Country> _countryList = [
      Country(togoFlag, "Togo", togoHeader, togoH1, togoH2, togoP1, togoP2, togoP3, "Afrique de l'ouest"),
      Country(beninFlag, "Benin", beninHeader, beninH1, beninH2, beninP1, beninP2, beninP3, "Afrique de l'ouest"),
      Country(egyptFlag, "Egypte", egypteHeader, egypteH1, egypteH2, egypteP1, egypteP2, egypteP3, "Nord-est Afrique"),
      Country(marocFlag, "Maroc", marocHeader, marocH1, marocH2, marocP1, marocP2, marocP3, "Nord-ouest Afrique"),
      Country(tanzFlag, "Tanzanie", tanzanieHeader, tanzanieH1, tanzanieH2, tanzanieP1, tanzanieP2, tanzanieP3, "Afrique australe"),
      Country(congoFlag, "Congo", congoHeader, congoH1, congoH2, congoP1, congoP2, congoP3, "Afrique Central"),
      Country(zimbFlag, "Zimbabwé", zimbabweHeader, zimbabweH1, zimbabweH2, zimbabweP1, zimbabweP2, zimbabweP3, "Afrique australe"),

    ];

    // sites card list _countryCardList
    List <CountryCard> _countryCardList = [
      CountryCard(country: _countryList[0]),
      CountryCard(country: _countryList[1]),
      CountryCard(country: _countryList[2]),
      CountryCard(country: _countryList[3]),
      CountryCard(country: _countryList[4]),
      CountryCard(country: _countryList[5]),
      CountryCard(country: _countryList[6]),
    ];

    return Scaffold(
      backgroundColor: weirWhite,
      appBar: AppBar(
        backgroundColor: weirWhite,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: SvgPicture.asset("assets/icons/left.svg", height: 20,)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // search bar container
            Container(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              height: media.height * 0.1,
              width: media.width,
              decoration: BoxDecoration(
                  color: Colors.transparent
              ),

              //search bar
              child: TextFormField(
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.search, color: Colors.grey,),
                    hintText: "Rechercher",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10)
                    )
                ),
              ),
            ),

            // title text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child:
              Text("Pays", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),),

            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              height: media.height ,
              width: media.width ,
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: _countryCardList.length,
                  itemBuilder: (context, int index) {
                    return _countryCardList[index];
                  }),
            )
          ],
        ),
      ),
    );
  }
}
