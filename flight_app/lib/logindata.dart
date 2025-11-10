

class LoginData {
  
  static String Email="Demo";
  static String Name="Mark";
  static String phoneNumber="1233455";
  static bool check=true;


    static loginSavedata({required email,required name,required PhoneNumber,required ischeck}){
      Email=email;
      Name=name;
      check=ischeck;
      phoneNumber=PhoneNumber;
    }


}