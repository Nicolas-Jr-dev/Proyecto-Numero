unit UFPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Menus, UCNumero;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Button1: TButton;
    Button2: TButton;
    MainMenu1: TMainMenu;
    Metodos1: TMenuItem;
    amao1: TMenuItem;
    EliminarprimerDigito1: TMenuItem;
    AdicionarDigito1: TMenuItem;
    EliminarDigito1: TMenuItem;
    ModificarDigito1: TMenuItem;
    InsertarDigito1: TMenuItem;
    Modelos1: TMenuItem;
    PosicionMenor1: TMenuItem;
    OrdenarDescendente1: TMenuItem;
    OrdenarAscendente1: TMenuItem;
    OrdenarAdentroHaciaAfuera1: TMenuItem;
    OrdenarParesEImparesAsc1: TMenuItem;
    OrdenarParesEImparesDesc1: TMenuItem;
    OrdenarInterPrimoNoPrimo1: TMenuItem;
    ObtenerMenorde3Cifras1: TMenuItem;
    EliminarRepetidosporParametro1: TMenuItem;
    Digitomasrepetido1: TMenuItem;
    EliminarLosDosDigMasRepetidos1: TMenuItem;
    EliminarDigitoMayorPrimo1: TMenuItem;
    EliminarDigitoMayorRepetido1: TMenuItem;
    MayorTresCifras1: TMenuItem;
    Existenumero1: TMenuItem;
    EliminarNumero1: TMenuItem;
    EncontrarCombinacionMenorNumero1: TMenuItem;
    DigitoMenosrepetido1: TMenuItem;
    OrdenarFrecuenciaDescendente1: TMenuItem;
    EliminarPrimoAladodePrimo1: TMenuItem;
    VerificarDigitos1: TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure PosicionMenor1Click(Sender: TObject);
    procedure OrdenarDescendente1Click(Sender: TObject);
    procedure OrdenarAscendente1Click(Sender: TObject);
    procedure OrdenarAdentroHaciaAfuera1Click(Sender: TObject);
    procedure OrdenarParesEImparesAsc1Click(Sender: TObject);
    procedure OrdenarParesEImparesDesc1Click(Sender: TObject);
    procedure OrdenarInterPrimoNoPrimo1Click(Sender: TObject);
    procedure ObtenerMenorde3Cifras1Click(Sender: TObject);
    procedure EliminarRepetidosporParametro1Click(Sender: TObject);
    procedure Digitomasrepetido1Click(Sender: TObject);
    procedure EliminarLosDosDigMasRepetidos1Click(Sender: TObject);
    procedure EliminarDigitoMayorPrimo1Click(Sender: TObject);
    procedure EliminarDigitoMayorRepetido1Click(Sender: TObject);
    procedure MayorTresCifras1Click(Sender: TObject);
    procedure Existenumero1Click(Sender: TObject);
    procedure EliminarNumero1Click(Sender: TObject);
    procedure EncontrarCombinacionMenorNumero1Click(Sender: TObject);
    procedure DigitoMenosrepetido1Click(Sender: TObject);
    procedure OrdenarFrecuenciaDescendente1Click(Sender: TObject);
    procedure EliminarPrimoAladodePrimo1Click(Sender: TObject);
    procedure VerificarDigitos1Click(Sender: TObject);
  private
    { Private declarations }
    N: Numero;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  N.SetValor(StrToInt(Edit1.text));
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(N.GetValor);
end;

procedure TForm1.Digitomasrepetido1Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(N.DigMasRep);
end;

procedure TForm1.DigitoMenosrepetido1Click(Sender: TObject);
begin
  Edit5.Text:=intToStr(N.DigMenosRep);
end;

procedure TForm1.EliminarDigitoMayorPrimo1Click(Sender: TObject);
begin
   N.DeleteDigMayorPrimo;
end;

procedure TForm1.EliminarDigitoMayorRepetido1Click(Sender: TObject);
begin
  N.DeleteDigMayorRepetido;
end;

procedure TForm1.EliminarLosDosDigMasRepetidos1Click(Sender: TObject);
begin
  N.DeleteDosDigMasRep;
end;

procedure TForm1.EliminarNumero1Click(Sender: TObject);
begin
  N.DeleteNumero(StrToInt(Edit4.Text));
end;

procedure TForm1.EliminarPrimoAladodePrimo1Click(Sender: TObject);
begin
  N.DeletePrimoAlLadoPrimo;
end;

procedure TForm1.EliminarRepetidosporParametro1Click(Sender: TObject);
begin
   N.DeleteRep(StrToInt(Edit4.Text));
end;

procedure TForm1.EncontrarCombinacionMenorNumero1Click(Sender: TObject);
begin
  Edit5.Text:=intToStr(N.GetCombMenor);
end;

procedure TForm1.Existenumero1Click(Sender: TObject);
begin
  if (N.ExisteNum(StrToInt(Edit4.Text))) then
  begin
     Edit5.Text:='True';
  end else begin
     Edit5.Text:='False';
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  N:=Numero.Create;
end;

procedure TForm1.MayorTresCifras1Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(N.MayorTresCifras);
end;

procedure TForm1.ObtenerMenorde3Cifras1Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(N.MenorTresCifras);
end;

procedure TForm1.OrdenarAdentroHaciaAfuera1Click(Sender: TObject);
begin
  N.OrdenarAdentroHaciaAfuera;
end;

procedure TForm1.OrdenarAscendente1Click(Sender: TObject);
begin
  N.OrdenarAscendente;
end;

procedure TForm1.OrdenarDescendente1Click(Sender: TObject);
begin
  N.OrdenarDescendente;
end;

procedure TForm1.OrdenarFrecuenciaDescendente1Click(Sender: TObject);
begin
  N.OrdenarPorFrecuenciaDesc;
end;

procedure TForm1.OrdenarInterPrimoNoPrimo1Click(Sender: TObject);
begin
  N.OrdenarInterPrimoNoPrimo;
end;

procedure TForm1.OrdenarParesEImparesAsc1Click(Sender: TObject);
begin
  N.OrdenarParesImparesAsc;
end;

procedure TForm1.OrdenarParesEImparesDesc1Click(Sender: TObject);
begin
  N.OrdenarParesImparesDesc;
end;

procedure TForm1.PosicionMenor1Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(N.PosMenor);
end;

procedure TForm1.VerificarDigitos1Click(Sender: TObject);
begin
  if (N.VerificarDig(StrToInt(Edit4.Text))) then
  begin
     Edit5.Text:='True';
  end else begin
     Edit5.Text:='False';
  end;
end;

end.
