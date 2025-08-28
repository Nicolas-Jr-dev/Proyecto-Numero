object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 15
  object Label1: TLabel
    Left = 256
    Top = 43
    Width = 29
    Height = 15
    Caption = 'Valor:'
  end
  object Label2: TLabel
    Left = 256
    Top = 99
    Width = 48
    Height = 15
    Caption = 'Posici'#243'n:'
  end
  object Label3: TLabel
    Left = 256
    Top = 155
    Width = 35
    Height = 15
    Caption = 'D'#237'gito:'
  end
  object Label4: TLabel
    Left = 256
    Top = 211
    Width = 47
    Height = 15
    Caption = 'Numero:'
  end
  object Label5: TLabel
    Left = 256
    Top = 264
    Width = 55
    Height = 15
    Caption = 'Resultado:'
  end
  object Edit1: TEdit
    Left = 320
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object Edit2: TEdit
    Left = 320
    Top = 96
    Width = 65
    Height = 23
    TabOrder = 1
  end
  object Edit3: TEdit
    Left = 320
    Top = 152
    Width = 65
    Height = 23
    TabOrder = 2
  end
  object Edit4: TEdit
    Left = 320
    Top = 208
    Width = 118
    Height = 23
    TabOrder = 3
  end
  object Edit5: TEdit
    Left = 317
    Top = 261
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object Button1: TButton
    Left = 160
    Top = 328
    Width = 75
    Height = 25
    Caption = 'Cargar'
    TabOrder = 5
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 296
    Top = 328
    Width = 75
    Height = 25
    Caption = 'Mostrar'
    TabOrder = 6
    OnClick = Button2Click
  end
  object MainMenu1: TMainMenu
    Left = 32
    Top = 32
    object Metodos1: TMenuItem
      Caption = 'Metodos'
      object amao1: TMenuItem
        Caption = 'Tama'#241'o'
      end
      object EliminarprimerDigito1: TMenuItem
        Caption = 'Eliminar primer Digito'
      end
      object AdicionarDigito1: TMenuItem
        Caption = 'Adicionar Digito'
      end
      object EliminarDigito1: TMenuItem
        Caption = 'Eliminar Digito'
      end
      object ModificarDigito1: TMenuItem
        Caption = 'Modificar Digito'
      end
      object InsertarDigito1: TMenuItem
        Caption = 'Insertar Digito'
      end
      object PosicionMenor1: TMenuItem
        Caption = 'Posicion Menor'
        OnClick = PosicionMenor1Click
      end
      object Digitomasrepetido1: TMenuItem
        Caption = 'Digito mas repetido'
        OnClick = Digitomasrepetido1Click
      end
      object DigitoMenosrepetido1: TMenuItem
        Caption = 'Digito Menos repetido'
        OnClick = DigitoMenosrepetido1Click
      end
    end
    object Modelos1: TMenuItem
      Caption = 'Modelos'
      object OrdenarDescendente1: TMenuItem
        Caption = 'Ordenar Descendente'
        OnClick = OrdenarDescendente1Click
      end
      object OrdenarAscendente1: TMenuItem
        Caption = 'Ordenar Ascendente'
        OnClick = OrdenarAscendente1Click
      end
      object OrdenarAdentroHaciaAfuera1: TMenuItem
        Caption = 'Ordenar Adentro Hacia Afuera'
        OnClick = OrdenarAdentroHaciaAfuera1Click
      end
      object OrdenarParesEImparesAsc1: TMenuItem
        Caption = 'Ordenar Pares E Impares Asc'
        OnClick = OrdenarParesEImparesAsc1Click
      end
      object OrdenarParesEImparesDesc1: TMenuItem
        Caption = 'Ordenar Pares E Impares Desc'
        OnClick = OrdenarParesEImparesDesc1Click
      end
      object OrdenarInterPrimoNoPrimo1: TMenuItem
        Caption = 'Ordenar Inter Primo No Primo'
        OnClick = OrdenarInterPrimoNoPrimo1Click
      end
      object ObtenerMenorde3Cifras1: TMenuItem
        Caption = 'Obtener Menor de 3 Cifras'
        OnClick = ObtenerMenorde3Cifras1Click
      end
      object EliminarRepetidosporParametro1: TMenuItem
        Caption = 'Eliminar Repetidos por Parametro'
        OnClick = EliminarRepetidosporParametro1Click
      end
      object EliminarLosDosDigMasRepetidos1: TMenuItem
        Caption = 'Eliminar Los Dos Dig Mas Repetidos'
        OnClick = EliminarLosDosDigMasRepetidos1Click
      end
      object EliminarDigitoMayorPrimo1: TMenuItem
        Caption = 'Eliminar Digito Mayor Primo'
        OnClick = EliminarDigitoMayorPrimo1Click
      end
      object EliminarDigitoMayorRepetido1: TMenuItem
        Caption = 'Eliminar Digito Mayor Repetido'
        OnClick = EliminarDigitoMayorRepetido1Click
      end
      object MayorTresCifras1: TMenuItem
        Caption = 'Mayor Tres Cifras'
        OnClick = MayorTresCifras1Click
      end
      object Existenumero1: TMenuItem
        Caption = 'Existe numero'
        OnClick = Existenumero1Click
      end
      object EliminarNumero1: TMenuItem
        Caption = 'Eliminar Numero'
        OnClick = EliminarNumero1Click
      end
      object EncontrarCombinacionMenorNumero1: TMenuItem
        Caption = 'Encontrar Combinacion Menor Numero'
        OnClick = EncontrarCombinacionMenorNumero1Click
      end
      object OrdenarFrecuenciaDescendente1: TMenuItem
        Caption = 'Ordenar Frecuencia Descendente'
        OnClick = OrdenarFrecuenciaDescendente1Click
      end
      object EliminarPrimoAladodePrimo1: TMenuItem
        Caption = 'Eliminar Primo A lado de Primo'
        OnClick = EliminarPrimoAladodePrimo1Click
      end
      object VerificarDigitos1: TMenuItem
        Caption = 'Verificar Digitos'
        OnClick = VerificarDigitos1Click
      end
    end
  end
end
