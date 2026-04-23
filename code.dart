void main () async {
  print("A");
  print("B");
  try{
    await Future.delayed(Duration(seconds: 3),(){
      return int.parse("5K");
    }).then((value){
      print(value);
    });
  }catch(e){
    print(e);
  }
  print("C");
  print("D");
}