object FDlgDigitaInventario: TFDlgDigitaInventario
  Left = 0
  Top = 0
  ActiveControl = Edit1
  Caption = 'Invent'#225'rio '
  ClientHeight = 299
  ClientWidth = 858
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -21
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 25
  object Label1: TLabel
    Left = 40
    Top = 50
    Width = 192
    Height = 25
    Caption = 'C'#243'digo (ID ou EAN):'
  end
  object Label2: TLabel
    Left = 40
    Top = 94
    Width = 80
    Height = 25
    Caption = 'Produto:'
  end
  object Label3: TLabel
    Left = 40
    Top = 143
    Width = 115
    Height = 25
    Caption = 'Quantidade:'
  end
  object Edit1: TEdit
    Left = 240
    Top = 47
    Width = 233
    Height = 33
    TabOrder = 0
  end
  object Edit2: TEdit
    Left = 240
    Top = 86
    Width = 601
    Height = 33
    TabStop = False
    ReadOnly = True
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 328
    Top = 200
    Width = 121
    Height = 41
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 3
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 455
    Top = 200
    Width = 121
    Height = 41
    Caption = 'OK'
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    ModalResult = 1
    NumGlyphs = 2
    TabOrder = 4
    OnClick = BitBtn2Click
  end
  object Edit3: TEdit
    Left = 240
    Top = 140
    Width = 121
    Height = 33
    TabOrder = 2
    OnKeyPress = Edit3KeyPress
  end
  object FDQuery1: TFDQuery
    Connection = DM.SpigConnection
    Left = 528
    Top = 40
  end
end
