object FFinalizar: TFFinalizar
  Left = 0
  Top = 0
  ActiveControl = cbFin
  Caption = 'Finalizar venda'
  ClientHeight = 510
  ClientWidth = 1222
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = '@Microsoft YaHei UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 25
  object btnPrint: TButton
    Left = 8
    Top = 460
    Width = 126
    Height = 33
    Caption = 'Imprimir'
    TabOrder = 1
    OnClick = btnPrintClick
  end
  object BitBtn1: TBitBtn
    Left = 632
    Top = 459
    Width = 129
    Height = 36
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
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 497
    Top = 460
    Width = 129
    Height = 36
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 2
    OnClick = BitBtn2Click
  end
  object Panel1: TPanel
    Tag = 1
    Left = 0
    Top = 41
    Width = 1222
    Height = 42
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 94
      Height = 25
      Caption = 'Finalidade'
    end
    object Label3: TLabel
      Left = 322
      Top = 6
      Width = 112
      Height = 25
      Caption = 'Consumidor'
      Visible = False
    end
    object sbNewCustomer: TSpeedButton
      Left = 440
      Top = 3
      Width = 33
      Height = 33
      Hint = 'Novo consumidor'
      Flat = True
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C0C0CF2F2F2FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFF1F1F10D0D0DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF404040B0B0B0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFADADAD4242
        42FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB2B2B2282828EFEFEFFFFFFFFF
        FFFFFFFFFFFFFFFFEFEFEF272727B3B3B3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF797979282828B0B0B0F2F2F2F2F2F2AFAFAF2727277B7B7BFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB2B2B24040400B
        0B0B0B0B0B414141B3B3B3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFF9F9F97878781A1A1A1B1B1B797979F9F9F9FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7878784A4A4AE3
        E3E3E2E2E2494949797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF1A1A1AE3E3E3FFFFFFFFFFFFE2E2E21B1B1BFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1A1A1AE3E3E3FF
        FFFFFFFFFFE2E2E21A1A1AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF7777774B4B4BE4E4E4E3E3E34A4A4A787878FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F9F976767619
        19191A1A1A777777F9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = sbNewCustomerClick
    end
    object cbFin: TComboBox
      Left = 116
      Top = 3
      Width = 197
      Height = 33
      CharCase = ecUpperCase
      TabOrder = 0
      OnEnter = cbFinEnter
      OnKeyPress = cbFinKeyPress
      OnSelect = cbFinSelect
    end
    object cbPes: TComboBox
      Left = 471
      Top = 3
      Width = 269
      Height = 33
      CharCase = ecUpperCase
      TabOrder = 1
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 83
    Width = 761
    Height = 371
    Align = alCustom
    TabOrder = 4
    object Label4: TLabel
      Left = 513
      Top = 47
      Width = 100
      Height = 25
      Alignment = taRightJustify
      Caption = 'Valor Total'
    end
    object Label5: TLabel
      Left = 512
      Top = 165
      Width = 101
      Height = 25
      Alignment = taRightJustify
      Caption = 'Valor Pago'
    end
    object Label6: TLabel
      Left = 561
      Top = 204
      Width = 52
      Height = 25
      Alignment = taRightJustify
      Caption = 'Troco'
    end
    object Label11: TLabel
      Left = 479
      Top = 122
      Width = 134
      Height = 25
      Alignment = taRightJustify
      Caption = 'Valor recebido'
    end
    object Label8: TLabel
      Left = 489
      Top = 83
      Width = 124
      Height = 25
      Alignment = taRightJustify
      Caption = 'Valor a pagar'
    end
    object Label2: TLabel
      Left = 1
      Top = 1
      Width = 759
      Height = 38
      Align = alTop
      Alignment = taCenter
      Caption = 'Forma de pagamento'
      Color = clCream
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -29
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      ExplicitWidth = 300
    end
    object Label13: TLabel
      Left = 1
      Top = 332
      Width = 759
      Height = 38
      Align = alBottom
      Alignment = taCenter
      Caption = 'Consumidor'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -29
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Visible = False
      ExplicitWidth = 169
    end
    object Label10: TLabel
      Left = 322
      Top = 280
      Width = 209
      Height = 41
      Alignment = taRightJustify
      Caption = 'Saldo a pagar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentFont = False
    end
    object EdValLiq: TEdit
      Left = 619
      Top = 44
      Width = 121
      Height = 33
      TabStop = False
      Alignment = taRightJustify
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = '0,00'
    end
    object EdValPago: TEdit
      Left = 619
      Top = 162
      Width = 121
      Height = 33
      TabStop = False
      Alignment = taRightJustify
      ReadOnly = True
      TabOrder = 3
      Text = '0,00'
    end
    object EdValTroco: TEdit
      Left = 619
      Top = 201
      Width = 121
      Height = 33
      TabStop = False
      Alignment = taRightJustify
      ReadOnly = True
      TabOrder = 4
      Text = '0,00'
    end
    object DBGrid1: TDBGrid
      Left = 11
      Top = 47
      Width = 462
      Height = 229
      DataSource = DM.dsMTMovXPag
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = '@Microsoft YaHei UI'
      TitleFont.Style = []
      OnEnter = DBGrid1Enter
      OnExit = DBGrid1Exit
    end
    object EdValRec: TEdit
      Left = 619
      Top = 122
      Width = 121
      Height = 33
      Alignment = taRightJustify
      Font.Charset = ANSI_CHARSET
      Font.Color = clTeal
      Font.Height = -19
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = '0,00'
      OnExit = EdValRecExit
      OnKeyDown = EdValRecKeyDown
      OnKeyPress = EdValRecKeyPress
    end
    object EdValPagar: TEdit
      Left = 619
      Top = 83
      Width = 121
      Height = 33
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -19
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = '0,00'
      OnKeyDown = EdValPagarKeyDown
      OnKeyPress = EdValPagarKeyPress
    end
    object EdSaldoPagar: TEdit
      Left = 537
      Top = 276
      Width = 203
      Height = 50
      TabStop = False
      Alignment = taRightJustify
      Color = clRed
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -32
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      Text = '0,00'
      OnChange = EdSaldoPagarChange
    end
  end
  object Panel3: TPanel
    Left = 767
    Top = 83
    Width = 455
    Height = 427
    Align = alRight
    Caption = 'Panel3'
    TabOrder = 5
    object Memo1: TMemo
      Left = 1
      Top = 1
      Width = 453
      Height = 425
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 0
    Width = 1222
    Height = 41
    Align = alTop
    TabOrder = 6
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 136
  end
end
