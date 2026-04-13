import 'package:flutter/material.dart';
import 'package:news/core/components/cached_network_image.dart';
import 'package:news/core/theme/ligth_color.dart';
import 'package:news/features/home/components/bloc_category.dart';
import 'package:news/features/home/controller/home_controller.dart';
import 'package:provider/provider.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Category')),
      body: Consumer<HomeController>(
        builder: (BuildContext context, controller, Widget? child) {
          return SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 50,
                  child: ListView.separated(
                    padding: EdgeInsets.only(
                      left: 16,
                      top: 10,
                      right: 16,
                      bottom: 10,
                    ),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      controller.isSelected =
                          listCategories[index] ==
                          controller.categoriesSelected;
                      return GestureDetector(
                        onTap: () {
                          controller.updateCategoriesSelected(
                            listCategories[index],
                          );
                        },
                        child: IntrinsicWidth(
                          child: Column(
                            children: [
                              Text(
                                listCategories[index][0].toUpperCase() +
                                    listCategories[index].substring(1),
                                style: TextStyle(
                                  color: controller.isSelected
                                      ? LightColor.primaryColor
                                      : Color(0xff363636),
                                  fontSize: controller.isSelected ? 16 : 15,
                                  fontWeight: controller.isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w400,
                                ),
                              ),
                              if (controller.isSelected) ...[
                                SizedBox(height: 4),
                                Container(
                                  height: 3,
                                  color: LightColor.primaryColor,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 10);
                    },
                    itemCount: listCategories.length,
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: controller.newsTopHeadlinesList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final model = controller.newsTopHeadlinesList[index];
                      return Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: 16,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CustomCachedNetworkImage(
                                cachedImageNetwork: model.urlToImage,
                                height: 80,
                                width: 140,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: BlocCategory(model: model)),
                        ],
                      );
                    },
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

List<String> listCategories = [
  'business',
  'entertainment',
  'general',
  'health',
  'science',
  'sports',
  'technology',
];
