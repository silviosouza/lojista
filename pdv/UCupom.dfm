object FCupom: TFCupom
  Left = 0
  Top = 0
  Caption = 'FCupom'
  ClientHeight = 749
  ClientWidth = 1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  PixelsPerInch = 96
  TextHeight = 13
  object RLReport1: TRLReport
    Left = 0
    Top = 0
    Width = 197
    Height = 794
    Margins.LeftMargin = 3.500000000000000000
    Margins.TopMargin = 0.000000000000000000
    Margins.RightMargin = 1.000000000000000000
    Margins.BottomMargin = 0.000000000000000000
    DataSource = DM.dsCartItens
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tw Cen MT Condensed'
    Font.Style = []
    PageSetup.PaperSize = fpCustom
    PageSetup.PaperWidth = 52.000000000000000000
    PageSetup.PaperHeight = 210.000000000000000000
    PreviewOptions.ShowModal = True
    PrintDialog = False
    PrintEmpty = False
    UnlimitedHeight = True
    object RLBand1: TRLBand
      Left = 13
      Top = 44
      Width = 180
      Height = 22
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object RLLabel2: TRLLabel
        Left = 1
        Top = 0
        Width = 34
        Height = 13
        Caption = 'PRODUTO'
      end
      object RLLabel3: TRLLabel
        Left = 50
        Top = 8
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'UN'
      end
      object RLLabel4: TRLLabel
        Left = 80
        Top = 8
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'V. UNIT.'
      end
      object RLLabel5: TRLLabel
        Left = 140
        Top = 8
        Width = 37
        Height = 13
        Caption = 'SUBTOTAL'
      end
      object RLLabel9: TRLLabel
        Left = 22
        Top = 8
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = 'QTD'
      end
      object RLLabel17: TRLLabel
        Left = 112
        Top = 8
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'DESC.'
      end
    end
    object RLBand3: TRLBand
      Left = 13
      Top = 0
      Width = 180
      Height = 44
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 0
        Top = 13
        Width = 180
        Height = 14
        Align = faTop
        Alignment = taCenter
        Caption = 'MAC Ferragens & Acess'#243'rios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel11: TRLLabel
        Left = 0
        Top = 0
        Width = 180
        Height = 13
        Align = faTop
        Alignment = taCenter
        Caption = 'CNPJ: 99.999.999/9999-99'
        Visible = False
      end
      object RLLabel27: TRLLabel
        Left = 0
        Top = 27
        Width = 180
        Height = 13
        Align = faClientTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Documento sem valor fiscal'
      end
    end
    object RLBand4: TRLBand
      Left = 13
      Top = 66
      Width = 180
      Height = 24
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLDBText1: TRLDBText
        Left = 1
        Top = 0
        Width = 20
        Height = 13
        DataField = 'nome'
        DataSource = DM.dsCartItens
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 25
        Top = 11
        Width = 13
        Height = 13
        Alignment = taRightJustify
        DataField = 'qtd'
        DataSource = DM.dsCartItens
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 80
        Top = 11
        Width = 20
        Height = 13
        Alignment = taRightJustify
        DataField = 'preco'
        DataSource = DM.dsCartItens
        Text = ''
      end
      object RLDBText4: TRLDBText
        Left = 140
        Top = 11
        Width = 30
        Height = 13
        Alignment = taRightJustify
        DataField = 'subTotal'
        DataSource = DM.dsCartItens
        Text = ''
      end
      object RLLabel8: TRLLabel
        Left = 70
        Top = 11
        Width = 6
        Height = 13
        Caption = 'x'
      end
      object RLDBText5: TRLDBText
        Left = 52
        Top = 11
        Width = 10
        Height = 13
        Alignment = taRightJustify
        DataField = 'un'
        DataSource = DM.dsCartItens
        Text = ''
      end
      object RLDBText6: TRLDBText
        Left = 99
        Top = 11
        Width = 35
        Height = 13
        Alignment = taRightJustify
        DataField = 'vlr_desco'
        DataSource = DM.dsCartItens
        Text = ''
      end
    end
    object RLBand5: TRLBand
      Left = 13
      Top = 235
      Width = 180
      Height = 78
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object ACBrBarCode1: TACBrBarCode
        Left = 34
        Top = 20
        Width = 136
        Height = 37
        Modul = 1
        Ratio = 2.250000000000000000
        Typ = bcCodeEAN13
        ShowText = bcoCode
        ShowTextFont.Charset = DEFAULT_CHARSET
        ShowTextFont.Color = clWindowText
        ShowTextFont.Height = -11
        ShowTextFont.Name = 'Tahoma'
        ShowTextFont.Style = []
        ShowTextPosition = stpBottomCenter
      end
      object RLLabel10: TRLLabel
        Left = 76
        Top = 1
        Width = 30
        Height = 13
        Caption = 'Emiss'#227'o:'
      end
      object RLLabel6: TRLLabel
        Left = 1
        Top = 1
        Width = 40
        Height = 13
        Caption = 'Or'#231'amento:'
      end
      object RLLabel7: TRLLabel
        Left = 43
        Top = 1
        Width = 32
        Height = 13
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 150
        Top = 1
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Info = itHour
        Text = ''
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 120
        Top = 1
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Text = ''
        Transparent = False
      end
    end
    object RLBand2: TRLBand
      Left = 13
      Top = 90
      Width = 180
      Height = 145
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      Borders.FixedTop = True
      object RLLabel12: TRLLabel
        Left = 1
        Top = 10
        Width = 58
        Height = 13
        Caption = 'VALOR BRUTO R$'
      end
      object RLLabel13: TRLLabel
        Left = 1
        Top = 19
        Width = 48
        Height = 13
        Caption = 'DESCONTO R$'
      end
      object RLLabel14: TRLLabel
        Left = 1
        Top = 28
        Width = 66
        Height = 13
        Caption = 'VALOR L'#205'QUIDO R$'
      end
      object RLLabel15: TRLLabel
        Left = 1
        Top = 48
        Width = 55
        Height = 15
        Caption = 'VALOR PAGO R$'
      end
      object RLLabel16: TRLLabel
        Left = 1
        Top = 57
        Width = 34
        Height = 13
        Caption = 'TROCO R$'
      end
      object RLLbltotBru: TRLLabel
        Left = 120
        Top = 10
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'VALOR BRUTO:'
      end
      object RLLblValDesco: TRLLabel
        Left = 120
        Top = 19
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'DESCONTO:'
      end
      object RLLbltotLiq: TRLLabel
        Left = 120
        Top = 28
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'VALOR L'#205'QUIDO:'
      end
      object RLLblValPago: TRLLabel
        Left = 120
        Top = 48
        Width = 50
        Height = 15
        Alignment = taRightJustify
        Caption = 'VALOR PAGO:'
      end
      object RLLblTroco: TRLLabel
        Left = 120
        Top = 57
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'TROCO:'
      end
      object RLLabel24: TRLLabel
        Left = 1
        Top = 1
        Width = 77
        Height = 13
        Caption = 'QTD. TOTAL DE ITENS:'
      end
      object RLLblTotItens: TRLLabel
        Left = 120
        Top = 1
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'VALOR BRUTO:'
      end
      object RLLabel25: TRLLabel
        Left = 0
        Top = 66
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
      end
      object RLLabel26: TRLLabel
        Left = 0
        Top = 74
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 'FORMA DE PAGAMENTO'
      end
      object RLLblFormaPag1: TRLLabel
        Left = 0
        Top = 82
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLblFormaPag2: TRLLabel
        Left = 0
        Top = 90
        Width = 114
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object RLLabel29: TRLLabel
        Left = -3
        Top = 120
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 'CONSUMIDOR'
      end
      object RLLblConsumidor: TRLLabel
        Left = -3
        Top = 128
        Width = 170
        Height = 11
        Alignment = taCenter
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLblFormaPag3: TRLLabel
        Left = 0
        Top = 98
        Width = 114
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object RLLabel18: TRLLabel
        Left = 0
        Top = 109
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = []
        ParentFont = False
      end
      object RLLblFormaPag1Val: TRLLabel
        Left = 120
        Top = 85
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = '0,00'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLblFormaPag2Val: TRLLabel
        Left = 120
        Top = 93
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = '0,00'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object RLLblFormaPag3Val: TRLLabel
        Left = 120
        Top = 101
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = '0,00'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object RLLabel69: TRLLabel
        Left = 1
        Top = 38
        Width = 41
        Height = 13
        Caption = 'ACRESCIMO'
      end
      object RLLabel70: TRLLabel
        Left = 154
        Top = 38
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = '0,00'
      end
    end
  end
  object RLReport2: TRLReport
    Left = 321
    Top = 1
    Width = 197
    Height = 907
    Margins.LeftMargin = 2.000000000000000000
    Margins.TopMargin = 0.000000000000000000
    Margins.RightMargin = 1.000000000000000000
    Margins.BottomMargin = 0.000000000000000000
    DataSource = FTrocaDevolCupom.dsItens
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tw Cen MT Condensed'
    Font.Style = []
    PageSetup.PaperSize = fpCustom
    PageSetup.PaperWidth = 52.000000000000000000
    PageSetup.PaperHeight = 240.000000000000000000
    object RLBand6: TRLBand
      Left = 8
      Top = 64
      Width = 185
      Height = 22
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object RLLabel19: TRLLabel
        Left = 1
        Top = 0
        Width = 34
        Height = 13
        Caption = 'PRODUTO'
      end
      object RLLabel20: TRLLabel
        Left = 50
        Top = 8
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'UN'
      end
      object RLLabel21: TRLLabel
        Left = 80
        Top = 8
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'V. UNIT.'
      end
      object RLLabel22: TRLLabel
        Left = 135
        Top = 8
        Width = 37
        Height = 13
        Caption = 'SUBTOTAL'
      end
      object RLLabel23: TRLLabel
        Left = 22
        Top = 8
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = 'QTD'
      end
      object RLLabel28: TRLLabel
        Left = 112
        Top = 8
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'DESC.'
      end
    end
    object RLBand7: TRLBand
      Left = 8
      Top = 0
      Width = 185
      Height = 64
      BandType = btHeader
      object RLLabel30: TRLLabel
        Left = 0
        Top = 0
        Width = 185
        Height = 14
        Align = faTop
        Alignment = taCenter
        Caption = 'MAC Ferragens & Acess'#243'rios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel31: TRLLabel
        Left = 0
        Top = 14
        Width = 185
        Height = 13
        Align = faTop
        Alignment = taCenter
        Caption = 'CNPJ: 99.999.999/9999-99'
        Visible = False
      end
      object RLLabel32: TRLLabel
        Left = 0
        Top = 41
        Width = 185
        Height = 13
        Align = faClientTop
        Alignment = taCenter
        Caption = 'Documento sem valor fiscal'
      end
      object RLLabel60: TRLLabel
        Left = 0
        Top = 27
        Width = 185
        Height = 14
        Align = faTop
        Alignment = taCenter
        Caption = 'Troca/Devolu'#231#227'o'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel68: TRLLabel
        AlignWithMargins = True
        Left = 0
        Top = 51
        Width = 185
        Height = 13
        Align = faClientBottom
        Alignment = taCenter
        Caption = 'Documento sem valor fiscal'
      end
    end
    object RLBand8: TRLBand
      Left = 8
      Top = 86
      Width = 185
      Height = 24
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLDBText7: TRLDBText
        Left = 1
        Top = 0
        Width = 20
        Height = 13
        DataField = 'nome'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText8: TRLDBText
        Left = 24
        Top = 11
        Width = 14
        Height = 13
        Alignment = taRightJustify
        DataField = 'pro_qtd'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText10: TRLDBText
        Left = 140
        Top = 11
        Width = 30
        Height = 13
        Alignment = taRightJustify
        DataField = 'subTotal'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLLabel33: TRLLabel
        Left = 70
        Top = 11
        Width = 6
        Height = 13
        Caption = 'x'
      end
      object RLDBText11: TRLDBText
        Left = 52
        Top = 11
        Width = 10
        Height = 13
        Alignment = taRightJustify
        DataField = 'un'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText12: TRLDBText
        Left = 99
        Top = 11
        Width = 35
        Height = 13
        Alignment = taRightJustify
        DataField = 'vlr_desco'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText9: TRLDBText
        Left = 89
        Top = 11
        Width = 20
        Height = 13
        Alignment = taRightJustify
        DataField = 'preco'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
    end
    object RLBand9: TRLBand
      Left = 8
      Top = 250
      Width = 185
      Height = 41
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = True
      Borders.Style = bsHorizontal
      Borders.FixedBottom = True
      object RLLabel34: TRLLabel
        Left = 15
        Top = 1
        Width = 30
        Height = 13
        Align = faCenterTop
        Caption = 'Emiss'#227'o:'
      end
      object RLSystemInfo3: TRLSystemInfo
        Left = 142
        Top = 1
        Width = 22
        Height = 13
        Align = faCenterTop
        Alignment = taRightJustify
        Info = itHour
        Text = ''
      end
      object RLSystemInfo4: TRLSystemInfo
        Left = 80
        Top = 1
        Width = 22
        Height = 13
        Align = faCenterTop
        Alignment = taRightJustify
        Text = ''
        Transparent = False
      end
    end
    object RLBand10: TRLBand
      Left = 8
      Top = 110
      Width = 185
      Height = 140
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      Borders.FixedTop = True
      object RLLabel37: TRLLabel
        Left = 0
        Top = 11
        Width = 58
        Height = 13
        Caption = 'VALOR BRUTO R$'
      end
      object RLLabel42: TRLLabel
        Left = 154
        Top = 10
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = '0,00'
      end
      object RLLabel47: TRLLabel
        Left = 0
        Top = 1
        Width = 122
        Height = 13
        Align = faLeftTop
        Caption = 'QTD. TOTAL DE ITENS DEVOLVIDOS:'
      end
      object RLLabel48: TRLLabel
        Left = 154
        Top = 1
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = '0,00'
      end
      object RLLabel50: TRLLabel
        Left = 0
        Top = 20
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 'REEMBOLSO'
      end
      object RLLabel51: TRLLabel
        Left = 0
        Top = 30
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel55: TRLLabel
        Left = 0
        Top = 35
        Width = 170
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '------'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel57: TRLLabel
        Left = 120
        Top = 29
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = '0,00'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLRichText1: TRLRichText
        Left = 0
        Top = 47
        Width = 170
        Height = 65
        Alignment = taCenter
        Behavior = [beSiteExpander]
        Lines.Strings = (
          
            'Recebemos de MAC Ferragens & Acess'#243'rios a import'#226'ncia de 12,55 r' +
            'eferente '#224' devolu'#231#227'o da(s) mercadoria(s) relacionada(s) acima.')
      end
      object RLLabel38: TRLLabel
        Left = 0
        Top = 112
        Width = 170
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel39: TRLLabel
        Left = 0
        Top = 125
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object RLReport3: TRLReport
    Left = 587
    Top = 1
    Width = 189
    Height = 794
    Margins.LeftMargin = 4.000000000000000000
    Margins.TopMargin = 0.000000000000000000
    Margins.RightMargin = 1.000000000000000000
    Margins.BottomMargin = 0.000000000000000000
    DataSource = FTrocaDevolCupom.dsItens
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tw Cen MT Condensed'
    Font.Style = []
    PageSetup.PaperSize = fpCustom
    PageSetup.PaperWidth = 50.000000000000000000
    PageSetup.PaperHeight = 210.000000000000000000
    object RLBand11: TRLBand
      Left = 15
      Top = 54
      Width = 170
      Height = 22
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = True
      object RLLabel35: TRLLabel
        Left = 1
        Top = 0
        Width = 34
        Height = 13
        Caption = 'PRODUTO'
      end
      object RLLabel36: TRLLabel
        Left = 50
        Top = 8
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'UN'
      end
      object RLLabel40: TRLLabel
        Left = 80
        Top = 8
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'V. UNIT.'
      end
      object RLLabel41: TRLLabel
        Left = 133
        Top = 8
        Width = 37
        Height = 13
        Align = faRightBottom
        Caption = 'SUBTOTAL'
      end
      object RLLabel43: TRLLabel
        Left = 22
        Top = 8
        Width = 16
        Height = 13
        Alignment = taRightJustify
        Caption = 'QTD'
      end
      object RLLabel44: TRLLabel
        Left = 112
        Top = 8
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'DESC.'
      end
    end
    object RLBand12: TRLBand
      Left = 15
      Top = 0
      Width = 170
      Height = 54
      BandType = btHeader
      object RLLabel45: TRLLabel
        Left = 0
        Top = 0
        Width = 170
        Height = 14
        Align = faTop
        Alignment = taCenter
        Caption = 'MAC Ferragens & Acess'#243'rios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel46: TRLLabel
        Left = 0
        Top = 14
        Width = 170
        Height = 13
        Align = faTop
        Alignment = taCenter
        Caption = 'CNPJ: 99.999.999/9999-99'
        Visible = False
      end
      object RLLabel49: TRLLabel
        Left = 0
        Top = 27
        Width = 170
        Height = 13
        Align = faClientTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Documento sem valor fiscal'
      end
      object RLLabel52: TRLLabel
        Left = 0
        Top = 40
        Width = 170
        Height = 14
        Align = faBottom
        Alignment = taCenter
        Caption = 'Troca/Devolu'#231#227'o'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
    end
    object RLBand13: TRLBand
      Left = 15
      Top = 76
      Width = 170
      Height = 24
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = False
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLDBText13: TRLDBText
        Left = 1
        Top = 0
        Width = 20
        Height = 13
        DataField = 'nome'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText14: TRLDBText
        Left = 24
        Top = 11
        Width = 14
        Height = 13
        Alignment = taRightJustify
        DataField = 'pro_qtd'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText15: TRLDBText
        Left = 89
        Top = 11
        Width = 20
        Height = 13
        Alignment = taRightJustify
        DataField = 'preco'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText16: TRLDBText
        Left = 140
        Top = 11
        Width = 30
        Height = 13
        Align = faRightBottom
        Alignment = taRightJustify
        DataField = 'subTotal'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLLabel53: TRLLabel
        Left = 70
        Top = 11
        Width = 6
        Height = 13
        Caption = 'x'
      end
      object RLDBText17: TRLDBText
        Left = 52
        Top = 11
        Width = 10
        Height = 13
        Alignment = taRightJustify
        DataField = 'un'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
      object RLDBText18: TRLDBText
        Left = 99
        Top = 11
        Width = 35
        Height = 13
        Alignment = taRightJustify
        DataField = 'vlr_desco'
        DataSource = FTrocaDevolCupom.dsItens
        Text = ''
      end
    end
    object RLBand14: TRLBand
      Left = 15
      Top = 231
      Width = 170
      Height = 21
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLLabel54: TRLLabel
        Left = 13
        Top = 1
        Width = 30
        Height = 13
        Align = faCenterTop
        Caption = 'Emiss'#227'o:'
      end
      object RLSystemInfo5: TRLSystemInfo
        Left = 130
        Top = 1
        Width = 22
        Height = 13
        Align = faCenterTop
        Alignment = taRightJustify
        Info = itHour
        Text = ''
      end
      object RLSystemInfo6: TRLSystemInfo
        Left = 73
        Top = 1
        Width = 22
        Height = 13
        Align = faCenterTop
        Alignment = taRightJustify
        Text = ''
        Transparent = False
      end
    end
    object RLBand15: TRLBand
      Left = 15
      Top = 100
      Width = 170
      Height = 131
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      Borders.FixedTop = True
      object RLLabel56: TRLLabel
        Left = 0
        Top = 10
        Width = 58
        Height = 13
        Caption = 'VALOR BRUTO R$'
      end
      object RLLabel58: TRLLabel
        Left = 120
        Top = 9
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'VALOR BRUTO:'
      end
      object RLLabel59: TRLLabel
        Left = 0
        Top = 1
        Width = 77
        Height = 13
        Align = faLeftTop
        Caption = 'QTD. TOTAL DE ITENS:'
      end
      object RLLabel61: TRLLabel
        Left = 120
        Top = 1
        Width = 50
        Height = 13
        Align = faRightTop
        Alignment = taRightJustify
        Caption = 'VALOR BRUTO:'
      end
      object RLLabel62: TRLLabel
        Left = 0
        Top = 20
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 'REEMBOLSO'
      end
      object RLLabel63: TRLLabel
        Left = 0
        Top = 28
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel64: TRLLabel
        Left = 0
        Top = 35
        Width = 170
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '------'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel65: TRLLabel
        Left = 119
        Top = 28
        Width = 50
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = '0,00'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel66: TRLLabel
        Left = 0
        Top = 109
        Width = 170
        Height = 13
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel67: TRLLabel
        Left = 0
        Top = 119
        Width = 170
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLRichText2: TRLRichText
        Left = 0
        Top = 44
        Width = 170
        Height = 65
        Alignment = taCenter
        Behavior = [beSiteExpander]
        Lines.Strings = (
          
            'Recebemos de MAC Ferragens & Acess'#243'rios a import'#226'ncia de 12,55 r' +
            'eferente '#224' devolu'#231#227'o da(s) mercadoria(s) relacionada(s) acima.')
      end
    end
  end
end
