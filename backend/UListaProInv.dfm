object FListaProInv: TFListaProInv
  Left = 0
  Top = 0
  Caption = 'Lista Produtos Invent'#225'rio'
  ClientHeight = 378
  ClientWidth = 776
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object RLReport1: TRLReport
    AlignWithMargins = True
    Left = 0
    Top = 80
    Width = 794
    Height = 1123
    AllowedBands = [btHeader, btTitle, btColumnHeader, btDetail, btFooter]
    DataSource = DM.dsPro
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 58
      Width = 718
      Height = 26
      BandType = btTitle
      object RLLabel1: TRLLabel
        Left = 327
        Top = 5
        Width = 64
        Height = 16
        Align = faCenter
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 20
      BandType = btHeader
      object RLSystemInfo1: TRLSystemInfo
        Left = 679
        Top = 0
        Width = 39
        Height = 20
        Align = faRight
        Alignment = taRightJustify
        Info = itHour
        Text = ''
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 640
        Top = 0
        Width = 39
        Height = 20
        Align = faRight
        Text = ''
      end
    end
    object RLBand3: TRLBand
      Left = 38
      Top = 107
      Width = 718
      Height = 21
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = True
      Borders.FixedBottom = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      object RLLabel2: TRLLabel
        Left = 0
        Top = 0
        Width = 49
        Height = 20
        Align = faLeft
        Caption = 'C'#243'digo'
      end
      object RLLabel3: TRLLabel
        Left = 50
        Top = 0
        Width = 139
        Height = 16
        Caption = 'Descri'#231#227'o do produto'
      end
      object RLLabel4: TRLLabel
        Left = 448
        Top = 0
        Width = 43
        Height = 16
        Caption = 'Marca'
      end
      object RLLabel5: TRLLabel
        Left = 591
        Top = 0
        Width = 41
        Height = 16
        Caption = 'Saldo'
      end
      object RLLabel6: TRLLabel
        Left = 652
        Top = 0
        Width = 66
        Height = 20
        Align = faRight
        Alignment = taRightJustify
        Caption = 'Conferido'
      end
    end
    object RLBand4: TRLBand
      Left = 38
      Top = 128
      Width = 718
      Height = 22
      object RLDBText1: TRLDBText
        Left = 0
        Top = 0
        Width = 14
        Height = 22
        Align = faLeft
        DataField = 'id'
        DataSource = DM.dsPro
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 50
        Top = 2
        Width = 36
        Height = 16
        DataField = 'nome'
        DataSource = DM.dsPro
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 448
        Top = 2
        Width = 50
        Height = 16
        DataField = 'nome_1'
        DataSource = DM.dsPro
        Text = ''
      end
      object RLDBText4: TRLDBText
        Left = 572
        Top = 2
        Width = 60
        Height = 16
        Alignment = taRightJustify
        DataField = 'pro_saldo'
        DataSource = DM.dsPro
        Text = ''
      end
      object RLDraw1: TRLDraw
        Left = 648
        Top = 2
        Width = 70
        Height = 20
      end
    end
    object RLBand5: TRLBand
      Left = 38
      Top = 84
      Width = 718
      Height = 23
      BandType = btTitle
      object RLLabel7: TRLLabel
        Left = 176
        Top = 3
        Width = 366
        Height = 16
        Align = faCenter
        Alignment = taCenter
        Caption = 'LISTA DE PRODUTOS PARA CONFER'#202'NCIA DO ESTOQUE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object RLBand6: TRLBand
      Left = 38
      Top = 150
      Width = 718
      Height = 16
      BandType = btFooter
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLSystemInfo3: TRLSystemInfo
        Left = 262
        Top = 0
        Width = 87
        Height = 16
        Alignment = taRightJustify
        Info = itPageNumber
        Text = ''
      end
      object RLLabel8: TRLLabel
        Left = 355
        Top = 0
        Width = 8
        Height = 16
        Align = faCenter
        Caption = '/'
      end
      object RLSystemInfo4: TRLSystemInfo
        Left = 369
        Top = 0
        Width = 112
        Height = 16
        Info = itLastPageNumber
        Text = ''
      end
    end
  end
  object ComboBox1: TComboBox
    Left = 8
    Top = 8
    Width = 369
    Height = 22
    Style = csOwnerDrawFixed
    TabOrder = 1
    OnDrawItem = ComboBox1DrawItem
    OnSelect = ComboBox1Select
  end
end
