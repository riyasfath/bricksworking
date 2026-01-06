// import 'package:bricksnmix/Controller/HomeCategoryController.dart';
// import 'package:bricksnmix/Screens/shopping_page/shopping_page.dart';
// import 'package:bricksnmix/designs/ResponsiveInfo.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class CategorySectionItems extends StatelessWidget {
//   final HomeCategoryController homeCategoryController =
//       Get.put(HomeCategoryController());
//   CategorySectionItems({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       if (homeCategoryController.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }

//       if (homeCategoryController.errorMessage.isNotEmpty) {
//         return Center(child: Text(homeCategoryController.errorMessage.value));
//       }

//       if (homeCategoryController.categories.isEmpty) {
//         return const Center(child: Text('No categories found'));
//       }

//       const int columns = 5;
//       int rows = (homeCategoryController.categories.length <= columns) ? 1 : 2;

//       return SizedBox(
//         width: double.infinity,
//         child: Padding(
//           padding: const EdgeInsets.all(5.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Categories",
//                 style: const TextStyle(
//                   color: Appcolors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                 ),
//                 textScaler: TextScaler.linear(
//                   MediaQuery.of(context).textScaler.scale(1.0),
//                 ),
//               ),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     for (int i = 0;
//                         i <
//                             (homeCategoryController.categories.length /
//                                     (rows * columns))
//                                 .ceil();
//                         i++)
//                       Column(
//                         children: [
//                           for (int row = 0; row < rows; row++)
//                             SizedBox(
//                               height:
//                                   ResponsiveInfo.isMobile(context) ? 100 : 150,
//                               width: MediaQuery.of(context).size.width,
//                               child: GridView.builder(
//                                 padding: EdgeInsets.zero,
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 gridDelegate:
//                                     const SliverGridDelegateWithFixedCrossAxisCount(
//                                   crossAxisCount: columns,
//                                   childAspectRatio: 0.85,
//                                 ),
//                                 itemCount: columns,
//                                 itemBuilder: (context, index) {
//                                   int categoryIndex = i * columns * rows +
//                                       row * columns +
//                                       index;
//                                   if (categoryIndex <
//                                       homeCategoryController
//                                           .categories.length) {
//                                     var category = homeCategoryController
//                                         .categories[categoryIndex];
//                                     // String? imageUrl = category.image;

//                                     return GestureDetector(
//                                       onTap: () {
//                                         homeCategoryController
//                                             .getSingleCategory(category.id);
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) =>
//                                                 const ShoppingPage(),
//                                           ),
//                                         );
//                                       },
//                                       child: SizedBox(
//                                         height: ResponsiveInfo.isMobile(context)
//                                             ? 90
//                                             : 120,
//                                         child: Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.center,
//                                           children: [
//                                             Padding(
//                                               padding:
//                                                   const EdgeInsets.all(8.0),
//                                               child: Container(
//                                                 width: ResponsiveInfo.isMobile(
//                                                         context)
//                                                     ? 50
//                                                     : 70,
//                                                 height: ResponsiveInfo.isMobile(
//                                                         context)
//                                                     ? 50
//                                                     : 70,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                     color: Appcolors.grey,
//                                                     width: 1,
//                                                   ),
//                                                   shape: BoxShape.circle,
//                                                 ),
//                                                 child: Center(
//                                                   child: category.image !=
//                                                               null &&
//                                                           homeCategoryController
//                                                               .categories[index]
//                                                               .image!
//                                                               .isNotEmpty
//                                                       ? ClipRRect(
//                                                           borderRadius:
//                                                               BorderRadius
//                                                                   .circular(8),
//                                                           child: Image.network(
//                                                             Uri.tryParse(category
//                                                                             .image!)
//                                                                         ?.isAbsolute ==
//                                                                     true
//                                                                 ? category
//                                                                     .image!
//                                                                 : Uri.parse(category
//                                                                         .image!
//                                                                         .replaceFirst(
//                                                                             RegExp(r'^/+'),
//                                                                             ""))
//                                                                     .toString(),
//                                                             fit: BoxFit.contain,
//                                                             loadingBuilder:
//                                                                 (context, child,
//                                                                     loadingProgress) {
//                                                               if (loadingProgress ==
//                                                                   null) {
//                                                                 return child;
//                                                               } else {
//                                                                 return const Center(
//                                                                   child:
//                                                                       CircularProgressIndicator(),
//                                                                 );
//                                                               }
//                                                             },
//                                                             errorBuilder:
//                                                                 (context, error,
//                                                                     stackTrace) {
//                                                               return Image
//                                                                   .asset(
//                                                                 Assets
//                                                                     .noImageAvailable,
//                                                                 fit: BoxFit
//                                                                     .contain,
//                                                               );
//                                                             },
//                                                           ),
//                                                         )
//                                                       : Image.asset(
//                                                           Assets
//                                                               .noImageAvailable,
//                                                           fit: BoxFit.contain,
//                                                         ),
//                                                 ),
//                                               ),
//                                             ),
//                                             Expanded(
//                                               child: Text(
//                                                 category.name,
//                                                 maxLines: 2,
//                                                 overflow: TextOverflow.visible,
//                                                 softWrap: true,
//                                                 style: const TextStyle(
//                                                   fontSize: 12,
//                                                   fontWeight: FontWeight.bold,
//                                                 ),
//                                                 textAlign: TextAlign.center,
//                                                 textScaler: TextScaler.linear(
//                                                   MediaQuery.of(context)
//                                                       .textScaler
//                                                       .scale(1.0),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     );
//                                   } else {
//                                     return Container();
//                                   }
//                                 },
//                               ),
//                             ),
//                         ],
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }

