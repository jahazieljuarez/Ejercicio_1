


class CuentaBancaria{

String titular;
double _saldo;
CuentaBancaria(this.titular,this._saldo);


double get consultarSaldo => _saldo;



void depositar(double monto){
if(monto>0){
_saldo += monto;

print("deposito exitoso. Se deposito: [\$$monto] || saldo actual: \$$_saldo\n");
}
else{
    print("Deposite una cantidad valida... \n");
}

}
void retirar (double monto){
if(monto > _saldo){
print("fondos insuficientes || saldo actual: \$$_saldo");
}

else if(monto == 0){
print("Retire una cantida valida\n");

}
else{
_saldo -= monto;
  print("Se ha retirado: \$$monto ||  saldo actual: \$$consultarSaldo");
}
}
}

