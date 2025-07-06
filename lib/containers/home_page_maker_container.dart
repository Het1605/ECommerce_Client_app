import 'package:ecommerce_app/containers/zone_container.dart';
import 'package:ecommerce_app/controllers/db_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../models/categories_model.dart';
import '../models/promo_banners_model.dart';
import 'banner_container.dart';

class HomePageMakerContainer extends StatefulWidget {
  const HomePageMakerContainer({super.key});

  @override
  State<HomePageMakerContainer> createState() => _HomePageMakerContainerState();
}

class _HomePageMakerContainerState extends State<HomePageMakerContainer> {

  int min=0;

  minCalculate(int a, int b){
    return min=a>b ? b : a;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: DbService().readCategories(), builder: (context,snapshot){
      if(snapshot.hasData){
        List<CategoriesModel> categories =
        CategoriesModel.fromJsonList(snapshot.data!.docs)
        as List<CategoriesModel>;

        if (categories.isEmpty) {
          return SizedBox();
        } else{
          return    StreamBuilder(stream: DbService().readBanners(), builder:
              (context, bannerSnapshot) {
            if(bannerSnapshot.hasData){
              List<PromoBannersModel> banners= PromoBannersModel.fromJsonList(snapshot.data!.docs) as List<PromoBannersModel>;
              if(banners.isEmpty){
                return SizedBox();
              }
              else{
                return Column(children:
                [for(int i=0;i<minCalculate(snapshot.data!.docs.length,bannerSnapshot.data!.docs.length);i++)

                  Column(children: [
                    ZoneContainer(category: snapshot.data!.docs[i]["name"]),
                    BannerContainer(image: bannerSnapshot.data!.docs[i]["image"], category:bannerSnapshot.data!.docs[i]["category"])
                  ],)
                ]
                  ,);

              }
            }
            else{
              return SizedBox();
            }
          },
          );
        }
      }  else{
        return Shimmer(child: Container(height: 400,width: double.infinity,), gradient: LinearGradient(colors: [Colors.grey.shade200,Colors.white]));

      }
    });
  }
}
