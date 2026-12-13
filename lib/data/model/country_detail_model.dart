class CountryDetailModel {
  Flags? flags;
  Name? name;
  List<String>? capital;
  String? region;
  String? subregion;
  int? population;

  CountryDetailModel({
    this.flags,
    this.name,
    this.capital,
    this.region,
    this.subregion,
    this.population,
  });

  CountryDetailModel.fromJson(Map<String, dynamic> json) {
    flags = json['flag'] != null ? Flags.fromJson(json['flag']) : null;
    name = json['names'] != null ? Name.fromJson(json['names']) : null;
    capital = (json['capitals'] as List?)
        ?.map((capital) {
          if (capital is Map) {
            return (capital['name'] ?? '').toString();
          }
          return capital.toString();
        })
        .where((name) => name.isNotEmpty)
        .toList();
    region = json['region'];
    subregion = json['subregion'];
    population = (json['population'] as num?)?.toInt();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (flags != null) {
      data['flag'] = flags!.toJson();
    }
    if (name != null) {
      data['names'] = name!.toJson();
    }
    data['capitals'] = capital
        ?.map((name) => <String, dynamic>{'name': name})
        .toList();
    data['region'] = region;
    data['subregion'] = subregion;
    data['population'] = population;
    return data;
  }
}

class Flags {
  String? png;
  String? svg;
  String? alt;

  Flags({this.png, this.svg, this.alt});

  Flags.fromJson(Map<String, dynamic> json) {
    png = _nonEmpty(json['url_png']);
    svg = _nonEmpty(json['url_svg']);
    alt = json['description'] ?? json['emoji'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url_png'] = png;
    data['url_svg'] = svg;
    data['description'] = alt;
    return data;
  }
}

String? _nonEmpty(dynamic value) =>
    value is String && value.isNotEmpty ? value : null;

class Name {
  String? common;
  String? official;
  Map<String, dynamic>? nativeName;

  Name({this.common, this.official, this.nativeName});

  Name.fromJson(Map<String, dynamic> json) {
    common = json['common'];
    official = json['official'];
    nativeName = json['native'] is Map<String, dynamic>
        ? json['native'] as Map<String, dynamic>
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['common'] = common;
    data['official'] = official;
    if (nativeName != null) {
      data['native'] = nativeName;
    }
    return data;
  }
}
