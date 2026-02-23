import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController nameController = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  int selectedRadio = 0;
  double sliderValue = 0.0;
  String? chosenElement = 'E1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false, 
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          }, 
        ),
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                    content: Text('SnackBar'),
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    dismissDirection: DismissDirection.vertical,
                    ),
                  );
                }, 
                child: Text('SnackBar'),
                ),

              const SizedBox(height: 10),

              ElevatedButton(onPressed: (){
                showDialog(
                  context: context,
                  builder: (context) {
                    // return AboutDialog();
                    return AlertDialog(
                      title: Text('Alert title'),
                      content: Text('Alert content'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('Close'),
                        ),
                      ],
                    );
                  },
                );
              }, 
              child: Text('Show Dialog')),
              const SizedBox(height: 10),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Name',
                ),
                onEditingComplete: () {
                  setState(() {});
                },
              ),
                
              Text(nameController.text),
                
              const SizedBox(height: 10),
                
              DropdownButton(
                value: chosenElement,
                items: [
                  DropdownMenuItem(value: 'E1', child: Text('Element 1')),
                  DropdownMenuItem(value: 'E2', child: Text('Element 2')),
                  DropdownMenuItem(value: 'E3', child: Text('Element 3')),
                ], 
                onChanged: (String? value){
                setState(() {
                  chosenElement = value;
                });
              }),
                
              Text(chosenElement ?? 'No element chosen'),
                
              const SizedBox(height: 10),
                
              Checkbox(
                // tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
                
              CheckboxListTile(
                // tristate: true,
                title: Text('Check Here'),
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
                
              Switch(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
                
              SwitchListTile.adaptive(
                title: Text('Switch Here'),
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
                
              Slider.adaptive(
                max: 10,
                divisions: 10,
                value: sliderValue,
                onChanged: (value) {
                  setState(() {
                    sliderValue = value;
                    // print(value);
                  });
                },
              ),
                
              // Image.asset('assets/images/bg.jg'),
              // Image.asset('assets/images/bg.jpg'),
              // RadioListTile(
              //   title: Text('Radio 1'),
              //   value: selectedRadio,
              //   groupValue: selectedRadio,
              //   onChanged: (int? value) {
              //     setState(() {
              //       selectedRadio = value!;
              //     });
              //   },
              // ),
                
              // with splash
              InkWell(
                splashColor: const Color.fromARGB(255, 22, 168, 241),
                onTap: () {
                  // print('InkWell tapped');
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  // color: Colors.grey,
                  child: Text('InkWell'),
                ),
              ),
              const SizedBox(height: 10),
                
              // without splash
              GestureDetector(
                onTap: () {
                  // print('GestureDetector tapped');
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.green,
                  // child: Text('GestureDetector'),
                ),
              ),
              
                
              BackButton(),
              CloseButton(),
              FilledButton(onPressed: (){}, child: Text('Tap here')),
              OutlinedButton(onPressed: (){}, child: Text('Outlined')),
              TextButton(onPressed: (){}, child: Text('TextButton')),
            ],
          ),
        ),
      ),
    );
  }
}
