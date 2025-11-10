

class Contact{

 static  String Name="Yatin";
 static  String Email="PatilAkash";
  static String code="223332";
  static String PhoneNumber="233221";
  static String idCard="212331111";
  static bool savedata=true;

  
 static  void svaeData({String? name,String? email,String? Code,String? phonenumber,String? IdCard, bool? Savedata}){

    Name=name!;
    Email=email!;
    code=Code!;
    idCard=IdCard!;
    PhoneNumber=phonenumber!;
    savedata=Savedata!;
  }

}