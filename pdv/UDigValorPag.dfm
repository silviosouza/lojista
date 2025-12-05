object FDigValorPag: TFDigValorPag
  Left = 0
  Top = 0
  ActiveControl = ListBox1
  Caption = 'Obter valor'
  ClientHeight = 411
  ClientWidth = 765
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -32
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Visible = True
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 39
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 765
    Height = 39
    Align = alTop
    Alignment = taCenter
    Caption = 'Forma de pagamento'
    Color = clSkyBlue
    ParentColor = False
    ExplicitWidth = 305
  end
  object ListBox1: TListBox
    Left = 8
    Top = 39
    Width = 268
    Height = 305
    ExtendedSelect = False
    ItemHeight = 39
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 288
    Top = 39
    Width = 477
    Height = 305
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    TabStop = True
    object Label2: TLabel
      Left = 34
      Top = 83
      Width = 203
      Height = 39
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Saldo a pagar'
    end
    object Label3: TLabel
      Left = -6
      Top = 136
      Width = 203
      Height = 39
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valor pago'
    end
    object Label4: TLabel
      Left = 48
      Top = 189
      Width = 203
      Height = 39
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Troco'
      Enabled = False
    end
    object Label5: TLabel
      Left = 0
      Top = 0
      Width = 477
      Height = 39
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Label5'
      Color = clOlive
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -32
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Visible = False
      ExplicitLeft = 34
      ExplicitTop = 16
      ExplicitWidth = 415
    end
    object Edit1: TEdit
      Left = 257
      Top = 80
      Width = 196
      Height = 47
      Alignment = taRightJustify
      TabOrder = 0
      Text = '0,00'
      OnExit = Edit1Exit
      OnKeyPress = Edit1KeyPress
    end
    object Edit2: TEdit
      Left = 257
      Top = 133
      Width = 196
      Height = 47
      Alignment = taRightJustify
      TabOrder = 1
      Text = '0,00'
      OnExit = Edit2Exit
      OnKeyPress = Edit2KeyPress
    end
    object Edit3: TEdit
      Left = 257
      Top = 186
      Width = 196
      Height = 47
      Alignment = taRightJustify
      Enabled = False
      ReadOnly = True
      TabOrder = 2
      Text = '0,00'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 344
    Width = 765
    Height = 67
    Align = alBottom
    Caption = 'Panel2'
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 298
      Top = 1
      Width = 155
      Height = 65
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
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 64
    Top = 264
  end
end