// Vertically

import 'package:bricksnmix/Controller/HomeCategoryController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/category/CategoryDetails/Category/CategoryDetailsMain.dart';
import 'package:bricksnmix/designs/ResponsiveInfo.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategorySectionItems extends StatelessWidget {
  final HomeCategoryController homeCategoryController =
      Get.put(HomeCategoryController());

  CategorySectionItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (homeCategoryController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (homeCategoryController.errorMessage.isNotEmpty) {
        return Center(child: Text(homeCategoryController.errorMessage.value));
      }

      if (homeCategoryController.categories.isEmpty) {
        return const Center(child: Text('No categories found'));
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with back button
          Row(
            children: [
              InkWell(
                onTap: () {
                  Get.offAll(() => const HomeScreen());
                },
                child: const CircleAvatar(
                  radius: 9,
                  backgroundColor: Appcolors.forestGreen,
                  child: Icon(
                    Icons.chevron_left,
                    color: Appcolors.pureWhite,
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Text(
                "Categories".tr,
                style: TextStyle(
                  color: Appcolors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Grid of categories
          GridView.builder(
            padding: const EdgeInsets.all(8),
            shrinkWrap: true, // important to wrap content vertically
            physics: const NeverScrollableScrollPhysics(), // scroll only parent
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 4 items per row
              childAspectRatio: 0.5,
              mainAxisSpacing: 10,
              crossAxisSpacing: 8,
            ),
            itemCount: homeCategoryController.categories.length,
            itemBuilder: (context, index) {
              var category = homeCategoryController.categories[index];

              return InkWell(
                onTap: () {
                  homeCategoryController.selectedIndex(index);
                  homeCategoryController
                      .fetchSubCategoriesWithCategory(category.id);
                  homeCategoryController
                      .getProductsUsingCategoryId(category.id);

                  Get.to(() => CategoryDetailsMain(categoryId: category.id));
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Outer circle
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width:
                              ResponsiveInfo.isMobile(context) ? 70 : 70 + 10,
                          height:
                              ResponsiveInfo.isMobile(context) ? 70 : 70 + 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Appcolors.forestGreen,
                              width: 2.5,
                            ),
                          ),
                        ),

                        // Inner circle with image
                        Container(
                          width: ResponsiveInfo.isMobile(context) ? 70 : 70,
                          height: ResponsiveInfo.isMobile(context) ? 70 : 70,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Appcolors.grey,
                              width: 1.5,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: category.image != null &&
                                    category.image!.isNotEmpty
                                ? ClipOval(
                                    child: Image.network(
                                      Uri.tryParse(category.image!)
                                                  ?.isAbsolute ==
                                              true
                                          ? category.image!
                                          : Uri.parse(category.image!
                                                  .replaceFirst(
                                                      RegExp(r'^/+'), ""))
                                              .toString(),
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child;
                                        } else {
                                          return const Center(
                                            child: CircularProgressIndicator(),
                                          );
                                        }
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.asset(
                                          Assets.noImageAvailable,
                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  )
                                : Image.asset(
                                    Assets.noImageAvailable,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    // Category name
                    Text(
                      category.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    });
  }
}
