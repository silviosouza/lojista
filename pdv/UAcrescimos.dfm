object FAcrescimos: TFAcrescimos
  Left = 0
  Top = 0
  Caption = 'Acr'#233'scimos'
  ClientHeight = 162
  ClientWidth = 293
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 64
    Top = 32
    Width = 152
    Height = 19
    Alignment = taCenter
    AutoSize = False
    Caption = 'Acr'#233'scimo'
    Color = clPurple
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI Light'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label3: TLabel
    Left = 64
    Top = 49
    Width = 73
    Height = 19
    Alignment = taRightJustify
    AutoSize = False
    Caption = '%'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI Light'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 143
    Top = 49
    Width = 74
    Height = 19
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'R$'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI Light'
    Font.Style = []
    ParentFont = False
  end
  object lblTitulo: TLabel
    Left = 0
    Top = 0
    Width = 293
    Height = 19
    Align = alTop
    Alignment = taCenter
    Caption = 'Acr'#233'scimos no item.'
    Color = clHighlight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    ExplicitWidth = 163
  end
  object EdPerAcres: TEdit
    Left = 64
    Top = 74
    Width = 73
    Height = 27
    Alignment = taRightJustify
    AutoSize = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI Light'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Text = '0,00'
    OnExit = EdPerAcresExit
    OnKeyPress = EdPerAcresKeyPress
  end
  object EdVlrAcres: TEdit
    Left = 143
    Top = 74
    Width = 73
    Height = 27
    Alignment = taRightJustify
    AutoSize = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI Light'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = '0,00'
    OnExit = EdVlrAcresExit
    OnKeyPress = EdVlrAcresKeyPress
  end
  object Button1: TButton
    Left = 104
    Top = 120
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 2
    OnClick = Button1Click
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
  end
end
