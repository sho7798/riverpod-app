class ApiConst {
  static const baseUrl = "https://api.restcountries.com/countries/v5";
  static const token = "rc_live_6bf0db20cd7745cf875ba17a82a71d13";

  static const listFields =
      "names.common,names.official,flag.url_png,flag.url_svg";
  static const detailFields =
      "names.common,names.official,capitals,region,subregion,population,flag.url_png,flag.url_svg";

  static const pageLimit = 100;
}
