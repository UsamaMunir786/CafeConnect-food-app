import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/Constants/text.dart';
import 'package:tabaapp/State/foodItem_state.dart';
import 'package:tabaapp/pages/widgets/support_widget.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  @override
  void initState() {
    Provider.of<AddItemState>(
      context,
      listen: false,
    ).fetchOrdersOfCurrentUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade300,
        title: Text("Orders", style: AppWidget.HeadingStyle()),
        centerTitle: true,
      ),
      body: Column(
        
        children: [
          SizedBox(height: 10),
          Expanded(
            child: Consumer<AddItemState>(
              builder: (context, state, child) {
                if (state.isLoading) {
                  return Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }
                if (state.orderItem.isEmpty) {
                  return Center(
                    child: Text(
                      'No orders found',
                      style: AppTexts.mediumTextBlack,
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: state.orderItem.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    final order = state.orderItem[index];
                    return Column(
                      children: [
                        SizedBox(height: 20),
                        Container(
                          
                          margin: EdgeInsets.only(left: 20, right: 20),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Material(
                            elevation: 3.0,
                            
                            child: Container(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        color: Color(0xffef2b39),
                                      ),
                                      SizedBox(width: 10),
                                      Flexible(
                                        child: FittedBox(
                                          child: Text(
                                            'Dep: ${order.customerDepartment}, Room: ${order.officeNo}',
                                            style: AppWidget.SimpleStyle(),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5),
                    
                                  Divider(),
                    
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.network(
                                        order.itemImage,
                                        width: 110,
                                        height: 120,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(width: 20),
                    
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            order.itemName,
                                            style: AppWidget.BoldStyle(),
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.bar_chart_outlined,
                                                color: Color(0xffef2b39),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                order.quantity,
                                                style: AppWidget.PriceStyle(),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.price_change_outlined,
                                                color: Color(0xffef2b39),
                                              ),
                                              SizedBox(width: 20),
                                              Text(
                                                order.total,
                                                style: AppWidget.PriceStyle(),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            order.status,
                                            style: TextStyle(
                                              color: Color(0xffef2b39),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                               
                                ],
                              ),
                            ),
                          ),
                        ),
                           
                      ],
                    );
                  },
                );
              },
            ),
          ),
          
        ],
      ),
    );
  }
}
