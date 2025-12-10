import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:chemistry/app/constants/app_text.dart';
import 'package:chemistry/app/utils/app_colors.dart';
import 'package:chemistry/features/upcoming_exam/ui/contrller/upcoming_exam_controller.dart';

class UpcomingExamScreen extends StatefulWidget {
  const UpcomingExamScreen({super.key});

  static const String name = 'upcoming-screen';

  @override
  State<UpcomingExamScreen> createState() => _UpcomingExamScreenState();
}

class _UpcomingExamScreenState extends State<UpcomingExamScreen> {
  final UpcomingExamController upcomingExamController =
      Get.find<UpcomingExamController>();

  @override
  void initState() {
    super.initState();
    fetchExamData();
  }

  Future<void> fetchExamData() async {
    await upcomingExamController.getUpcomingExamData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppTexts.legendsChemistryCapital),
        backgroundColor: AppColors.themColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Upcoming Exam',
                style: TextStyle(
                  fontSize: 25,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              SizedBox(width: 610, child: buildTableSection()),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTableSection() {
    return GetBuilder<UpcomingExamController>(
      builder: (controller) {
        return Visibility(
          visible: controller.isLoading == false,
          replacement: const Padding(
            padding: EdgeInsets.only(top: 250),
            child: Center(child: CircularProgressIndicator()),
          ),
          child: Visibility(
            visible: upcomingExamController.upcomingExamList.isNotEmpty,
            replacement: const Center(child: const Text(AppTexts.noDataFound)),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal, // horizontal scroll enable korbe
              child: Table(
                columnWidths: const {
                  0: IntrinsicColumnWidth(),
                  1: IntrinsicColumnWidth(),
                  2: IntrinsicColumnWidth(),
                  3: IntrinsicColumnWidth(),
                },
                border: TableBorder.all(),
                children: [
                  const TableRow(children: [
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Center(child: Text('Sl')),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Center(child: Text('Exam name')),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Center(child: Text('Course name')),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Center(child: Text('Date')),
                    ),
                    // Padding(
                    //   padding: EdgeInsets.all(10),
                    //   child: Text('Date'),
                    // ),
                  ]),
                  ...upcomingExamController.upcomingExamList
                      .asMap()
                      .entries
                      .map((e) {
                    int index = e.key + 1;
                    var value = e.value;
                    return TableRow(children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(index.toString()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(value.name),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(value.course),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(value.date),
                      ),
                      // Padding(
                      //   padding: EdgeInsets.all(10),
                      //   child: Text('Date'),
                      // ),
                    ]);
                  })
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
