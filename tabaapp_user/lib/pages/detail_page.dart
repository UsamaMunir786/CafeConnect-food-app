import 'package:flutter/material.dart';
import 'package:tabaapp/Constants/text.dart';
import 'package:tabaapp/model/addItem_model.dart';
import 'package:tabaapp/pages/widgets/add_detail_popup.dart';
import 'package:tabaapp/pages/widgets/support_widget.dart';
import 'package:tabaapp/services/service_get_id.dart';

class DetailePage extends StatefulWidget {
  final AddItemModel item;
  // final String image;
  // final String name;
  // final String price;

  const DetailePage({
    super.key,
    required this.item,

    // required this.image,
    // required this.name,
    // required this.price,
  });
  @override
  State<DetailePage> createState() => _DetailePageState();
}

class _DetailePageState extends State<DetailePage> {
  int quantity = 1, totalprice = 0;

  @override
  void initState() {
    totalprice = int.parse(widget.item.price);
    super.initState();
  }

  TextEditingController addressController = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xffef2b39),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.03),
                Container(
                  height: size.height * 0.25,
                  width: size.width * 0.95,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(widget.item.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Text(widget.item.name, style: AppWidget.HeadingStyle()),
                SizedBox(height: size.height * 0.01),
                Text(
                  'Rs. : ' + widget.item.price,
                  style: AppWidget.PriceStyle(),
                ),
                SizedBox(height: size.height * 0.02),
                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Text(
                    widget.item.description,
                    style: AppTexts.bodyBlack.copyWith(fontSize: 18),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Text('Quantity', style: AppTexts.headingsBlack),
                SizedBox(height: size.height * 0.02),

                Row(
                  children: [
                    SizedBox(width: size.width * 0.03),
                    GestureDetector(
                      onTap: () {
                        if (quantity > 1) {
                          quantity = quantity - 1;
                          totalprice =
                              totalprice - int.parse(widget.item.price);
                          setState(() {});
                        }
                      },
                      child: Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: size.height * 0.04,
                          width: size.width * 0.09,
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Color(0xffef2b39),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.remove, color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.05),
                    Text(quantity.toString(), style: AppWidget.BoldStyle()),
                    SizedBox(width: size.width * 0.05),
                    GestureDetector(
                      onTap: () {
                        quantity = quantity + 1;
                        totalprice = totalprice + int.parse(widget.item.price);
                        setState(() {});
                      },
                      child: Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: size.height * 0.04,
                          width: size.width * 0.09,
                          padding: EdgeInsets.all(3),

                          decoration: BoxDecoration(
                            color: Color(0xffef2b39),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.03),
                Row(
                  children: [
                    Material(
                      elevation: 3.0,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xffef2b39),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        width: 150,
                        height: 50,
                        child: Center(
                          child: Text(
                            'Total: \Rs.${totalprice.toString()}',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 30),
                    Material(
                      elevation: 3.0,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        width: 150,
                        height: 55,
                        child: Center(
                          child: GestureDetector(
                            onTap:
                                () => showDialog(
                                  context: context,
                                  builder:
                                      (BuildContext context) =>
                                          AddDeliveryPopUp(
                                            name: widget.item.name,
                                            image: widget.item.image,
                                            price: widget.item.price,
                                            quantity: quantity,
                                            totalPrice: totalprice,
                                            restaurantId:
                                                widget.item.restaurantId,
                                          ),
                                ),
                            child: Text(
                              'Order Now',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
