object FManCaixa: TFManCaixa
  Left = 0
  Top = 0
  Caption = 'Lan'#231'amentos do Caixa'
  ClientHeight = 610
  ClientWidth = 671
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 16
  object PageControl1: TPageControl
    Left = 16
    Top = 32
    Width = 640
    Height = 561
    ActivePage = Caixas
    TabOrder = 0
    object Caixas: TTabSheet
      Caption = 'Caixas'
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 632
        Height = 65
        Align = alTop
        TabOrder = 0
        object Label1: TLabel
          Left = 16
          Top = 24
          Width = 31
          Height = 16
          Caption = 'Data:'
        end
        object Button1: TButton
          Left = 205
          Top = 16
          Width = 92
          Height = 33
          Caption = 'Buscar'
          TabOrder = 0
          OnClick = Button1Click
        end
        object DatePicker1: TDatePicker
          Left = 49
          Top = 16
          Date = 45831.000000000000000000
          DateFormat = 'dd/MM/yyyy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          TabOrder = 1
        end
      end
      object DBGrid1: TDBGrid
        Left = 16
        Top = 112
        Width = 600
        Height = 409
        DataSource = DM.dsCaixaMain
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object Lancamentos: TTabSheet
      Caption = 'Lan'#231'amentos'
      ImageIndex = 1
      OnShow = LancamentosShow
      object DBGrid2: TDBGrid
        Left = 16
        Top = 48
        Width = 600
        Height = 433
        DataSource = DM.dsLancaCaixa
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'id'
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'cxa_id'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'mcx_historico'
            Width = 300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'mcx_valor'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'mcx_pago'
            Visible = True
          end>
      end
      object Button2: TButton
        Left = 16
        Top = 17
        Width = 75
        Height = 25
        Caption = 'Novo'
        Enabled = False
        TabOrder = 1
        OnClick = Button2Click
      end
    end
  end
end
