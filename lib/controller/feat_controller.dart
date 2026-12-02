import 'package:get/get.dart';
import 'package:pas_mobile/models/team_model.dart';
import 'package:http/http.dart' as http;

class FeatController extends GetxController {

  var isLoading = false.obs;

  var premierLeagueModel = Rxn<PremierLeagueModel>();

  void getTeam() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      isLoading.value = false;

      if (response.statusCode == 200) {
        premierLeagueModel.value = premierLeagueModelFromJson(response.body);
      } else {
        Get.snackbar("Gagal", "Gagal mengambil data klub");
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Gagal", e.toString());
    }
  }
  @override
  void onInit() {
    super.onInit();
    getTeam();
  }
}