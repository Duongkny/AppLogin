import 'package:dang_nhap/home.dart';
import 'package:flutter/material.dart';
import 'package:dang_nhap/login.dart';
class MyLogin extends StatefulWidget{

  @override
  // TODO: implement builder
  State<StatefulWidget> createState() => _MyLogin();
}

class _MyLogin extends State<MyLogin> {
  final _textController = TextEditingController();
  String _inputSDT = "";
  String _inputPass = "";
  bool _isPasswordVisible = true;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Đăng nhập"),
      ),
      body: Padding(padding: EdgeInsetsGeometry.symmetric(
        horizontal: 16.0,
      ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 10,),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Đăng nhập để nhận ưu đãi khi đặt xe"),
              ),
              SizedBox(height: 30,),
              TextField(
                decoration: InputDecoration(
                  labelText:"Số điện thoại",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onChanged: (value){
                  setState(() {
                    _inputSDT=value;
                  });
                },
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 30,),
              TextField(
                obscureText: _isPasswordVisible,
                decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: (){
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                        icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off)),
                    labelText: "Mật khẩu",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                ),
                onChanged: (value){
                  setState(() {
                    _inputPass=value;
                  });
                },
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap: (){},
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text("Quên mật khẩu"),
                ),

              ),
              SizedBox(height: 40,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:(){
                    if(_inputSDT == "" && _inputPass==""){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Vui lòng nhập đầy đủ thông tin!"),)
                      );
                    }else if (_inputSDT == "admin" && _inputPass=="123456"){
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Thông báo"),
                          content: const Text("Đăng nhâp thành công!"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyHome(),
                        ),
                      );
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Tài khoản hoặc mật khẩu không chính xác!"),)
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text("Đăng nhập"),
                ),
              ),

              Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Bạn chưa có tài khoản? ",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Chuyển sang màn hình đăng ký
                    },
                    child: Text(
                      "Đăng ký",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                  ),
                ],
              ),

            ],

          ),

        ),
      ),
    );

  }
}
