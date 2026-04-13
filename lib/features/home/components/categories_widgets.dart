import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/theme/ligth_color.dart';
import 'package:news/features/home/components/view_all_component.dart';
import 'package:news/features/home/controller/home_controller.dart';
import 'package:news/features/home/view/category_screen.dart';
import 'package:provider/provider.dart';

class CategoriesWidgets extends StatelessWidget {
  const CategoriesWidgets({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (BuildContext context, controller, Widget? child) {
        return Column(
          children: [
            ViewAllComponent(
              title: 'Categories',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext _) {
                      return ChangeNotifierProvider.value(
                        value: Provider.of<HomeController>(context),
                        child: CategoryScreen(),
                      );
                    },
                  ),
                );
              },
              color: Color(0xff141414),
            ),
            SizedBox(
              height: AppSizes.h50,
              child: ListView.separated(
                padding: EdgeInsets.only(
                  left: AppSizes.pW16,
                  top: AppSizes.pH10,
                  right: AppSizes.pW16,
                  bottom: AppSizes.pH10,
                ),
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  controller.isSelected =
                      listCategories[index] == controller.categoriesSelected;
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
                            SizedBox(height: AppSizes.h4),
                            Container(
                              height: AppSizes.h4,
                              color: LightColor.primaryColor,
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(width: AppSizes.w10);
                },
                itemCount: listCategories.length,
              ),
            ),
          ],
        );
      },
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
