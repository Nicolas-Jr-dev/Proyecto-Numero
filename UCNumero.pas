unit UCNumero;

interface
uses SysUtils, Math;
type
   Numero = Class
   Private
     Valor: Cardinal;

   Public
     function GetValor: Cardinal;
     function Size: byte;
     function GetPos(d: byte): byte;
     function PosMenor: byte;
     function PosMayor: byte;
     function GetDigit(p: byte): byte;
     function PosMenorPar: byte;
     Function PosMenorImpar: byte;
     Function CantDigPares: byte;
     Function CantDigImpares: byte;
     Function PosPrimo: byte;
     Function PosNoPrimo: byte;
     function MenorTresCifras: Word;
     function MayorTresCifras: word;
     function DigMasRep: byte;
     function SegundoMasRep: byte;
     function CantDig(d: byte): byte;
     function PosMayorPrimo: byte;
     function EsPrimo(d: byte): boolean;
     function ExisteNum(x: Cardinal): boolean;
     function GetCombMenor: Cardinal;
     function PosMenorDisCero: byte;
     function CantCeros: byte;
     function DigMenosRep: byte;
     function VerificarDig(x: cardinal): boolean;

     procedure SetValor(v: Cardinal);
     procedure DeletePrimero;
     procedure AddDigit(d: Byte);
     procedure InsertDigit(p,d: Byte);
     procedure DeleteDigit(p: Byte);
     Procedure DeleteDigit2(d: byte);
     procedure ModDigit(p,d: byte);
     procedure OrdenarDescendente;
     procedure OrdenarAscendente;
     procedure OrdenarAdentroHaciaAfuera;
     Procedure OrdenarParesImparesAsc;
     Procedure OrdenarParesImparesDesc;
     Procedure OrdenarInterPrimoNoPrimo;
     Procedure OrdenarPorFrecuenciaDesc;
     Procedure DeleteNume(n: cardinal);
     Procedure DeleteRep(n: cardinal);
     Procedure DeleteDosDigMasRep;
     Procedure DeleteDigMayorPrimo;
     Procedure DeleteDigMayorRepetido;
     Procedure DeleteNumero(n: cardinal); //Elimina todos los numeros sin dejar repetidos
     Procedure DeletePrimoAlLadoPrimo;

   End;
implementation

{ Numero }

procedure Numero.AddDigit(d: Byte);
begin
  Valor:=Valor*10+d;
end;

function Numero.CantCeros: byte;
var d,c: byte;
    x: cardinal;
begin
  x:=valor; c:=0;
  repeat
    d:=x mod 10;
    x:=x div 10;
    if d=0 then
      inc(c)
  until x=0;
  result:=c;
end;

function Numero.CantDig(d: byte): byte;
var c,r: byte;
    x: cardinal;
begin
   x:=valor; c:=0;
   repeat
     r:=x mod 10;
     x:=x div 10;
     if r=d then
      inc(c);
   until x=0;
   result:=c;
end;

function Numero.CantDigImpares: byte;
var d,c: byte;
    x: cardinal;
begin
  c:=0; x:=valor;
  repeat
    d:=x mod 10;
    x:=x div 10;
    if d mod 2<>0 then
      inc(c);
  until x=0;
  result:=c;
end;

function Numero.CantDigPares: byte;
var d,c: byte;
    x: cardinal;
begin
  c:=0; x:=valor;
  repeat
    d:=x mod 10;
    x:=x div 10;
    if d mod 2=0 then
      inc(c);
  until x=0;
  result:=c;
end;

procedure Numero.DeleteDigit(p: Byte);
var k,n1,n2: Cardinal;
begin
  k:=trunc(power(10,p-1));
  n1:=Valor div k div 10;
  n2:=Valor mod k;
  Valor:=n1*k+n2;
end;

procedure Numero.DeleteDigit2(d: byte);
var k,n1,n2,p: Cardinal;
begin
  k:=trunc(power(10,getPos(d)-1));
  n1:=Valor div k div 10;
  n2:=Valor mod k;
  Valor:=n1*k+n2;
end;

procedure Numero.DeleteDigMayorPrimo;
var i,d: byte;
begin
  d:=getDigit(PosMayorPrimo);
  for i := 1 to cantDig(d) do
  begin
    deleteDigit(PosMayorPrimo);
  end;
end;

procedure Numero.DeleteDigMayorRepetido;
var d,i: byte;
begin
  d:=getDigit(posMayor);
  for i :=1 to cantDig(d) do
  begin
    deleteDigit(posMayor);
  end;
end;

procedure Numero.DeleteDosDigMasRep;
var s,d,r: byte;
    x: cardinal;
