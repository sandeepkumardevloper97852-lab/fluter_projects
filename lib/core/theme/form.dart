import 'package:flutter/material.dart';
class HomePageForm extends StatefulWidget {
  const HomePageForm({super.key});

  @override
  State<HomePageForm> createState() => _HomePageFormState();
}

class _HomePageFormState extends State<HomePageForm> {
  @override
  Widget build(BuildContext context) {
    bool isValidPan(String pan){
      final panRegx = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}');
      return panRegx.hasMatch(pan);

    }
    TextEditingController pancardController = TextEditingController();
    final _formkey = GlobalKey<FormState>();
    return Scaffold(
      body: Center(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              TextFormField(
                controller: pancardController,
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return "Pan Number is Required";
                  }else if(!isValidPan(value)){
                    return "Invalid Pan Number";
                  }

                },
                decoration: InputDecoration(
                    hintText: "Pan Card",
                    border: OutlineInputBorder(
                    )
                ),
              ),
              ElevatedButton(onPressed: (){
                if(_formkey.currentState!.validate()){
                  print("Valid Pan Card");
                }

              }, child: Text("Submit")),
            ],
          ),
        ),
      ),

    );
  }
}
