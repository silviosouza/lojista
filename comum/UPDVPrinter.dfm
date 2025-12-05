object FPDVPrinter: TFPDVPrinter
  Left = 0
  Top = 0
  ActiveControl = Edit1
  Caption = 'Configura'#231#245'es'
  ClientHeight = 126
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel
    Left = 16
    Top = 32
    Width = 115
    Height = 16
    Caption = 'Impressora do PDV:'
  end
  object Edit1: TEdit
    Left = 133
    Top = 29
    Width = 236
    Height = 24
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 294
    Top = 72
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
    OnClick = BitBtn1Click
  end
end
