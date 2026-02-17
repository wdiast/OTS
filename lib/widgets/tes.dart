// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     extendBodyBehindAppBar: true,
//     extendBody: true,
//     backgroundColor: Colors.transparent,
//     body: Stack(
//       children: [

//         /// BACKGROUND IMAGE
//         Positioned.fill(
//           child: Image.asset(
//             "assets/img/bg2.png",
//             fit: BoxFit.cover,
//           ),
//         ),

//         /// CONTENT
//         Column(
//           children: [
//             // HEADER
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     widget.title,
//                     style: const TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     "Deskripsi :",
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ],
//               ),
//             ),

//             // BODY
//             Expanded(
//               child: Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.85), // 🔥 transparan
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(30),
//                     topRight: Radius.circular(30),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     // toggle + content kamu tetap
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