begin
  s:=0;
  while s<2 do
  begin
    x:=valor;
    d:=DigMasRep;
    if CantDig(d)>CantDig(SegundoMasRep) then
    begin
      repeat
        r:=x mod 10;
        x:=x div 10;
      until r=d;
      repeat
        r:=x mod 10;
        x:=x div 10;
        if r=d then
        begin
          deleteDigit2(r);
        end;
      until x=0;
    end;
    inc(s);
  end;
end;

procedure Numero.DeleteNume(n: Cardinal);
var k,m,p1,p2,x,r: cardinal;
    p: byte;
//123456, n=34
begin
   k:=trunc(power(10,(trunc(log10(n)+1))));  //Cacular la potencia de 10 de 34->100
   x:=valor;
   repeat
     r:=x mod k;
     x:=x div 10;
   until n=r;  //Ubicarnos en 1234
   p:=GetPos(r mod 10); //Obtenemos la posicion de inicio de 34->3
   m:=trunc(power(10,p-1));  //Partir nuestro numero->100
   p1:=(valor div m) div k;  //Elimina el 34 con k(100)
   p2:=valor mod m;
   valor:=p1*m+p2;     //Junta todo
end;

procedure Numero.DeleteNumero(n: cardinal);
var r,k,x: cardinal;
    dimN: byte;
begin
  dimN:=Trunc(Log10(n))+1;
  if (dimN>0) and (dimN<=Size) then
  begin
    x:=valor;
    k:=trunc(power(10,dimN));
    repeat
      r:=x mod k;
      x:=x div 10;
      if r=n then
        deleteNume(r);
    until x=0;
  end else raise Exception.Create('Error de Rango de N');
end;

procedure Numero.DeletePrimero;
begin
  Valor:=Valor div 10;
end;

procedure Numero.DeletePrimoAlLadoPrimo;
var x: cardinal;
    r: byte;
begin
   x:=valor;
   while x>10 do
   begin
     r:=x mod 100;
     x:=x div 10;
     if EsPrimo(r div 10) and EsPrimo(r mod 10) then
     begin
        deleteDigit2(r mod 10);
     end;
   end;
end;

procedure Numero.DeleteRep(n: cardinal);
var x, k,r: cardinal;
begin
  x:=valor;
  k:=trunc(Power(10,trunc(log10(n)+1)));
  //Encontrar el primer n
  repeat
    r:=x mod k;
    x:=x div 10;
  until r=n;
  //Eliminar Los que le siguen
  repeat
    r:=x mod k;
    x:=x div 10;
    if r=n then
    begin
      deleteNume(r);
    end;
  until x=0;
end;

function Numero.DigMasRep: byte;
var r1,r2,m: byte;
    c1, c2: byte;
    x, y: cardinal;
begin
  x:=valor;
  c2:=0; //Inicializa los contadores
  repeat
    r1:=x mod 10;
    x:=x div 10;
    c1:=0;
    y:=valor;
    repeat
      r2:=y mod 10;
      y:=y div 10;
      if r1=r2 then
      begin
        inc(c1);
      end;
    until y=0;
    if c1>=c2 then
    begin
      c2:=c1;
      m:=r1;
    end;
  until x=0;
  result:=m;
end;

function Numero.DigMenosRep: byte;
var r1,r2,m,c1,c2: byte;
    x,y: cardinal;
begin
   x:=valor;
   c1:=0;
   c2:=10;
   repeat
     r1:=x mod 10;
     x:=x div 10;
     c1:=0;
     y:=valor;
     repeat
       r2:=y mod 10;
       y:=y div 10;
       if r1=r2 then
       begin
         inc(c1);
       end;
     until y=0;
     if c1<c2 then
     begin
       c2:=c1;
       m:=r1;
     end;
   until x=0;
   result:=m;
end;

function Numero.EsPrimo(d: byte): boolean;
begin
   result:=(d=2) or (d=3) or (d=5) or (d=7);
end;

function Numero.ExisteNum(x: Cardinal): boolean;
var r,k: cardinal;
    n: byte;
begin
  n:=trunc(log10(x))+1;  r:=0;
  if n<=Size then
  begin
    k:=trunc(power(10,n));
    repeat
       r:=valor mod k;
       valor:=valor div 10;
    until (valor=0) or (r=x);
  end else raise Exception.Create('Error de rango');
  result:=r=x;
end;

function Numero.GetCombMenor: Cardinal;
var x: cardinal;
    d,p,i: byte;
begin
  x:=0;
  d:=GetDigit(PosMenorDisCero);
  x:=x*10+d;
  deleteDigit(PosMenorDisCero);
  while valor>0 do
  begin
    d:=GetDigit(PosMenor);
    x:=x*10+d;
    deleteDigit(PosMenor);
  end;
  result:=x;
end;

