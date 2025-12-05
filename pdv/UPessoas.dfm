object FPessoas: TFPessoas
  Left = 0
  Top = 0
  Caption = 'Consumidor'
  ClientHeight = 299
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object EdPesq: TLabeledEdit
    Left = 16
    Top = 32
    Width = 361
    Height = 21
    EditLabel.Width = 87
    EditLabel.Height = 13
    EditLabel.Caption = 'Busca Consumidor'
    TabOrder = 0
  end
  object Button1: TButton
    Left = 383
    Top = 30
    Width = 75
    Height = 25
    Caption = 'Buscar'
    Default = True
    TabOrder = 1
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 61
    Width = 611
    Height = 230
    DataSource = DM.dsPessoas
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
end
