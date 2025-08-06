import 'package:bark_buddy/controller/training.dart';
import 'package:bark_buddy/helper/description.dart';
import 'package:bark_buddy/helper/title.dart';
import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:bark_buddy/l10n/app_localizations.dart';

class DogTrainingPage extends StatefulWidget {
  const DogTrainingPage({super.key});

  @override
  State<DogTrainingPage> createState() => _DogTrainingState();
}

class _DogTrainingState extends State<DogTrainingPage> {
  var cntrl = Get.find<Api2>();

  @override
  void initState() {
    cntrl.fetchTraining();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.to(() => HomePage());
          },
          child: Image.asset('assets/images/home3@1x.png'),
        ),
        title: Text(
          'Dog Training',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Obx(() {
        if (cntrl.dogTraining.isEmpty) {
          return Center(
            child: SpinKitWave(color: Colors.orange, size: 30),
          );
        }
        return ListView.builder(
          itemCount: cntrl.dogTraining.length,
          itemBuilder: (context, index) {
            final tip = cntrl.dogTraining[index];
            return Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16),
                      ),
                      child: Image.network(
                        width: 150,
                        height: 200,
                        fit: BoxFit.fitHeight,
                        tip.postImage ?? '',
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(
                              context,
                            )!.getTitleById(tip.id ?? ''),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(
                              context,
                            )!.getDescriptionById(tip.id ?? ''),
                            style: TextStyle(color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
