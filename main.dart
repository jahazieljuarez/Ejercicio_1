import "dart:io";
import "cajero.dart";


void main(){

final cuenta1 = CuentaBancaria("Jahaziel", 5000);

stdout.write("                             BIENVENIDO AL SISTEMA ${cuenta1.titular}\n\n");

stdout.write("Ingrese una opcion:    1: Saldo actual   2: Depositar   3: Retirar   4: Salir\n");

bool salir = false;
while (salir == false){
String? opcion =stdin.readLineSync();

switch (opcion) {
  case "1":
    print("tu saldo actual es de:  \$${cuenta1.consultarSaldo}\n");
    break;

  case "2":
  stdout.write("Ingrese cuanto quiere depositar: \n");

 double? monto = double.tryParse(stdin.readLineSync()!);
cuenta1.depositar(monto!);
    break;

   case "3":
     stdout.write("Ingrese cuanto quiere retirar: ");

 double? monto = double.tryParse(stdin.readLineSync()!);
cuenta1.retirar(monto!);

  break;

  case "4":
print("Saliendo...");
salir = true;

break;
  default:
  print("Numero invalido");
}
}




}