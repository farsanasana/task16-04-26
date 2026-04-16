import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newapp/models/controller/movie_controller.dart';
import 'package:newapp/screens/sucess_screen.dart';

class DetailsScreen extends StatelessWidget {
  final String imdbID;

  DetailsScreen({super.key, required this.imdbID}) {
  
    Get.find<MovieController>().fetchDetails(imdbID);
  }

  final controller = Get.find<MovieController>();

  final List<String> dates = ["12", "13", "14", "15", "16", "17", "18"];
  final List<String> days = ["Fri", "Sat", "Sun", "Mon", "Tue", "Wed", "Thu"];
  final List<String> times = ["09:40 AM", "10:40 AM", "11:40 AM", "12:40 PM"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (controller.isDetailsLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final movie = controller.movieDetails;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

           
              Image.network(
                movie['Poster'] ?? "",
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Image.network("https://via.placeholder.com/300"),
              ),

              const SizedBox(height: 10),

              
              SizedBox(
                height: 70,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: dates.length,
                  itemBuilder: (_, index) {
                    return GestureDetector(
                      onTap: () => controller.selectDate(index),

                      child: Obx(() {
                        final isSelected =
                            controller.selectedDate.value == index;

                        return Container(
                          width: 60,
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : Colors.white10,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(days[index],
                                  style: TextStyle(
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.white)),
                              Text(dates[index],
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.white)),
                            ],
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              
              Obx(() => Wrap(
                    spacing: 10,
                    children: List.generate(times.length, (index) {
                      final isSelected =
                          controller.selectedTime.value == index;

                      return GestureDetector(
                        onTap: () => controller.selectTime(index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.red
                                : Colors.white10,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            times[index],
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    }),
                  )),

              const SizedBox(height: 20),

          
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: () {
                         Get.to(() => SuccessScreen());

                    },
                    child: const Text("BOOK NOW"),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}