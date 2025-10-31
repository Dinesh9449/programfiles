import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:kareclinic/utilities/colors.dart';
import 'package:kareclinic/screens/PatientRegistration/patientLsitPage.dart';
import 'package:kareclinic/screens/MasterManagement/masterManagementPage.dart';
import 'package:kareclinic/screens/Visitmanagrment/visitmanagement.dart';
import 'package:kareclinic/screens/Appointments/appointmentsPage.dart';
import 'package:kareclinic/utilities/fontStyle.dart';
import 'package:kareclinic/screens/Radiology/radiologyOrdersPage.dart';
import 'package:kareclinic/screens/Pharmacy/pharmacyPage.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> imglist = [
    'assests/hospital1.jpeg',
    'assests/hospital2.jpg',
    'assests/hospital3.jpeg',
    'assests/hospital4.jpeg',
    'assests/hospital5.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        centerTitle: true,
        title: ListTile(
          title: Text("KRANIUM LITE",
              textAlign: TextAlign.center, style: contentTitles),
          /* subtitle: Text(
            "Clinic",
            textAlign: TextAlign.center,
            style: contentTitles,
          ),*/
        ),
        actions: [
          TextButton(
            onPressed: (() => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: ((context) => Scaffold(
                          appBar: AppBar(
                              title: const Text(
                                "Notification",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                ),
                              ),
                              backgroundColor: LineColor),
                        ))))),
            child: Icon(
              Icons.notifications,
              color: LineColor,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CarouselSlider(
              items: imglist
                  .map((item) => Center(
                      child: Image.asset(
                        item,
                        fit: BoxFit.fill,
                        height: double.infinity,
                        width: double.infinity,
                      )))
                  .toList(),
              options: CarouselOptions(
                height: 200,
                viewportFraction: 1.0,
                enlargeCenterPage: false,
                autoPlay: true,
              )),
          Divider(thickness: 2, height: 2.0, color: LineColor
              // LineColor,
              ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.account_circle_sharp,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
              onPressed: (() => {
                        Get.to(() => PatientListPage())
                      } //MainScreen().launch(context)
                  ),
              child: Text(
                "Patient Registration",
                style: contentTitles,
                textAlign: TextAlign.center,
              ),
            ),
            Padding(padding: EdgeInsets.all(8.0)),
          ]),
          Divider(
            thickness: 2.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.access_time,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
              onPressed: (() => {Get.to(() => AppointmentsPage())}),
              child: Text(
                "Patient Appointments",
                style: contentTitles,
                textAlign: TextAlign.center,
              ),
            ),
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            //  userType == "Visit Management"
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.dashboard_rounded,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                      Get.to(() => VisitManegementPage(
                            screenfrom: 1,
                          ))
                    }),
                child: Text(
                  "Visit Management",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            //  userType == "Nursing Assessment"
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.co_present_sharp,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                          Get.to(() => VisitManegementPage(
                                screenfrom: 2,
                              ))
                        } //NursingAssessmentscreen().launch(context)
                    ),
                child: Text(
                  "Nursing Assessment",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 2,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.medical_information,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                      Get.to(() => VisitManegementPage(
                            screenfrom: 3,
                          ))
                    }),
                child: Text(
                  "Doctor Assessment",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 2,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.file_open,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                      Get.to(() => VisitManegementPage(
                            screenfrom: 4,
                          ))
                    }),
                child: Text(
                  "Billing",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            const Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.local_hospital,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                          Get.to(() => MasterManagementPage())
                        } //Mastermanagementscreen().launch(context)

                    ),
                child: Text(
                  "Master Management",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.report,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {} //Mastermanagementscreen().launch(context)
                    ),
                child: Text(
                  "Reports",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.local_pharmacy_rounded,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {
                          Get.to(() => RadiologyPage())
                        } //Mastermanagementscreen().launch(context)

                    ),
                child: Text(
                  "Radiology",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
          Divider(
            thickness: 3.0,
            height: 0.0,
            color: LineColor,
          ),
          Row(children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(
              Icons.medical_services_rounded,
              size: 30.0,
              color: LineColor,
            ),
            SizedBox(
                height: 35,
                child: VerticalDivider(
                  color: LineColor,
                  thickness: 2,
                  indent: 5,
                  endIndent: 0,
                )),
            TextButton(
                onPressed: (() => {Get.to(() => PharmacyPage())}),
                child: Text(
                  "Pharmacy",
                  style: contentTitles,
                  textAlign: TextAlign.center,
                ))
          ]),
        ],
      )),
    );
  }
}
