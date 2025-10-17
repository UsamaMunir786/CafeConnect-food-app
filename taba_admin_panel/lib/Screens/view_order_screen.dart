import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:taba_admin_panel/Screens/vieworder_screen.dart';
import 'package:taba_admin_panel/State/add_item_state.dart';
import 'package:taba_admin_panel/State/admin_state.dart';

class ViewOrderScreen extends StatefulWidget {
  const ViewOrderScreen({super.key});

  @override
  State<ViewOrderScreen> createState() => _ViewOrderScreenState();
}

class _ViewOrderScreenState extends State<ViewOrderScreen> {
  @override
  void initState() {
    Provider.of<AddItemState>(context, listen: false).fetchOrdersOfRestaurant();
    Provider.of<AddItemState>(context, listen: false).fetchOrdersofSuperAdmin();
    Provider.of<AuthState>(context, listen: false).fetchAdmin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AuthState>(context);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        leading: Container(),
        leadingWidth: 40,
        backgroundColor: Colors.grey.shade300,
        title: Text('View Order', style: AppTexts.headingsBlack),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Container(
                width: size.width,
                height: size.height * 0.07,
                decoration: BoxDecoration(
                  color: AppConstants.greydark,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: size.width * 0.15,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Item Name',
                          style: AppTexts.headingsBlack.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width * 0.15,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Customer Name',
                          style: AppTexts.headingsBlack.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width * 0.15,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Quantity',
                          style: AppTexts.headingsBlack.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width * 0.15,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Status',
                          style: AppTexts.headingsBlack.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: size.width * 0.15,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Action',
                          style: AppTexts.headingsBlack.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              //
              state.admin != null && state.admin!.role == 'SuperAdmin' ?
              Container(
                width: size.width,
                height: size.height,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppConstants.secondaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Consumer<AddItemState>(
                  builder: (context, state, child) {
                    if (state.isLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppConstants.bgColor,
                        ),
                      );
                    }
                    if (state.order.isEmpty) {
                      return Center(
                        child: Text(
                          'No Order Found',
                          style: AppTexts.headingsBlack,
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: state.order.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        final order = state.order[index];
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.itemName,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                order.customerName.isEmpty
                                    ? SizedBox(
                                      width: size.width * 0.15,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          'Not Found',
                                          style: AppTexts.bodyBlack,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    : SizedBox(
                                      width: size.width * 0.15,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          order.customerName,
                                          style: AppTexts.bodyBlack,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.quantity,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.status,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ViewOrderDetail(
                                                itemName: order.itemName,
                                                image: order.itemImage,
                                                price: order.total,
                                                quantity: order.quantity,
                                                id: order.orderId,
                                                floorName: order.officeNo,
                                                department: order.customerDepartment,
                                                cusName: order.customerName,
                                                status: order.status,

                                                date: DateFormat('dd/MM/yyyy - hh:mm a').format(order.createdAt!),

                                              ),
                                        ),
                                      );
                                    },
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        'View',
                                        style: AppTexts.elevatedButtonBlack,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.0),
                              child: Divider(),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ):
              Container(
                width: size.width,
                height: size.height,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppConstants.secondaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Consumer<AddItemState>(
                  builder: (context, state, child) {
                    if (state.isLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppConstants.bgColor,
                        ),
                      );
                    }
                    if (state.orderItem.isEmpty) {
                      return Center(
                        child: Text(
                          'No Order Found',
                          style: AppTexts.headingsBlack,
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: state.orderItem.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        final order = state.orderItem[index];
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.itemName,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                order.customerName.isEmpty
                                    ? SizedBox(
                                      width: size.width * 0.15,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          'Not Found',
                                          style: AppTexts.bodyBlack,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    : SizedBox(
                                      width: size.width * 0.15,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          order.customerName,
                                          style: AppTexts.bodyBlack,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.quantity,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      order.status,
                                      style: AppTexts.bodyBlack,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: size.width * 0.15,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ViewOrderDetail(
                                                itemName: order.itemName,
                                                image: order.itemImage,
                                                price: order.total,
                                                quantity: order.quantity,
                                                id: order.orderId,
                                                floorName: order.officeNo,
                                                department: order.customerDepartment,
                                                cusName: order.customerName,
                                                status: order.status,

                                                date: DateFormat('dd/MM/yyyy - hh:mm a').format(order.createdAt!),

                                              ),
                                        ),
                                      );
                                    },
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        'View',
                                        style: AppTexts.elevatedButtonBlack,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.0),
                              child: Divider(),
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
        ),
      ),
    );
  }
}
