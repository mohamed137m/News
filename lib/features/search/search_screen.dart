import 'package:flutter/material.dart';
import 'package:news/core/data/remote/api_service.dart';
import 'package:news/core/repository/news_repository.dart';
import 'package:news/features/home/view/NewsDetailsScreen.dart';
import 'package:news/features/search/search_screen_controller.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) =>
          SearchScreenController(NewsRepository(ApiService())),
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text('Search')),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Consumer<SearchScreenController>(
            builder:
                (
                  BuildContext context,
                  SearchScreenController controller,
                  Widget? child,
                ) {
                  return Column(
                    children: [
                      TextField(
                        controller: controller.textEditingController,
                        onChanged: (value) {
                          controller.cellEverything();
                        },
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Color(0xffD3D3D3)),
                          suffixIcon: Icon(
                            Icons.search,
                            color: Color(0xffD3D3D3),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffD3D3D3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffD3D3D3),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (BuildContext context, int index) {
                            final model = controller.newsEverythingList[index];
                            return ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (BuildContext _) {
                                      return NewsDetailsScreen(model: model);
                                    },
                                  ),
                                );
                              },
                              leading: Icon(
                                Icons.search,
                                color: Color(0xffD3D3D3),
                              ),
                              title: Text(
                                model.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Divider(color: Color(0xffD3D3D3));
                          },
                          itemCount: controller.newsEverythingList.length,
                        ),
                      ),
                    ],
                  );
                },
          ),
        ),
      ),
    );
  }
}
