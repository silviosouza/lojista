object FMain: TFMain
  Left = 0
  Top = 0
  Caption = 'Lojista Retaguarda'
  ClientHeight = 299
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu1
  OldCreateOrder = False
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 280
    Width = 635
    Height = 19
    Panels = <>
    SimplePanel = True
    SimpleText = 'Simple text'
  end
  object MainMenu1: TMainMenu
    Left = 312
    Top = 152
    object abelas1: TMenuItem
      Caption = 'Tabelas'
      object Categorias2: TMenuItem
        Caption = 'Categorias'
        OnClick = Categorias2Click
      end
      object Fabricantes1: TMenuItem
        Caption = 'Fabricantes'
        OnClick = Fabricantes1Click
      end
      object Produtos1: TMenuItem
        Caption = 'Produtos'
        OnClick = Produtos1Click
      end
      object Pessoas1: TMenuItem
        Caption = 'Pessoas'
        OnClick = Pessoas1Click
      end
      object Filiais1: TMenuItem
        Caption = 'Filiais'
        OnClick = Filiais1Click
      end
      object FormasdePagamento1: TMenuItem
        Caption = 'Formas de Pagamento'
        OnClick = FormasdePagamento1Click
      end
      object NaturezadaOperao1: TMenuItem
        Caption = 'Natureza da Opera'#231#227'o'
        OnClick = NaturezadaOperao1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Sair1: TMenuItem
        Caption = 'Sair'
        OnClick = Sair1Click
      end
    end
    object Categorias1: TMenuItem
      Caption = 'Movimenta'#231#227'o'
      object Produtos2: TMenuItem
        Caption = 'Entradas'
        OnClick = Produtos2Click
      end
      object Inventrio1: TMenuItem
        Caption = 'Invent'#225'rio'
        object Inventariar1: TMenuItem
          Caption = 'Inventariar'
          OnClick = Inventariar1Click
        end
        object Listarprodutos1: TMenuItem
          Caption = 'Listar produtos'
          OnClick = Listarprodutos1Click
        end
      end
      object Faltasdeprodutos1: TMenuItem
        Caption = 'Faltas de produtos'
        OnClick = Faltasdeprodutos1Click
      end
    end
    object Financeiro1: TMenuItem
      Caption = 'Financeiro'
      object AReceber1: TMenuItem
        Caption = 'A Receber'
      end
      object APagar1: TMenuItem
        Caption = 'A Pagar'
      end
    end
    object Configuraes1: TMenuItem
      Caption = 'Configura'#231#245'es'
      object Usurios1: TMenuItem
        Caption = 'Usu'#225'rios'
        OnClick = Usurios1Click
      end
      object Empresas1: TMenuItem
        Caption = 'Empresas'
        OnClick = Empresas1Click
      end
      object ImpressoraPDV1: TMenuItem
        Caption = 'Impressora PDV'
        OnClick = ImpressoraPDV1Click
      end
    end
    object Manuteno1: TMenuItem
      Caption = 'Manuten'#231#227'o'
      object Backup1: TMenuItem
        Caption = 'Backup'
        OnClick = Backup1Click
      end
    end
    object Sobre1: TMenuItem
      Caption = 'Sobre'
    end
  end
end
