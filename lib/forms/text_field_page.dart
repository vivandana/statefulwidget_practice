import 'package:flutter/material.dart';

enum ProductTypeEnum {Downloadable, Deliverable}


class TextFieldPage extends StatefulWidget {
  const TextFieldPage({super.key});

  @override
  State<TextFieldPage> createState() => _TextFieldPageState();
}

class _TextFieldPageState extends State<TextFieldPage> {
  String _email = '';
  final TextEditingController _emailController = TextEditingController();

  final _formGlobalKey = GlobalKey<FormState>();

  bool? _checkbox, _listTileCheckbox = false;

  ProductTypeEnum? _productTypeEnum;

  bool variable = true;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      label: Text("Email Address"),
                      contentPadding: EdgeInsets.all(10)
                    ),
                    onChanged: (value){
                      setState(() {
                        _email = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20,),
                  Text("Your Email:-  $_email"),
                  const SizedBox(height: 50,),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                        label: Text("Email Address"),
                        contentPadding: EdgeInsets.all(10)
                    ),
                  ),
                  const SizedBox(height: 20,),
                  FilledButton(
                      onPressed: (){
                        print(_emailController.text.trim());
                      },
                      child: const Text("print the email")
                  ),
                  const SizedBox(height: 50,),
                  Container(
                    width: 300,
                    padding: EdgeInsets.all(15),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 2,
                        color: Colors.blueGrey
                      )
                    ),
                    child: Form(
                      key: _formGlobalKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              keyboardType: TextInputType.text,
                              maxLength: 20,
                              decoration: InputDecoration(
                                  counterText: '',
                                  label: Text("Title"),
                                  contentPadding: EdgeInsets.all(10)
                              ),
                              validator: (value){
                                if(value ==  null || value.isEmpty)
                                  {
                                    return 'You must enter a value';
                                  }
                                return null;
                              },
                            ),
                            SizedBox(height: 10,),
                            TextFormField(
                              keyboardType: TextInputType.text,
                              maxLength: 20,
                              decoration: InputDecoration(
                                  counterText: '',
                                  label: Text("Description"),
                                  contentPadding: EdgeInsets.all(10)
                              ),
                              validator: (value){
                                if(value ==  null || value.length<5)
                                {
                                  return 'You must enter description at least 5 character long';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 10,),
                            TextFormField(
                              keyboardType: TextInputType.number,
                              maxLength: 20,
                              decoration: InputDecoration(
                                counterText: '',
                                  label: Text("Quantity"),
                                  contentPadding: EdgeInsets.all(10)
                              ),
                              validator: (value){
                                if(value ==  null || value.length <= 1)
                                {
                                  return 'You must enter a quantity 1 or more than 1';
                                }
                                return null;
                              },
                            ),
                            // dropdown
                            // checkbox
                            // 1. checkbox
                            Checkbox(
                              tristate: true,
                              activeColor: Colors.blueGrey,
                                checkColor: Colors.white,
                                value: _checkbox,
                                onChanged: (value){
                                  setState(() {
                                    _checkbox = value!;
                                  });
                                }
                            ),
                            //2.  checkboxTile
                            CheckboxListTile(
                              tristate: true,
                                value: _listTileCheckbox,
                                title: Text('Top Product'),
                                onChanged: (value){
                                  setState(() {
                                    _listTileCheckbox = value!;
                                  });
                                },
                              controlAffinity: ListTileControlAffinity.leading,
                            ),
                            // Radio Button
                            // Radio()
                            Radio<ProductTypeEnum>(
                              activeColor: Colors.blueGrey,
                              value: ProductTypeEnum.Deliverable,
                              groupValue: _productTypeEnum,
                              onChanged: (val){
                                setState(() {
                                  _productTypeEnum = val!;
                                });
                              },
                            ),
                            // RadioListTile()
                            RadioListTile<ProductTypeEnum>(
                              activeColor: Colors.blueGrey,
                              contentPadding: EdgeInsets.all(0),
                                value: ProductTypeEnum.Downloadable,
                              groupValue: _productTypeEnum,
                              title: Text(ProductTypeEnum.Downloadable.name),
                              onChanged: (val){
                                setState(() {
                                  _productTypeEnum = val!;
                                });
                              },
                            ),
                            Switch(
                              // activeColor: Colors.blueGrey,
                                activeTrackColor: Colors.blueGrey,
                                padding: EdgeInsets.all(0),

                                value: variable,
                                onChanged: (val){
                                  setState(() {
                                    variable=val;
                                  });
                                }
                            ),
                            SizedBox(height: 10,),
                            FilledButton(
                                onPressed: (){
                                  _formGlobalKey.currentState?.validate();
                                },
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.blueGrey,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6)
                                  )
                                ),
                              child: Text("Add"),
                            )
                          ],
                        )
                    ),
                  ),

                ],
              ),
            ),
          ),

      ),
    );
  }
}
