object FCupons: TFCupons
  Left = 0
  Top = 0
  Caption = 'Or'#231'amentos'
  ClientHeight = 432
  ClientWidth = 697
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
  PixelsPerInch = 96
  TextHeight = 19
  object PageControl1: TPageControl
    Left = 0
    Top = 41
    Width = 697
    Height = 391
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Lista'
      ExplicitTop = 24
      ExplicitWidth = 720
      ExplicitHeight = 395
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 689
        Height = 57
        Align = alTop
        TabOrder = 0
        ExplicitWidth = 720
        object lePesq: TLabeledEdit
          Left = 8
          Top = 24
          Width = 249
          Height = 27
          EditLabel.Width = 108
          EditLabel.Height = 19
          EditLabel.Caption = 'Crit'#233'rio de busca'
          TabOrder = 0
        end
        object btnPesq: TButton
          Left = 280
          Top = 10
          Width = 75
          Height = 25
          Caption = 'Buscar'
          TabOrder = 1
          OnClick = btnPesqClick
        end
      end
      object DBGrid1: TDBGrid
        Left = 0
        Top = 57
        Width = 689
        Height = 300
        Align = alClient
        DataSource = DM.dsCupons
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -16
        TitleFont.Name = 'Roboto Cn'
        TitleFont.Style = []
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Detalhes'
      ImageIndex = 1
      ExplicitWidth = 720
      ExplicitHeight = 389
    end
    object Itens: TTabSheet
      Caption = 'Itens'
      ImageIndex = 2
      OnShow = ItensShow
      ExplicitWidth = 720
      ExplicitHeight = 389
      object DBGrid2: TDBGrid
        Left = 0
        Top = 0
        Width = 689
        Height = 357
        Align = alClient
        DataSource = DM.dsCupomItens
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
    Width = 697
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 728
  end
end
