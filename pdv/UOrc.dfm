object FOrc: TFOrc
  Left = 0
  Top = 0
  Caption = 'Or'#231'amentos'
  ClientHeight = 432
  ClientWidth = 891
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Roboto Cn'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  PrintScale = poNone
  Visible = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 19
  object PageControl1: TPageControl
    Left = 0
    Top = 41
    Width = 891
    Height = 391
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Lista'
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 883
        Height = 57
        Align = alTop
        TabOrder = 0
        object lePesq: TLabeledEdit
          Left = 8
          Top = 24
          Width = 249
          Height = 27
          EditLabel.Width = 108
          EditLabel.Height = 19
          EditLabel.Caption = 'Crit'#233'rio de busca'
          TabOrder = 0
          OnKeyDown = lePesqKeyDown
        end
        object btnPesq: TButton
          Left = 272
          Top = 26
          Width = 75
          Height = 25
          Caption = 'Buscar'
          TabOrder = 1
          OnClick = btnPesqClick
        end
        object rgTipoSaida: TRadioGroup
          Left = 376
          Top = 0
          Width = 497
          Height = 51
          Caption = 'Selecione'
          Columns = 4
          ItemIndex = 0
          Items.Strings = (
            'Vendas'
            'Or'#231'amentos'
            'Empr'#233'stimos'
            'Cr'#233'dito Loja')
          TabOrder = 2
        end
      end
      object DBGrid1: TDBGrid
        Left = 0
        Top = 57
        Width = 883
        Height = 300
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Roboto Cn'
        TitleFont.Style = []
      end
    end
    object Itens: TTabSheet
      Caption = 'Itens'
      ImageIndex = 2
      OnShow = ItensShow
      object DBGrid2: TDBGrid
        Left = 0
        Top = 0
        Width = 883
        Height = 357
        Align = alClient
        TabOrder = 0
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Roboto Cn'
        TitleFont.Style = []
      end
    end
    object condPag: TTabSheet
      Caption = 'Formas de Pagamento'
      ImageIndex = 1
      OnShow = condPagShow
      object DBGrid3: TDBGrid
        Left = 0
        Top = 0
        Width = 883
        Height = 357
        Align = alClient
        TabOrder = 0
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Roboto Cn'
        TitleFont.Style = []
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 891
    Height = 41
    Align = alTop
    TabOrder = 1
    object DBNavigator1: TDBNavigator
      Left = 4
      Top = 8
      Width = 220
      Height = 25
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
      Hints.Strings = (
        'Primeira Venda/Orc '
        'Venda/Orc Anterior'
        'Pr'#243'xima Primeira Venda/Orc '
        #218'ltima Venda/Orc '
        'Insert record'
        'Delete record'
        'Edit record'
        'Post edit'
        'Cancel edit'
        'Refresh data'
        'Apply updates'
        'Cancel updates')
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = DBNavigator1Click
    end
  end
end
