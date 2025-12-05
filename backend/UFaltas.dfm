object FFaltas: TFFaltas
  Left = 0
  Top = 0
  Caption = 'Faltas'
  ClientHeight = 201
  ClientWidth = 391
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 391
    Height = 19
    Align = alTop
    Alignment = taCenter
    Caption = 'Lista de Faltas'
    Color = clGradientInactiveCaption
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Roboto'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = False
    ExplicitWidth = 106
  end
  object GroupBox1: TGroupBox
    Left = 32
    Top = 27
    Width = 329
    Height = 105
    Caption = 'Per'#237'odo desejado'
    TabOrder = 0
    object Label2: TLabel
      Left = 24
      Top = 32
      Width = 35
      Height = 16
      Caption = 'In'#237'cio:'
    end
    object Label3: TLabel
      Left = 24
      Top = 62
      Width = 32
      Height = 16
      Caption = 'Final:'
    end
    object DateTimePicker1: TDateTimePicker
      Left = 104
      Top = 25
      Width = 186
      Height = 24
      Date = 45832.000000000000000000
      Time = 0.674750636571843600
      TabOrder = 0
    end
    object DateTimePicker2: TDateTimePicker
      Left = 104
      Top = 55
      Width = 186
      Height = 24
      Date = 45832.000000000000000000
      Time = 0.674750636571843600
      TabOrder = 1
    end
  end
  object BitBtn1: TBitBtn
    Left = 205
    Top = 147
    Width = 75
    Height = 25
    Caption = 'Fechar'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 286
    Top = 147
    Width = 75
    Height = 25
    Caption = 'Gerar'
    TabOrder = 2
    OnClick = BitBtn2Click
  end
  object RLReport1: TRLReport
    Left = 391
    Top = 25
    Width = 794
    Height = 1123
    DataSource = DataSource1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Title = 'Lista de Faltas'
    object RLBand1: TRLBand
      Left = 38
      Top = 54
      Width = 718
      Height = 50
      BandType = btTitle
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object RLLabel2: TRLLabel
        Left = 0
        Top = 0
        Width = 718
        Height = 36
        Align = faTop
        Alignment = taCenter
        Caption = 'Lista de Faltas'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -32
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel10: TRLLabel
        Left = 0
        Top = 33
        Width = 125
        Height = 16
        Align = faLeftBottom
        Caption = 'Per'#237'odo selecionado:'
      end
      object RLLabel11: TRLLabel
        Left = 131
        Top = 33
        Width = 68
        Height = 16
        Caption = '99/99/9999'
      end
      object RLLabel12: TRLLabel
        Left = 198
        Top = 33
        Width = 16
        Height = 16
        Caption = ' - '
      end
      object RLLabel13: TRLLabel
        Left = 213
        Top = 33
        Width = 68
        Height = 16
        Caption = '99/99/9999'
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 16
      AutoSize = True
      BandType = btHeader
      Transparent = False
      object RLSystemInfo1: TRLSystemInfo
        Left = 678
        Top = 0
        Width = 40
        Height = 16
        Align = faRight
        Text = ''
        Transparent = False
      end
      object RLLabel1: TRLLabel
        Left = 0
        Top = 0
        Width = 64
        Height = 16
        Align = faLeft
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object RLBand3: TRLBand
      Left = 38
      Top = 104
      Width = 718
      Height = 18
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object RLLabel3: TRLLabel
        Left = 0
        Top = 0
        Width = 28
        Height = 16
        Align = faLeftTop
        Alignment = taCenter
        AutoSize = False
        Caption = '#'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel4: TRLLabel
        Left = 28
        Top = 0
        Width = 238
        Height = 16
        Align = faLeftTop
        AutoSize = False
        Caption = 'Produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel5: TRLLabel
        Left = 266
        Top = 0
        Width = 104
        Height = 16
        Align = faLeftTop
        AutoSize = False
        Caption = 'Apresenta'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel6: TRLLabel
        Left = 370
        Top = 0
        Width = 112
        Height = 16
        Align = faLeftTop
        AutoSize = False
        Caption = 'Marca'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel7: TRLLabel
        Left = 482
        Top = 0
        Width = 104
        Height = 16
        Align = faLeftTop
        AutoSize = False
        Caption = 'EAN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel8: TRLLabel
        Left = 675
        Top = 0
        Width = 43
        Height = 16
        Align = faRightTop
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Quant.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel9: TRLLabel
        Left = 586
        Top = 0
        Width = 70
        Height = 15
        Align = faLeftTop
        Caption = 'Ref. Fornec.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object RLBand4: TRLBand
      Left = 38
      Top = 122
      Width = 718
      Height = 16
      object RLDBText1: TRLDBText
        Left = 0
        Top = 0
        Width = 28
        Height = 16
        Align = faLeftTop
        Alignment = taRightJustify
        AutoSize = False
        DataField = 'id'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 28
        Top = 0
        Width = 237
        Height = 16
        Align = faLeftTop
        AutoSize = False
        DataField = 'nome'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 265
        Top = 0
        Width = 104
        Height = 16
        Align = faLeftTop
        AutoSize = False
        DataField = 'descricao'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText4: TRLDBText
        Left = 369
        Top = 0
        Width = 112
        Height = 16
        Align = faLeftTop
        AutoSize = False
        DataField = 'nome_1'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText5: TRLDBText
        Left = 481
        Top = 0
        Width = 104
        Height = 16
        Align = faLeftTop
        AutoSize = False
        DataField = 'ean'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText6: TRLDBText
        Left = 696
        Top = 0
        Width = 22
        Height = 16
        Align = faRightTop
        Alignment = taRightJustify
        AutoSize = False
        DataField = 'qtd'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
      object RLDBText7: TRLDBText
        Left = 585
        Top = 0
        Width = 104
        Height = 16
        Align = faLeftTop
        AutoSize = False
        DataField = 'cprod'
        DataSource = DataSource1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
      end
    end
    object RLBand5: TRLBand
      Left = 38
      Top = 138
      Width = 718
      Height = 16
      BandType = btFooter
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      object RLSystemInfo2: TRLSystemInfo
        Left = 0
        Top = -2
        Width = 110
        Height = 18
        Align = faLeftBottom
        Alignment = taCenter
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = True
        Borders.DrawRight = False
        Borders.DrawBottom = False
        Info = itRecNo
        Layout = tlCenter
        Text = 'Registros: '
      end
      object RLSystemInfo3: TRLSystemInfo
        Left = 640
        Top = 1
        Width = 40
        Height = 15
        Align = faRight
        Alignment = taRightJustify
        AutoSize = False
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = False
        Borders.DrawRight = False
        Borders.DrawBottom = False
        Info = itPageNumber
        Layout = tlCenter
        Text = 'P'#225'g.: '
      end
      object RLSystemInfo4: TRLSystemInfo
        Left = 680
        Top = 1
        Width = 38
        Height = 15
        Align = faRight
        Alignment = taRightJustify
        AutoSize = False
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = False
        Borders.DrawRight = False
        Borders.DrawBottom = False
        Info = itLastPageNumber
        Layout = tlCenter
        Text = '/'
      end
    end
  end
  object qrFaltas: TFDQuery
    Connection = DM.SpigConnection
    SQL.Strings = (
      
        'SELECT p.id, p.nome, pa.descricao, f.nome, p.ean, p.cprod, pf.cr' +
        'eatedAt, pf.pro_qtd qtd'
      'FROM pro_faltas pf '
      'INNER JOIN produtos p ON p.id = pf.pro_id'
      'INNER JOIN fabricantes f ON f.id = p.fab_id '
      'LEFT JOIN pro_apresentacao pa ON pa.pro_id = p.id'
      'WHERE month(pf.createdAt) = 6'
      '')
    Left = 48
    Top = 131
  end
  object DataSource1: TDataSource
    DataSet = qrFaltas
    Left = 96
    Top = 131
  end
end
