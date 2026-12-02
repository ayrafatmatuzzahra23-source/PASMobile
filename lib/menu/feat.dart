import 'package:flutter/material.dart';
import 'package:pas_mobile/controller/feat_controller.dart';
import 'package:get/get.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(FeatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        return Container(
          margin: const EdgeInsets.only(
            top: 10,
            left: 10,
            right: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'Premier League Clubs',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.premierLeagueModel.value?.teams.length ?? 0,
                  itemBuilder: (context, index) {
                    final team = controller.premierLeagueModel.value!.teams[index];

                    return Card(
                      margin: EdgeInsets.all(10),
                      child: ListTile(
                        leading: Image.network(
                          team.strBadge,
                          width: 50,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.sports_soccer, size: 40);
                          },
                        ),
                        title: Text(
                          team.strTeam,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(team.strStadium),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
