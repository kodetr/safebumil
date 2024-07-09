import 'package:flutter/material.dart';
import 'package:app/features/isian/widget/custominput.dart';

class FormPage extends StatefulWidget {
  const FormPage({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  int currentStep = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.pink),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Isian Peta Digital",
            // style: TextStyle(color: Colors.pink),
          ),
          centerTitle: true,
          // backgroundColor: Colors.transparent,
          // elevation: 0.0,
        ),
        body: Container(
            padding: const EdgeInsets.all(20),
            child: Stepper(
              type: StepperType.vertical,
              currentStep: currentStep,
              onStepCancel: () => currentStep == 0
                  ? null
                  : setState(() {
                      currentStep -= 1;
                    }),
              onStepContinue: () {
                bool isLastStep = (currentStep == getSteps().length - 1);
                if (isLastStep) {
                  //Do something with this information
                } else {
                  setState(() {
                    currentStep += 1;
                  });
                }
              },
              onStepTapped: (step) => setState(() {
                currentStep = step;
              }),
              steps: getSteps(),
            )),
      ),
    );
  }

  List<Step> getSteps() {
    return <Step>[
      Step(
        state: currentStep > 0 ? StepState.complete : StepState.indexed,
        isActive: currentStep >= 0,
        title: const Text("Data Dasar KEHAMILAN"),
        content: const Column(
          children: [
            CustomInput(
              hint: "Nomor Rekam Medis",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Nomor Kartu Keluarga",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Nomor KTP/NIK",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Nama Ibu",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Nomor HP / No WA",
              inputBorder: OutlineInputBorder(),
            ),
          ],
        ),
      ),
      Step(
        state: currentStep > 1 ? StepState.complete : StepState.indexed,
        isActive: currentStep >= 1,
        title: const Text("Domisili"),
        content: const Column(
          children: [
            CustomInput(
              hint: "Provinsi",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Kabupaten",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Kecamatan",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Desa",
              inputBorder: OutlineInputBorder(),
            ),
            CustomInput(
              hint: "Alamat",
              inputBorder: OutlineInputBorder(),
            ),
          ],
        ),
      ),
      Step(
        state: currentStep > 2 ? StepState.complete : StepState.indexed,
        isActive: currentStep >= 2,
        title: const Text("Pembiayaan"),
        content: const Column(
          children: [
            CustomInput(
              hint: "BPJS",
              inputBorder: OutlineInputBorder(),
            ),
          ],
        ),
      ),
      Step(
        state: currentStep > 3 ? StepState.complete : StepState.indexed,
        isActive: currentStep >= 3,
        title: const Text("Data Dukung"),
        content: const Column(
          children: [
            CustomInput(
              hint: "Nama Pendamping",
              inputBorder: OutlineInputBorder(),
            ),
          ],
        ),
      ),
      Step(
        state: currentStep > 4 ? StepState.complete : StepState.indexed,
        isActive: currentStep >= 4,
        title: const Text("Kesimpulan"),
        content: const Column(
          children: [Text("data")],
        ),
      ),
    ];
  }
}
