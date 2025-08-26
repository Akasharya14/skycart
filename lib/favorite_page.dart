// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'favorites_provider.dart';
//
// class FavoritePage extends StatelessWidget {
//   const FavoritePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final cart = Provider.of<FavoritesProvider>(context).cartItems;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Favorites",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             color: Colors.blue[900],
//           ),
//         ),
//       ),
//       body: cart.isEmpty
//           ? Center(
//         child: Text(
//           "No items in Favorites",
//           style: TextStyle(fontSize: 18),
//         ),
//       )
//           : GridView.builder(
//         padding: const EdgeInsets.all(10),
//         itemCount: cart.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 2 columns
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//           childAspectRatio: 0.7,
//         ),
//         itemBuilder: (context, index) {
//           final item = cart[index];
//           return Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.shade300,
//                   blurRadius: 1,
//                   offset: const Offset(12, 12),
//                 ),
//               ],
//               border: Border.all(color: Colors.grey.shade200),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 ClipRRect(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                   child: Image.network(
//                     item['imagee'],
//                     height: 120,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return const Icon(Icons.image_not_supported, size: 80);
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: Text(
//                     item['title'],
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                  "₹${item['price']}",
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.blue[900],
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child: Padding(padding: EdgeInsets.all(8),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(onPressed: (){
//                         Provider.of<FavoritesProvider>(context,listen: false)
//                             .removeFromCart(item);
//                       },
//                         style: ElevatedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(1),
//                           ),
//
//                         ),
//                         child:Text("Delete",
//                           style: TextStyle(fontSize: 8),),
//                       ),
//
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//




//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'favorites_provider.dart';
//
// class FavoritePage extends StatelessWidget {
//   const FavoritePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final favorites = Provider.of<FavoritesProvider>(context).favoriteItems;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Favorites",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             color: Colors.blue[900],
//           ),
//         ),
//       ),
//       body: favorites.isEmpty
//           ? const Center(
//         child: Text(
//           "No items in Favorites",
//           style: TextStyle(fontSize: 18),
//         ),
//       )
//           : GridView.builder(
//         padding: const EdgeInsets.all(10),
//         itemCount: favorites.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 2 columns
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//           childAspectRatio: 0.7,
//         ),
//         itemBuilder: (context, index) {
//           final item = favorites[index];
//           return Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.shade300,
//                   blurRadius: 1,
//                   offset: const Offset(2, 2),
//                 ),
//               ],
//               border: Border.all(color: Colors.grey.shade200),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 ClipRRect(
//                   borderRadius:
//                   const BorderRadius.vertical(top: Radius.circular(12)),
//                   child: Image.network(
//                     item['imageUrl'], // ✅ spelling fix
//                     height: 120,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return const Icon(Icons.image_not_supported, size: 80);
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: Text(
//                     item['title'],
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   "₹${item['price']}",
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.blue[900],
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Provider.of<FavoritesProvider>(context,
//                               listen: false)
//                               .removeFavorite(item); // ✅ fixed
//                         },
//                         style: ElevatedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                         ),
//                         child: const Text(
//                           "Delete",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favorites_provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Provider.of<FavoritesProvider>(context).favorites;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favorites",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.blue[900],
          ),
        ),
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          "No items in Favorites",
          style: TextStyle(fontSize: 18),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: favorites.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columns
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final item = favorites[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 1,
                  offset: const Offset(2, 2),
                ),
              ],
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.network(
                    item['image'],
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported,
                          size: 80);
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    item['title'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "₹${item['price']}",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue[900],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                          Provider.of<FavoritesProvider>(context, listen: false)
                              .removeFavorite(item['id']);
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        "Delete",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}



