Future<List<String>> fetchNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['mouse','labtop','keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async{
  try{
    if(shouldFail){

    }
  }catch(){
    
  }
}