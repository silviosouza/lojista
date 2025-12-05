object FNewCustomer: TFNewCustomer
  Left = 0
  Top = 0
  ActiveControl = leCpf
  Caption = 'Novo consumidor'
  ClientHeight = 427
  ClientWidth = 607
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = '@Microsoft YaHei UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 20
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 607
    Height = 21
    Align = alTop
    Alignment = taCenter
    Caption = 'Novo consumidor'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = '@Microsoft YaHei UI'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 136
  end
  object leCpf: TLabeledEdit
    Left = 40
    Top = 56
    Width = 113
    Height = 28
    EditLabel.Width = 27
    EditLabel.Height = 20
    EditLabel.Caption = 'CPF'
    MaxLength = 14
    NumbersOnly = True
    TabOrder = 0
    OnExit = leCpfExit
  end
  object leNome: TLabeledEdit
    Left = 40
    Top = 112
    Width = 377
    Height = 28
    EditLabel.Width = 122
    EditLabel.Height = 20
    EditLabel.Caption = 'Nome Completo'
    TabOrder = 1
  end
  object leAlias: TLabeledEdit
    Left = 431
    Top = 112
    Width = 161
    Height = 28
    EditLabel.Width = 58
    EditLabel.Height = 20
    EditLabel.Caption = 'Apelido'
    TabOrder = 2
  end
  object leCel: TLabeledEdit
    Left = 40
    Top = 168
    Width = 113
    Height = 28
    EditLabel.Width = 50
    EditLabel.Height = 20
    EditLabel.Caption = 'Celular'
    TabOrder = 3
  end
  object leCep: TLabeledEdit
    Left = 40
    Top = 224
    Width = 81
    Height = 28
    EditLabel.Width = 27
    EditLabel.Height = 20
    EditLabel.Caption = 'CEP'
    TabOrder = 5
  end
  object leLogra: TLabeledEdit
    Left = 127
    Top = 224
    Width = 465
    Height = 28
    EditLabel.Width = 87
    EditLabel.Height = 20
    EditLabel.Caption = 'Logradouro'
    TabOrder = 6
  end
  object leNum: TLabeledEdit
    Left = 40
    Top = 280
    Width = 81
    Height = 28
    EditLabel.Width = 60
    EditLabel.Height = 20
    EditLabel.Caption = 'N'#250'mero'
    TabOrder = 7
  end
  object leCompl: TLabeledEdit
    Left = 127
    Top = 280
    Width = 465
    Height = 28
    EditLabel.Width = 105
    EditLabel.Height = 20
    EditLabel.Caption = 'Complemento'
    TabOrder = 8
  end
  object leMail: TLabeledEdit
    Left = 168
    Top = 168
    Width = 424
    Height = 28
    EditLabel.Width = 45
    EditLabel.Height = 20
    EditLabel.Caption = 'E-Mail'
    TabOrder = 4
  end
  object bSave: TButton
    Left = 512
    Top = 384
    Width = 80
    Height = 33
    Caption = 'Salvar'
    TabOrder = 11
    OnClick = bSaveClick
  end
  object leBai: TLabeledEdit
    Left = 40
    Top = 336
    Width = 242
    Height = 28
    EditLabel.Width = 43
    EditLabel.Height = 20
    EditLabel.Caption = 'Bairro'
    TabOrder = 9
  end
  object leMun: TLabeledEdit
    Left = 288
    Top = 336
    Width = 304
    Height = 28
    EditLabel.Width = 73
    EditLabel.Height = 20
    EditLabel.Caption = 'Munic'#237'pio'
    TabOrder = 10
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 384
    Top = 24
  end
end
