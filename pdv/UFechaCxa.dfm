object FFechaCxa: TFFechaCxa
  Left = 0
  Top = 0
  Caption = 'Fechamento de Caixa'
  ClientHeight = 518
  ClientWidth = 932
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  Visible = True
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel
    Left = 208
    Top = 423
    Width = 35
    Height = 16
    Caption = 'Totais'
  end
  object lblTotal: TLabel
    Left = 282
    Top = 423
    Width = 25
    Height = 16
    Alignment = taRightJustify
    Caption = '0,00'
  end
  object lblTotApurado: TLabel
    Left = 378
    Top = 423
    Width = 25
    Height = 16
    Alignment = taRightJustify
    Caption = '0,00'
  end
  object lblDif: TLabel
    Left = 592
    Top = 423
    Width = 25
    Height = 16
    Alignment = taRightJustify
    Caption = '0,00'
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 8
    Width = 625
    Height = 129
    DataSource = DM.dsCaixa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        Title.Alignment = taCenter
        Title.Caption = '#'
        Width = 31
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'createdAt'
        Title.Caption = 'Dt abertura'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'createdHr'
        Title.Caption = 'Hr abertura'
        Width = 106
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'vlr_fundo'
        Title.Alignment = taRightJustify
        Title.Caption = 'Fundo (R$)'
        Width = 104
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ope_id'
        Title.Alignment = taCenter
        Title.Caption = 'Oper. C'#243'd.'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'username'
        Title.Caption = 'Operador'
        Width = 158
        Visible = True
      end>
  end
  object DBGrid2: TDBGrid
    Left = 8
    Top = 184
    Width = 617
    Height = 233
    DataSource = dsMtCaixa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnKeyDown = DBGrid2KeyDown
  end
  object btnApurar: TBitBtn
    Left = 528
    Top = 143
    Width = 105
    Height = 35
    Caption = 'Apurar'
    Enabled = False
    TabOrder = 2
    OnClick = btnApurarClick
  end
  object btnFechar: TBitBtn
    Left = 528
    Top = 445
    Width = 105
    Height = 36
    Enabled = False
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 3
    OnClick = btnFecharClick
  end
  object btnClose: TBitBtn
    Left = 816
    Top = 463
    Width = 108
    Height = 34
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 4
  end
  object Memo1: TMemo
    Left = 639
    Top = 8
    Width = 286
    Height = 409
    TabOrder = 5
  end
  object btnPrint: TBitBtn
    Left = 816
    Top = 423
    Width = 108
    Height = 34
    Caption = 'Imprimir'
    Glyph.Data = {
      16020000424D160200000000000076000000280000001A0000001A0000000100
      040000000000A001000000000000000000001000000000000000000000000000
      BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
      7777777777777700000077777777777777777777777777000000777888888888
      8877777777777700000077000000000008888888777777000000707777777777
      000000088777770000007088888888888088777088777700000070FFFFFFFFFF
      88088778088777000000080878877887F88000008088770000000F7087887788
      7F8087780808870000000F7700000000000077788007770000000F7777777777
      7777FF788807770000000F7777777777770007788880770000000F7777777777
      7777FF788880770000000F777777777777AA27788880770000000FFFFFFFFFFF
      FFFFFFF88880770000007077777777777777777F888077000000770870000080
      80000077F880770000007770800FF80F008F00077F807700000077770808FF08
      00FF077777807700000077777000FF8008FF8000000077000000777777708F80
      0FFFF0777777770000007777777707FFFFFFF707777777000000777777770000
      0000000777777700000077777777777777777777777777000000777777777777
      7777777777777700000077777777777777777777777777000000}
    TabOrder = 6
    OnClick = btnPrintClick
  end
  object mtCaixa: TFDMemTable
    AfterOpen = mtCaixaAfterOpen
    BeforePost = mtCaixaBeforePost
    AfterPost = mtCaixaAfterPost
    OnCalcFields = mtCaixaCalcFields
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 736
    Top = 240
    object mtCaixaid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtCaixadescricao: TStringField
      DisplayWidth = 34
      FieldName = 'descricao'
      Size = 64
    end
    object mtCaixavalor: TCurrencyField
      FieldName = 'valor'
      DisplayFormat = '#0.00'
      currency = False
    end
    object mtCaixavlr_apurado: TCurrencyField
      FieldName = 'vlr_apurado'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#,###,##0.00'
      currency = False
    end
  end
  object dsMtCaixa: TDataSource
    DataSet = mtCaixa
    OnUpdateData = dsMtCaixaUpdateData
    Left = 736
    Top = 296
  end
  object RDprint1: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = False
    OpcoesPreview.MostrarSETUP = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'RDPrint Preview'
    OpcoesPreview.PreviewZoom = 100
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Invisivel
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    OpcoesPreview.ExtraBtnStatus = Invisivel
    OpcoesPreview.ExtraBtnWidth = 80
    OpcoesPreview.ExtraBtnCaption = 'Extra Btn'
    OpcoesPreview.PreviewMode = vPrinter
    Margens.Left = 5
    Margens.Right = 5
    Margens.Top = 5
    Margens.Bottom = 5
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'DELTRESS SISTEMAS S/S LTDA'
    RegistroUsuario.SerieProduto = 'DEMONSTRA'#199#195'O'
    RegistroUsuario.AutorizacaoKey = '*** SEM REGISTRO ***'
    About = 'RDprint 8.2 - TRIAL'
    Acentuacao = Transliterate
    CaptionSetup = 'RDprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Bobina
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-350=EPSON'
      'LX-810=EPSON'
      'FX-890=EPSON'
      'DFX-9000=EPSON'
      'FX-1170=EPSON'
      'FX-2170=EPSON'
      'FX-2190=EPSON'
      'LQ-590=EPSON'
      'LQ-1170=EPSON'
      'LQ-2090=EPSON'
      'LQ-2170=EPSON'
      'EPSON=GRAFICO'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DR700=DARUMA'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 80
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S10cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    Left = 712
    Top = 432
  end
end
