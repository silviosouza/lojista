object FPrecificar: TFPrecificar
  Left = 0
  Top = 0
  ActiveControl = Edit17
  Caption = 'Precificar'
  ClientHeight = 433
  ClientWidth = 784
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Label33: TLabel
    Left = 258
    Top = 76
    Width = 15
    Height = 16
    Caption = 'R$'
  end
  object Label32: TLabel
    Left = 277
    Top = 283
    Width = 12
    Height = 16
    Caption = '%'
  end
  object Label31: TLabel
    Left = 385
    Top = 283
    Width = 15
    Height = 16
    Caption = 'R$'
  end
  object Label26: TLabel
    Left = 56
    Top = 338
    Width = 84
    Height = 16
    Caption = 'Valor de Custo'
  end
  object Label25: TLabel
    Left = 56
    Top = 368
    Width = 88
    Height = 16
    Caption = 'Valor de Venda'
  end
  object Label24: TLabel
    Left = 56
    Top = 308
    Width = 122
    Height = 16
    Caption = 'Margem de Lucro (+)'
  end
  object Label18: TLabel
    Left = 56
    Top = 96
    Width = 95
    Height = 16
    Caption = 'Valor de compra'
  end
  object Label17: TLabel
    Left = 8
    Top = 24
    Width = 44
    Height = 16
    Caption = 'Produto'
  end
  object Edit1: TEdit
    Left = 295
    Top = 335
    Width = 105
    Height = 24
    Alignment = taRightJustify
    TabOrder = 5
    Text = '0,00'
  end
  object Edit26: TEdit
    Left = 184
    Top = 305
    Width = 105
    Height = 24
    Alignment = taRightJustify
    TabOrder = 3
    Text = '0,00'
    OnExit = Edit26Exit
  end
  object Edit16: TEdit
    Left = 279
    Top = 93
    Width = 105
    Height = 24
    Alignment = taRightJustify
    TabOrder = 1
    Text = '0,00'
    Visible = False
  end
  object btntsCancel: TBitBtn
    Left = 527
    Top = 400
    Width = 75
    Height = 25
    Enabled = False
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 7
  end
  object Edit3: TEdit
    Left = 295
    Top = 305
    Width = 105
    Height = 24
    Alignment = taRightJustify
    TabOrder = 4
    Text = '0,00'
  end
  object btnSalvar: TBitBtn
    Left = 608
    Top = 400
    Width = 75
    Height = 25
    Caption = 'OK'
    Enabled = False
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
    TabOrder = 8
    OnClick = btnSalvarClick
  end
  object Edit2: TEdit
    Left = 295
    Top = 365
    Width = 105
    Height = 24
    Alignment = taRightJustify
    TabOrder = 6
    Text = '0,00'
    OnExit = Edit2Exit
  end
  object GroupBox1: TGroupBox
    Left = 3
    Top = 129
    Width = 769
    Height = 144
    Caption = 'Encargos de compra:'
    TabOrder = 2
    object Label19: TLabel
      Left = 16
      Top = 40
      Width = 94
      Height = 16
      Caption = 'Cr'#233'dito ICMS (-)'
    end
    object Label20: TLabel
      Left = 421
      Top = 40
      Width = 68
      Height = 16
      Caption = 'ICMSST (+)'
    end
    object Label21: TLabel
      Left = 16
      Top = 70
      Width = 52
      Height = 16
      Caption = 'Frete (+)'
    end
    object Label22: TLabel
      Left = 421
      Top = 70
      Width = 109
      Height = 16
      Caption = 'Custo Adicional (+)'
    end
    object Label23: TLabel
      Left = 16
      Top = 100
      Width = 37
      Height = 16
      Caption = 'IPI (+)'
    end
    object Label27: TLabel
      Left = 221
      Top = 15
      Width = 12
      Height = 16
      Caption = '%'
    end
    object Label28: TLabel
      Left = 629
      Top = 15
      Width = 12
      Height = 16
      Caption = '%'
    end
    object Label29: TLabel
      Left = 329
      Top = 15
      Width = 15
      Height = 16
      Caption = 'R$'
    end
    object Label30: TLabel
      Left = 737
      Top = 15
      Width = 15
      Height = 16
      Caption = 'R$'
    end
    object Edit17: TEdit
      Left = 128
      Top = 37
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 0
      Text = '0,00'
    end
    object Edit18: TEdit
      Left = 239
      Top = 37
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 1
      Text = '0,00'
    end
    object Edit19: TEdit
      Left = 647
      Top = 37
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 3
      Text = '0,00'
    end
    object Edit20: TEdit
      Left = 536
      Top = 37
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 2
      Text = '0,00'
    end
    object Edit21: TEdit
      Left = 128
      Top = 67
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 4
      Text = '0,00'
    end
    object Edit22: TEdit
      Left = 239
      Top = 67
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 5
      Text = '0,00'
    end
    object Edit23: TEdit
      Left = 647
      Top = 67
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 6
      Text = '0,00'
    end
    object Edit24: TEdit
      Left = 128
      Top = 97
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 7
      Text = '0,00'
    end
    object Edit25: TEdit
      Left = 239
      Top = 97
      Width = 105
      Height = 24
      Alignment = taRightJustify
      TabOrder = 8
      Text = '0,00'
    end
  end
  object DBEdit15: TDBEdit
    Left = 8
    Top = 46
    Width = 757
    Height = 24
    TabStop = False
    DataField = 'xProd'
    Enabled = False
    TabOrder = 0
  end
  object DBEdit1: TDBEdit
    Left = 168
    Top = 93
    Width = 105
    Height = 24
    TabStop = False
    DataField = 'vUnTrib'
    DataSource = DM.dsProEntrada
    Enabled = False
    TabOrder = 9
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 464
  end
end
