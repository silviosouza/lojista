object FCaixa: TFCaixa
  Left = 0
  Top = 0
  Caption = 'Abrir Caixa'
  ClientHeight = 226
  ClientWidth = 589
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -19
  Font.Name = '@Microsoft YaHei UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnActivate = FormActivate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 25
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 589
    Height = 26
    Align = alTop
    Alignment = taCenter
    Caption = 'Abertura de Caixa'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = '@Microsoft YaHei UI'
    Font.Style = [fsBold]
    ParentFont = False
    Layout = tlCenter
    ExplicitWidth = 173
  end
  object Label2: TLabel
    Left = 173
    Top = 40
    Width = 48
    Height = 25
    Alignment = taRightJustify
    Caption = 'Data:'
  end
  object Label3: TLabel
    Left = 43
    Top = 86
    Width = 178
    Height = 25
    Alignment = taRightJustify
    Caption = 'Operador do Caixa:'
  end
  object Label4: TLabel
    Left = 35
    Top = 136
    Width = 189
    Height = 25
    Alignment = taRightJustify
    Caption = 'Fundo de Caixa (R$):'
  end
  object DateTimePicker1: TDateTimePicker
    Left = 232
    Top = 40
    Width = 145
    Height = 33
    Date = 45630.000000000000000000
    Time = 0.556438090279698400
    Enabled = False
    TabOrder = 0
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 232
    Top = 86
    Width = 345
    Height = 33
    DataField = 'ope_id'
    DataSource = DM.dsCaixa
    KeyField = 'id'
    ListField = 'username'
    ListSource = DM.dsOpe
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 232
    Top = 133
    Width = 121
    Height = 33
    Alignment = taRightJustify
    NumbersOnly = True
    TabOrder = 2
    Text = '0,00'
    TextHint = '0,00'
    OnEnter = Edit1Enter
    OnKeyPress = Edit1KeyPress
  end
  object Button1: TButton
    Left = 474
    Top = 168
    Width = 103
    Height = 45
    Caption = 'Abrir'
    Enabled = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object DBEdit1: TDBEdit
    Left = 359
    Top = 133
    Width = 121
    Height = 33
    DataField = 'vlr_fundo'
    DataSource = DM.dsCaixa
    TabOrder = 4
    Visible = False
    OnKeyPress = DBEdit1KeyPress
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 24
    Top = 16
  end
end
