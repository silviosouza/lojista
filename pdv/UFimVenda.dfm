object FFimVenda: TFFimVenda
  Left = 0
  Top = 0
  ActiveControl = cbFormaPag
  Caption = 'Finalizar venda'
  ClientHeight = 580
  ClientWidth = 620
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 25
  object Label1: TLabel
    Left = 16
    Top = 0
    Width = 94
    Height = 25
    Caption = 'Finalidade'
  end
  object Label2: TLabel
    Left = 16
    Top = 39
    Width = 199
    Height = 25
    Caption = 'Forma de Pagamento'
  end
  object Label3: TLabel
    Left = 16
    Top = 81
    Width = 112
    Height = 25
    Caption = 'Consumidor'
  end
  object Bevel1: TBevel
    Left = 15
    Top = 117
    Width = 588
    Height = 284
  end
  object Label4: TLabel
    Left = 235
    Top = 128
    Width = 100
    Height = 25
    Alignment = taRightJustify
    Caption = 'Valor Total'
  end
  object Label5: TLabel
    Left = 234
    Top = 323
    Width = 101
    Height = 25
    Alignment = taRightJustify
    Caption = 'Valor Pago'
  end
  object Label6: TLabel
    Left = 283
    Top = 362
    Width = 52
    Height = 25
    Alignment = taRightJustify
    Caption = 'Troco'
  end
  object sbNewCustomer: TSpeedButton
    Left = 197
    Top = 78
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
    OnClick = sbNewCustomerClick
  end
  object Label7: TLabel
    Left = 225
    Top = 167
    Width = 110
    Height = 25
    Alignment = taRightJustify
    Caption = 'Desconto %'
  end
  object Label8: TLabel
    Left = 213
    Top = 206
    Width = 122
    Height = 25
    Alignment = taRightJustify
    Caption = 'Valor L'#237'quido'
  end
  object Label9: TLabel
    Left = 446
    Top = 167
    Width = 23
    Height = 25
    Alignment = taRightJustify
    Caption = 'R$'
  end
  object Label10: TLabel
    Left = 208
    Top = 245
    Width = 127
    Height = 25
    Alignment = taRightJustify
    Caption = 'Saldo a pagar'
  end
  object Label11: TLabel
    Left = 135
    Top = 284
    Width = 200
    Height = 25
    Alignment = taRightJustify
    Caption = 'Valor do recebimento'
  end
  object sbEnableDesco: TSpeedButton
    Left = 186
    Top = 164
    Width = 33
    Height = 33
    Hint = 'Novo consumidor'
    Flat = True
    Glyph.Data = {
      16020000424D160200000000000076000000280000001A0000001A0000000100
      040000000000A001000000000000000000001000000010000000000000000000
      8000008000000080800080000000800080008080000080808000C0C0C0000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      8888888888888800000088888888888888888888888888000000888888888888
      8888888888888800000088888888888888778888888888000000888888888888
      8744788888888800000088888888888884874888888888000000888888888888
      8488488888888800022088888778888884884888888888404408888874478888
      8487488888888800000088884884788884447888888888000221888847884788
      7747888888888884804C8888477744774F488888888888000000888884448444
      4F48888888888800101088888888884F4F478888888888246220888888888884
      474478888888880000008888888888884F474788888888001010888888888888
      4F4F7478888888A684228888888888884F44F747888888222226888888888888
      4F484F478888880000008888888888884F4884F488888874657F888888888888
      4F4888448888889505D18888888888884F488884888888000000888888888888
      844888888888885CE74788888888888888488888888888000000888888888888
      8888888888888800000088888888888888888888888888105100}
    ParentShowHint = False
    ShowHint = True
    OnClick = sbEnableDescoClick
  end
  object Label12: TLabel
    Left = 185
    Top = 401
    Width = 149
    Height = 25
    Alignment = taRightJustify
    Caption = 'Taxa de entrega'
    Visible = False
  end
  object sbEntrega: TSpeedButton
    Left = 146
    Top = 393
    Width = 33
    Height = 33
    Hint = 'Entrega'
    Flat = True
    Glyph.Data = {
      7E000000424D7E000000000000003E0000002800000014000000100000000100
      010000000000400000000000000000000000020000000000000000000000FFFF
      FF00E0FE0000C4FC400080006000800000009E0200008C100000C0991000E199
      3000001830003F3870003F3870003330700033307000333FF000003FF000003F
      F000}
    ParentShowHint = False
    ShowHint = True
    Visible = False
    OnClick = sbEntregaClick
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 236
    Top = 0
    Width = 365
    Height = 33
    DataField = 'finalidade'
    DataSource = DM.dsCart
    Enabled = False
    KeyField = 'id'
    ListField = 'nome'
    ListFieldIndex = 1
    ListSource = DM.dsFin
    TabOrder = 3
  end
  object DBLookupComboBox3: TDBLookupComboBox
    Left = 236
    Top = 78
    Width = 365
    Height = 33
    DataField = 'pes_id'
    DataSource = DM.dsCart
    Enabled = False
    KeyField = 'id'
    ListField = 'nome'
    ListSource = DM.dsPessoas
    TabOrder = 4
  end
  object EdValTotal: TEdit
    Left = 475
    Top = 125
    Width = 121
    Height = 33
    TabStop = False
    Alignment = taRightJustify
    Font.Charset = ANSI_CHARSET
    Font.Color = clPurple
    Font.Height = -19
    Font.Name = '@Microsoft YaHei UI'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 5
    Text = '0,00'
  end
  object EdValPago: TEdit
    Left = 475
    Top = 320
    Width = 121
    Height = 33
    TabStop = False
    Alignment = taRightJustify
    ReadOnly = True
    TabOrder = 13
    Text = '0,00'
  end
  object EdValTroco: TEdit
    Left = 475
    Top = 359
    Width = 121
    Height = 33
    TabStop = False
    Alignment = taRightJustify
    ReadOnly = True
    TabOrder = 14
    Text = '0,00'
  end
  object EdDesco: TEdit
    Left = 343
    Top = 164
    Width = 96
    Height = 33
    Alignment = taRightJustify
    Enabled = False
    TabOrder = 6
    Text = '0,00'
    OnExit = EdDescoExit
    OnKeyPress = EdDescoKeyPress
  end
  object EdValLiq: TEdit
    Left = 475
    Top = 203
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
    TabOrder = 8
    Text = '0,00'
  end
  object EdValDesco: TEdit
    Left = 475
    Top = 164
    Width = 121
    Height = 33
    Alignment = taRightJustify
    Enabled = False
    TabOrder = 7
    Text = '0,00'
    OnExit = EdValDescoExit
    OnKeyPress = EdValDescoKeyPress
  end
  object EdSaldoPagar: TEdit
    Left = 475
    Top = 242
    Width = 121
    Height = 33
    TabStop = False
    Alignment = taRightJustify
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -19
    Font.Name = '@Microsoft YaHei UI'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 10
    Text = '0,00'
  end
  object DBGrid1: TDBGrid
    Left = 12
    Top = 407
    Width = 589
    Height = 118
    TabStop = False
    DataSource = DM.dsMTMovXPag
    ReadOnly = True
    TabOrder = 15
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -19
    TitleFont.Name = '@Microsoft YaHei UI'
    TitleFont.Style = []
  end
  object EdValRec: TEdit
    Left = 475
    Top = 281
    Width = 121
    Height = 33
    Alignment = taRightJustify
    Font.Charset = ANSI_CHARSET
    Font.Color = clTeal
    Font.Height = -19
    Font.Name = '@Microsoft YaHei UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 11
    Text = '0,00'
    OnExit = EdValRecExit
    OnKeyDown = EdValRecKeyDown
    OnKeyPress = EdValRecKeyPress
  end
  object btnPrint: TButton
    Left = 23
    Top = 531
    Width = 126
    Height = 33
    Caption = 'Imprimir'
    Enabled = False
    TabOrder = 16
    OnClick = btnPrintClick
  end
  object cbFormaPag: TComboBox
    Left = 236
    Top = 39
    Width = 368
    Height = 33
    CharCase = ecUpperCase
    TabOrder = 1
    OnExit = cbFormaPagExit
    OnSelect = cbFormaPagSelect
  end
  object BitBtn1: TBitBtn
    Left = 472
    Top = 531
    Width = 129
    Height = 36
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
    TabOrder = 12
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 334
    Top = 531
    Width = 129
    Height = 36
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 17
    OnClick = BitBtn2Click
  end
  object EdValEntrega: TEdit
    Left = 474
    Top = 398
    Width = 121
    Height = 33
    Alignment = taRightJustify
    Enabled = False
    TabOrder = 9
    Text = '0,00'
    Visible = False
    OnExit = EdValEntregaExit
    OnKeyPress = EdValEntregaKeyPress
  end
  object cbFin: TComboBox
    Left = 236
    Top = 0
    Width = 365
    Height = 33
    TabOrder = 0
  end
  object cbPes: TComboBox
    Left = 236
    Top = 78
    Width = 365
    Height = 33
    TabOrder = 2
    OnExit = cbPesExit
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 136
    Top = 65528
  end
end
