import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

// Logic for app.
//Enter your Age
//Minus the age from 90 to get how many more years the person has
//convert the years to days

//variable that stores the number of years
//function that converts to days

class MyLifeMaterialPage extends StatefulWidget {
  const MyLifeMaterialPage({super.key});

  //State
  @override
  State<MyLifeMaterialPage> createState() => _MyLifeMaterialPageState();
}

//Private Class to help us use state in the stateful class because state is an abstract class
class _MyLifeMaterialPageState extends State<MyLifeMaterialPage> {
  int maxNumberOfyearsOnEarth = 90;
  int numberOfDaysLeftOnEarth = 0;

  TextEditingController ageEditingController = TextEditingController();

  void calculateLifeInDays() {
    //get the age
    int age = int.parse(ageEditingController.text);

    //get number of years left
    int numberOfYearsLeft = maxNumberOfyearsOnEarth - age;

    //Factor in leap years (Get number of extra days)
    int daysFromLeapyear = (numberOfYearsLeft / 4).round();

    // Convert years to days
    int numberOfDaysLeft = numberOfYearsLeft * 365;

    //get final number of days left
    int finalNumberOfDaysLeft = numberOfDaysLeft + daysFromLeapyear;

    //Final number of days
    numberOfDaysLeftOnEarth = finalNumberOfDaysLeft;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final appBorder = OutlineInputBorder(
      borderSide: BorderSide(width: 0.0, style: BorderStyle.none),
      borderRadius: BorderRadius.circular(5),
    );
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 246, 241, 241),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 246, 241, 241),
        elevation: 0,
        title: Text(
          "My life in days",
          style: TextStyle(
            fontFamily: GoogleFonts.lato().fontFamily,
            fontSize: 20.0,
            fontWeight: FontWeight.w700,
            color: Colors.deepOrange,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(3.0),
              child: Text(
                "You have ${NumberFormat('#,###').format(numberOfDaysLeftOnEarth)} days left on earth",
                style: GoogleFonts.montserrat(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.deepOrange,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(3.0),
              child: Text(
                "How old are you?",
                style: GoogleFonts.montserrat(
                  fontSize: 30,
                  fontWeight: FontWeight.w700, // or w900
                  color: Colors.deepOrange,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: ageEditingController,
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontFamily: GoogleFonts.lato().fontFamily,
                ),
                decoration: InputDecoration(
                  hintText: "Please enter your age",
                  hintStyle: const TextStyle(color: Colors.deepOrange),
                  prefixIcon: const Icon(Icons.calendar_month_outlined),
                  prefixIconColor: Colors.deepOrange,
                  filled: true,
                  fillColor: Color.fromARGB(255, 255, 255, 255),
                  focusedBorder: appBorder,
                  enabledBorder: appBorder,
                ),
                keyboardType: TextInputType.numberWithOptions(
                  // decimal: true
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: ElevatedButton(
                onPressed: calculateLifeInDays,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                  textStyle: TextStyle(
                    fontFamily: GoogleFonts.lato().fontFamily,
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
