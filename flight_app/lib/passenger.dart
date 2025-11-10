

class Passenger {

   static  String Name="Yatin";
 static  String Email="PatilAkash";
  static String code="223332";
  static String idCard="212331111";
  static bool savedata=true;


   static  void svaeData({String? name,String? email,String? Code,String? IdCard, bool? Savedata}){

    Name=name!;
    Email=email!;
    code=Code!;
    idCard=IdCard!;
    savedata=Savedata!;
  }

}