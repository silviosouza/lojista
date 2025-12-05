object FFab: TFFab
  Left = 0
  Top = 0
  Caption = 'Fabricante/Marca'
  ClientHeight = 418
  ClientWidth = 764
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poOwnerFormCenter
  Visible = True
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 16
  object PageControl3: TPageControl
    Left = 0
    Top = 0
    Width = 764
    Height = 418
    ActivePage = ts1
    Align = alClient
    TabOrder = 0
    TabPosition = tpBottom
    object ts1: TTabSheet
      Caption = 'Fabricantes'
      object PageControl1: TPageControl
        Left = 0
        Top = 0
        Width = 756
        Height = 323
        ActivePage = tsLista
        Align = alClient
        MultiLine = True
        TabOrder = 0
        object tsLista: TTabSheet
          Caption = '&Lista'
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 748
            Height = 57
            Align = alTop
            TabOrder = 0
            object sbPesq: TSpeedButton
              Left = 375
              Top = 16
              Width = 26
              Height = 25
              Glyph.Data = {
                42010000424D4201000000000000760000002800000011000000110000000100
                040000000000CC00000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
                DDDDD0000000D00DDDDDDDDDDDDDD0000000D000DDDDDDDDDDDDD0000000DD00
                0DDDDDDDDDDDD0000000DDD000D800008DDDD0000000DDDD0000777700DDD000
                0000DDDDD08EE777780DD0000000DDDD807E77777708D0000000DDDD07E77777
                7770D0000000DDDD077777777770D0000000DDDD077777777E70D0000000DDDD
                077777777E70D0000000DDDD80777777EE08D0000000DDDDD08777EEE80DD000
                0000DDDDDD00777700DDD0000000DDDDDDD800008DDDD0000000DDDDDDDDDDDD
                DDDDD0000000}
              OnClick = sbPesqClick
            end
            object edPesq: TLabeledEdit
              Left = 0
              Top = 16
              Width = 369
              Height = 24
              EditLabel.Width = 84
              EditLabel.Height = 16
              EditLabel.Caption = '&Procurar por...'
              TabOrder = 0
              OnKeyPress = edPesqKeyPress
            end
            object rgIniOuQqParte: TRadioGroup
              Left = 440
              Top = 0
              Width = 233
              Height = 49
              Caption = 'por...'
              Color = clBtnFace
              Columns = 2
              ItemIndex = 0
              Items.Strings = (
                'Qualquer parte'
                'In'#237'cio')
              ParentBackground = False
              ParentColor = False
              TabOrder = 1
            end
          end
          object DBGrid1: TDBGrid
            Left = 0
            Top = 57
            Width = 748
            Height = 235
            Align = alClient
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object tsFicha: TTabSheet
          Caption = '&Ficha'
          ImageIndex = 1
          OnShow = tsFichaShow
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label1: TLabel
            Left = 24
            Top = 27
            Width = 12
            Height = 16
            Caption = 'ID'
          end
          object Label2: TLabel
            Left = 24
            Top = 79
            Width = 33
            Height = 16
            Caption = 'Nome'
          end
          object DBEdit1: TDBEdit
            Left = 24
            Top = 49
            Width = 66
            Height = 24
            TabStop = False
            DataField = 'id'
            Enabled = False
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit2: TDBEdit
            Left = 24
            Top = 101
            Width = 641
            Height = 24
            DataField = 'nome'
            TabOrder = 1
          end
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 323
        Width = 756
        Height = 66
        Align = alBottom
        TabOrder = 1
        object DBNavigator1: TDBNavigator
          Left = 137
          Top = 8
          Width = 400
          Height = 42
          TabOrder = 0
          OnClick = DBNavigator1Click
        end
      end
    end
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 648
    Top = 39
  end
end