function Numero.GetDigit(p: byte): byte;
var k,x: cardinal;
begin
  x:=valor;
  k:=trunc(power(10,p-1));
  result:=(x div k) mod 10;
end;

function Numero.GetPos(d: byte): byte;
var r,p: byte;
    x: cardinal;
begin
  x:=valor;
  p:=0;
  repeat
     r:=x mod 10;
     x:=x div 10;
     inc(p);
  until d=r;
  result:=p;
end;
function Numero.GetValor: Cardinal;
begin
  result:=Valor;
end;

procedure Numero.InsertDigit(p, d: Byte);
Var k,n1,n2: Cardinal;
begin
  k:=trunc(power(10,p-1));
  n1:=Valor div k;
  n2:=valor mod k;
  Valor:=(n1*10+d)*k+n2;
end;


function Numero.MayorTresCifras: word;
var r, m: word;
begin
  m:=0;
  while valor>100 do
  begin
    r:=valor mod 1000;
    valor:=valor div 10;
    if r>m then
      m:=r;
  end;
  result:=m;
end;

function Numero.MenorTresCifras: Word;
var m,r: Word;
begin
  m:=1000;
  while valor>100 do
  begin
    r:=valor mod 1000;
    valor:=valor div 10;
    if r<m then
    begin
      m:=r;
    end;
  end;
  result:=m;

end;

procedure Numero.ModDigit(p, d: byte);
var k,n1,n2: Cardinal;
begin
  k:=trunc(power(10,p-1));
  n1:=Valor div k;
  n2:=Valor mod k;
  Valor:=(n1 div 10*10+d)*k+n2;
end;

procedure Numero.OrdenarAdentroHaciaAfuera;
var x,m: cardinal;
    d,s: byte;
begin
  x:=0; m:=1; s:=0;
  while valor>0 do
  begin
    if s=0 then
    begin
      d:=GetDigit(posMenor);
      x:=x+m*d;
      inc(s);//s:=s+1;
    end else begin
      d:=GetDigit(posMenor);
      x:=x*10+d;
      s:=0;
    end;
    m:=m*10;
    deleteDigit(posMenor);
  end;
  valor:=x;
end;

procedure Numero.OrdenarAscendente;
var x,m: cardinal;
    d: byte;
begin
   x:=0; m:=1;
   while valor>0 do
   begin
     d:=getDigit(PosMenor);
     x:=x+m*d;
     deleteDigit(posmenor);
     m:=m*10;
   end;
   valor:=x;
end;

procedure Numero.OrdenarDescendente;
var x: cardinal;
    d: byte;
begin
  x:=0;
  while valor>0 do
  begin
    d:=getDigit(posMenor);
    x:=x*10+d;
    deleteDigit(posMenor);
  end;
  valor:=x;
end;

procedure Numero.OrdenarInterPrimoNoPrimo;
var d,s: byte;
    x: cardinal;
begin
  x:=0; s:=0;
   while valor>0 do
   begin
     if s=0 then
     begin
       x:=x*10+getDigit(PosPrimo);
       DeleteDigit(PosPrimo);
       inc(s);
     end else begin
        x:=x*10+getDigit(PosNoPrimo);
       DeleteDigit(PosNoPrimo);
       s:=0;
     end;
   end;
   valor:=x;
end;

procedure Numero.OrdenarParesImparesAsc;
var x,m: cardinal;
    i,d: byte;
begin
  x:=0; m:=1;
  for i := 1 to CantDigPares do
    begin
      d:=getDigit(posMenorPar);
      x:=x+m*d;
      m:=m*10;
      deleteDigit(posMenorPar);
    end;
  for i := 1 to CantDigImpares do
    begin
      d:=getDigit(posMenorImpar);
      x:=x+m*d;
      m:=m*10;
      deleteDigit(posMenorImpar);
    end;
    valor:=x;
end;

procedure Numero.OrdenarParesImparesDesc;
var x: cardinal;
    i,d: byte;
begin
  x:=0;
  for i := 1 to CantDigImpares do
    begin
      d:=GetDigit(posMenorImpar);
      x:=x*10+d;
      deleteDigit(posMenorImpar);
    end;
   for i := 1 to CantDigPares do
    begin
      d:=GetDigit(posMenorPar);
      x:=x*10+d;
      deleteDigit(posMenorPar);
    end;
    valor:=x;
end;

procedure Numero.OrdenarPorFrecuenciaDesc;
var x: cardinal;
    p,d,i,n: byte;
begin
   x:=0;
   while valor>0 do
   begin
     d:=DigMenosRep;
     n:=CantDig(d);
     for i := 1 to n do
     begin
       p:=getPos(d);
       x:=x*10+GetDigit(p);
       deleteDigit(p);
     end;
   end;
   valor:=x;
end;

