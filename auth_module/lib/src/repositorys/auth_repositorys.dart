abstract class AuthRepositorys{

  abstract String baseUrl;

  Future<Map<String,dynamic>> login(String usuario, String senha);
}