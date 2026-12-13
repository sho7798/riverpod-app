import 'package:app_with_riverpod/data/model/country_detail_model.dart';
import 'package:dio/dio.dart';
import '../../const/api_const.dart';
import '../model/country_list_model.dart';

class CountryService {
  final Dio _dio = Dio();

  Options get _options =>
      Options(headers: {'Authorization': 'Bearer ${ApiConst.token}'});

  List<dynamic> _objects(Response<dynamic> response) {
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is Map) {
      final objects = (data['data'] as Map)['objects'];
      if (objects is List) return objects;
    }
    return const [];
  }

  Future<List<CountryListModel>> getCountryList() async {
    final countries = <CountryListModel>[];
    var offset = 0;
    var more = true;

    while (more) {
      final uri = Uri.parse(
        '${ApiConst.baseUrl}'
        '?response_fields=${ApiConst.listFields}'
        '&limit=${ApiConst.pageLimit}'
        '&offset=$offset',
      );
      final response = await _dio.getUri(uri, options: _options);
      final objects = _objects(response);
      countries.addAll(
        objects.map(
          (data) => CountryListModel.fromJson(data as Map<String, dynamic>),
        ),
      );

      final data = response.data;
      final meta = data is Map<String, dynamic> && data['data'] is Map
          ? (data['data'] as Map)['meta']
          : null;
      more = meta is Map && meta['more'] == true;
      offset += objects.length;
      if (objects.isEmpty) break;
    }

    return countries;
  }

  Future<CountryDetailModel> getCountry(String name) async {
    final uri = Uri.parse(
      '${ApiConst.baseUrl}/names.common/${Uri.encodeComponent(name)}'
      '?response_fields=${ApiConst.detailFields}',
    );
    final response = await _dio.getUri(uri, options: _options);
    final objects = _objects(response);
    if (objects.isEmpty) {
      throw Exception('Country "$name" not found');
    }
    return CountryDetailModel.fromJson(objects.first as Map<String, dynamic>);
  }
}