function Numero.PosMayor: byte;
var x: cardinal;
    m,r,pm,pr: byte;
begin
  x:=valor;
  m:=0;
  pm:=0;
  pr:=1;
  repeat
    r:=x mod 10;
    x:=x div 10;
    if (r>m) then
    begin
      m:=r;
      pm:=pr;
    end;
    inc(pr);
  until x=0;
  result:=pm;
end;

function Numero.PosMayorPrimo: byte;
var x: cardinal;
    m,r,pm,pr: byte;
    sw: boolean;
begin
  x:=valor;
  m:=0;
  pm:=0;
  pr:=1;
  while x>0 do
  begin
    r:=x mod 10;
    x:=x div 10;
    if EsPrimo(r) then
    begin
      if (r>m) then
      begin
        m:=r;
        pm:=pr;
      end;
    end;
    inc(pr);
  end;
  result:=pm;
end;

function Numero.PosMenor: byte;
var x: cardinal;
    m,r,pm,pr: byte;
begin
  x:=valor;
  m:=9;
  pm:=0;
  pr:=1;
  repeat
    r:=x mod 10;
    x:=x div 10;
    if (r<=m) then
    begin
      m:=r;
      pm:=pr;
    end;
    inc(pr);
  until x=0;
  result:=pm;
end;

function Numero.PosMenorDisCero: byte;
var x: cardinal;
    m,r,pm,pr: byte;
    sw: boolean;
begin
  x:=valor;
  m:=9;
  pm:=0;
  pr:=1;
  while x>0 do
  begin
    r:=x mod 10;
    x:=x div 10;
    if r<>0 then
    begin
      if (r<m) then
      begin
        m:=r;
        pm:=pr;
      end;
    end;
    inc(pr);
  end;
  result:=pm;
end;

function Numero.PosMenorImpar: byte;
var x: cardinal;
    m,r,pm,pr: byte;
    sw: boolean;
begin
  x:=valor;
  m:=9;
  pm:=0;
  pr:=1;
  while x>0 do
  begin
    r:=x mod 10;
    x:=x div 10;
    if r mod 2<>0 then
    begin
      if (r<m) then
      begin
        m:=r;
        pm:=pr;
      end;
    end;
    inc(pr);
  end;
  result:=pm;
end;

function Numero.PosMenorPar: byte;
var x: cardinal;
    m,r,pm,pr: byte;
    sw: boolean;
begin
  x:=valor;
  m:=9;
  pm:=0;
  pr:=1;
  while x>0 do
  begin
    r:=x mod 10;
    x:=x div 10;
    if r mod 2=0 then
    begin
      if (r<m) then
      begin
        m:=r;
        pm:=pr;
      end;
    end;
    inc(pr);
  end;
  result:=pm;
end;

function Numero.PosNoPrimo: byte;
var d,p: byte;
    x: cardinal;
begin
  x:=valor; p:=0;
  repeat
    d:=x mod 10;
    x:=x div 10;
    inc(p);
  until (d<>2) or (d<>3) or (d<>5) or (d<>7);
  result:=p;
end;

function Numero.PosPrimo: byte;
var d,p: byte;
    x: cardinal;
begin
  x:=valor; p:=0;
  repeat
    d:=x mod 10;
    x:=x div 10;
    inc(p);
  until (d=2) or (d=3) or (d=5) or (d=7);
  result:=p;
end;

function Numero.SegundoMasRep: byte;
var r1,r2,m,dmax: byte;
    c1, c2: byte;
    x, y: cardinal;
begin
  x:=valor;
  c2:=0; //Inicializa los contadores
  dmax:=DigMasRep;
  repeat
    r1:=x mod 10;
    x:=x div 10;
    if r1<>dmax then
    begin
      c1:=0;
      y:=valor;
      repeat
        r2:=y mod 10;
        y:=y div 10;
        if r1=r2 then
        begin
          inc(c1);
        end;
      until y=0;
      if c1>=c2 then
      begin
        c2:=c1;
        m:=r1;
      end;
    end;
  until x=0;
  result:=m;
end;

procedure Numero.SetValor(v: Cardinal);
begin
  valor:=v;
end;

function Numero.Size: byte;
begin
   result:=trunc(log10(valor)+1);
end;

function Numero.VerificarDig(x: cardinal): boolean;
var n: cardinal;
    c,dim,dv,dn: byte;
    sw: boolean;
begin
  c:=0;
  dim:=size;
  repeat
    dv:=valor mod 10;
    valor:=valor div 10;
    n:=x;
    sw:=false;
    repeat
      dn:=n mod 10;
      n:=n div 10;
      if dn=dv then
      begin
        inc(c);
        sw:=true;
      end;
    until (n=0) or (sw=true);
  until valor=0;
  result:=c>=dim;
end;

end.
