import 'package:parceiro_module/src/models/parceiro.dart';

abstract class ParceiroRepository{
  abstract String url;

Future<List<Parceiro>> getId(int id);
Future<List<Parceiro>> getAll();
// Future<List<Parceiro>> getAllAdm();

Future<bool> editarParceiro(Parceiro parceiro);

Future<bool> novoParceiro(Parceiro parceiro);

}