// import 'package:flutter/material.dart';

// class ItemPage extends StatefulWidget {
//   const ItemPage({super.key});

//   @override
//   State<ItemPage> createState() => _ItemPageState();

// }

// class _ItemPageState extends State<ItemPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: 200,
//         height: 250,
//         decoration: BoxDecoration(
//             color: const Color(0xffececf8), borderRadius: BorderRadius.circular(20)),
//         child: Column(
//           children: [
//             const SizedBox(
//               height: 10,
//             ),
//             const Padding(
//               padding: EdgeInsets.only(left: 20),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Icon(Icons.favorite_border_outlined),
//                 ],
//               ),
//             ),
//             Container(
//               height: 100,
//               width: 100,
//               decoration: BoxDecoration(
//                 image: const DecorationImage(
//                   image: AssetImage('assets/images/img2.jpg'),
//                   fit: BoxFit.cover,
//                 ),
//                 borderRadius: BorderRadius.circular(100),
//               ),
//             ),
//             const SizedBox(
//               height: 5,
//             ),
//             const Text(
//               'Pizaa',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//             const Padding(
//               padding: EdgeInsets.only(left: 30, right: 30),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '20min',
//                     style: TextStyle(fontSize: 17),
//                   ),
//                   Row(children: [
//                     Icon(
//                       Icons.star_border,
//                       color: Colors.amber,
//                     ),
//                     Text(
//                       '4.5',
//                       style: TextStyle(fontSize: 17),
//                     ),
//                   ]),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               height: 8,
//             ),
//             Row(
//               // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const SizedBox(
//                   width: 30,
//                 ),
//                 const Text(
//                   '450Rs',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(
//                   width: 72,
//                 ),
//                 Container(
//                   height: 40,
//                   width: 40,
//                   decoration: const BoxDecoration(
//                     color: Colors.green,
//                     borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(25),
//                         bottomRight: Radius.circular(15)),
//                   ),
//                   child: Icon(
//                     Icons.add,
//                     color: Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
