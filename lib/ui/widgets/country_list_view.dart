import 'package:app_with_riverpod/app/constant.dart';
import 'package:app_with_riverpod/presentation/resources/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/model/country_list_model.dart';

class CountryListView extends StatelessWidget {
  const CountryListView({super.key, required this.countryList});
  final List<CountryListModel> countryList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: countryList.length,
      itemBuilder: (context, index) {
        final CountryListModel countryModel = countryList[index];
        final String? flagLink = countryModel.flags?.png;
        return InkWell(
          onTap: () {
            final uri = Uri(
              path: '${Routes.detailRoute}/${countryModel.name?.common}',
              queryParameters: {official: countryModel.name?.official ?? ''},
            );
            context.push(uri.toString());
          },
          child: Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (flagLink != null && flagLink.isNotEmpty)
                        Image.network(
                          flagLink,
                          width: 100,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.flag_outlined, size: 100),
                        ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.6,
                        child: Text(
                          textAlign: TextAlign.right,
                          countryModel.name?.common ?? "",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
