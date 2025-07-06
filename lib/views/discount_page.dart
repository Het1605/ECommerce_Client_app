import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../controllers/db_service.dart';
import '../models/counpon_model.dart';

class DiscountPage extends StatefulWidget {
  const DiscountPage({super.key});

  @override
  State<DiscountPage> createState() => _DiscountPageState();
}

class _DiscountPageState extends State<DiscountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text("Discount Coupons",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600))),
        body: StreamBuilder(
            stream: DbService().readDiscounts(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                List<CouponModel> discounts =
                    CouponModel.fromJsonList(snapshot.data!.docs)
                        as List<CouponModel>;

                if (discounts.isEmpty) {
                  return SizedBox();
                } else {
                  return ListView.builder(
                      itemCount: discounts.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Icon(Icons.discount_outlined),
                          title: Text(discounts[index].code),
                          subtitle: Text(discounts[index].desc),
                        );
                      });
                }
              } else {
                return SizedBox();
              }
            }));
  }
}
