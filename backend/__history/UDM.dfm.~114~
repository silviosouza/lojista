object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 427
  Width = 767
  object SpigConnection: TFDConnection
    Params.Strings = (
      'Server=spig.mysql.uhserver.com'
      'User_Name=spig_root'
      'ConnectionDef=Spig')
    ResourceOptions.AssignedValues = [rvAutoReconnect]
    ResourceOptions.AutoReconnect = True
    LoginPrompt = False
    AfterConnect = SpigConnectionAfterConnect
    Left = 32
    Top = 24
  end
  object FDQryLogin: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM users WHERE username = :username'
      '')
    Left = 24
    Top = 88
    ParamData = <
      item
        Position = 1
        Name = 'username'
        DataType = ftString
        FDDataType = dtAnsiString
        ParamType = ptInput
        Value = 'adm'
      end>
  end
  object FDQryBuscaPro: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT p.*, pa.*, fab.nome as marca'
      
        ', CASE WHEN pa.per_desc > 0 THEN FORMAT(COALESCE(p.precov-(p.pre' +
        'cov*pa.per_desc/100),0), 2, '#39'de_DE'#39') ELSE FORMAT(COALESCE(p.prec' +
        'ov,0), 2, '#39'de_DE'#39') END prcMAC '
      ' FROM produtos p '
      'LEFT JOIN pro_apresentacao pa ON pa.pro_id = p.id'
      'INNER JOIN fabricantes fab ON fab.id = p.fab_id'
      ' WHERE 1 = 1 ')
    Left = 104
    Top = 88
    object FDQryBuscaProid: TFDAutoIncField
      DisplayLabel = '#'
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryBuscaProean: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'EAN'
      DisplayWidth = 10
      FieldName = 'ean'
      Origin = 'ean'
      Size = 13
    end
    object FDQryBuscaProcprod: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
    object FDQryBuscaPronome: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto/Servi'#231'o'
      DisplayWidth = 52
      FieldName = 'nome'
      Origin = 'nome'
      Size = 128
    end
    object FDQryBuscaProdescricao: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 12
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 128
    end
    object FDQryBuscaProun: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UN'
      DisplayWidth = 3
      FieldName = 'un'
      Origin = 'un'
      Size = 8
    end
    object FDQryBuscaProqtd_emb: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtd_emb'
      Origin = 'qtd_emb'
      Visible = False
      Precision = 18
      Size = 3
    end
    object FDQryBuscaProncm: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ncm'
      Origin = 'ncm'
      Visible = False
      Size = 8
    end
    object FDQryBuscaProcest: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cest'
      Origin = 'cest'
      Visible = False
      Size = 7
    end
    object FDQryBuscaProimg: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'img'
      Origin = 'img'
      Visible = False
      Size = 128
    end
    object FDQryBuscaProsit: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'sit'
      Origin = 'sit'
      Visible = False
      FixedChar = True
      Size = 1
    end
    object FDQryBuscaPromlv: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mlv'
      Origin = 'mlv'
      Visible = False
      Precision = 6
      Size = 2
    end
    object FDQryBuscaPromla: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mla'
      Origin = 'mla'
      Visible = False
      Precision = 6
      Size = 2
    end
    object FDQryBuscaProcustoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custoa'
      Origin = 'custoa'
      Visible = False
      Precision = 13
    end
    object FDQryBuscaProcustov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custov'
      Origin = 'custov'
      Visible = False
      Precision = 13
    end
    object FDQryBuscaProprecov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precov'
      Origin = 'precov'
      Visible = False
      DisplayFormat = '###,###,##0.00'
      Precision = 13
      Size = 2
    end
    object FDQryBuscaProprecoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precoa'
      Origin = 'precoa'
      Visible = False
      Precision = 13
      Size = 2
    end
    object FDQryBuscaProshowpv: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpv'
      Origin = 'showpv'
      Visible = False
    end
    object FDQryBuscaProshowpa: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpa'
      Origin = 'showpa'
      Visible = False
    end
    object FDQryBuscaProid_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_1'
      Origin = 'id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryBuscaPropro_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pro_id'
      Origin = 'pro_id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryBuscaProdescricao_1: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apresenta'#231#227'o'
      DisplayWidth = 10
      FieldName = 'descricao_1'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FDQryBuscaProper_desc: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'per_desc'
      Origin = 'per_desc'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 10
      Size = 3
    end
    object FDQryBuscaProqtd_un: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Com'
      DisplayWidth = 3
      FieldName = 'qtd_un'
      Origin = 'qtd_un'
      ProviderFlags = []
      ReadOnly = True
    end
    object FDQryBuscaProprcMAC: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayWidth = 6
      FieldName = 'prcMAC'
      Origin = 'prcMAC'
      ProviderFlags = []
      ReadOnly = True
      Size = 72
    end
    object FDQryBuscaProfab_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'fab_id'
      Origin = 'fab_id'
    end
    object FDQryBuscaPromarca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'marca'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsBuscaPro: TDataSource
    DataSet = FDQryBuscaPro
    Left = 192
    Top = 88
  end
  object qrProEntrada: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT pe.*, de.id, de.entrada_at FROM pro_entrada pe'
      'INNER JOIN doc_entrada de ON de.id = pe.idDoc'
      'WHERE pe.cprod = :cprod'
      'ORDER BY pe.cprod, de.entrada_at DESC')
    Left = 24
    Top = 152
    ParamData = <
      item
        Name = 'CPROD'
        DataType = ftString
        ParamType = ptInput
        Value = '5101'
      end>
    object qrProEntradaid: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Visible = False
    end
    object qrProEntradaidDoc: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idDoc'
      Origin = 'idDoc'
      Visible = False
    end
    object qrProEntradacProd: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 8
      FieldName = 'cProd'
      Origin = 'cProd'
      Size = 24
    end
    object qrProEntradacEAN: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 10
      FieldName = 'cEAN'
      Origin = 'cEAN'
      Size = 16
    end
    object qrProEntradaxProd: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 58
      FieldName = 'xProd'
      Origin = 'xProd'
      Size = 128
    end
    object qrProEntradancm: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ncm'
      Origin = 'ncm'
      Visible = False
      Size = 8
    end
    object qrProEntradacest: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cest'
      Origin = 'cest'
      Visible = False
      Size = 7
    end
    object qrProEntradacfop: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cfop'
      Origin = 'cfop'
      Visible = False
    end
    object qrProEntradauCom: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 5
      FieldName = 'uCom'
      Origin = 'uCom'
      Visible = False
      Size = 8
    end
    object qrProEntradauTrib: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 5
      FieldName = 'uTrib'
      Origin = 'uTrib'
      Size = 8
    end
    object qrProEntradaqCom: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 5
      FieldName = 'qCom'
      Origin = 'qCom'
      Visible = False
      Precision = 18
    end
    object qrProEntradaqTrib: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 5
      FieldName = 'qTrib'
      Origin = 'qTrib'
      Precision = 18
    end
    object qrProEntradavProd: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 7
      FieldName = 'vProd'
      Origin = 'vProd'
      Precision = 18
    end
    object qrProEntradavUnCom: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 8
      FieldName = 'vUnCom'
      Origin = 'vUnCom'
      Visible = False
      Precision = 18
    end
    object qrProEntradacEANTrib: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cEANTrib'
      Origin = 'cEANTrib'
      Visible = False
      Size = 16
    end
    object qrProEntradavUnTrib: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 8
      FieldName = 'vUnTrib'
      Origin = 'vUnTrib'
      Precision = 18
    end
    object qrProEntradaindTot: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'indTot'
      Origin = 'indTot'
      Visible = False
    end
    object qrProEntradaxPed: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 6
      FieldName = 'xPed'
      Origin = 'xPed'
      Visible = False
      Size = 16
    end
    object qrProEntradapcred_icms: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 9
      FieldName = 'pcred_icms'
      Origin = 'pcred_icms'
      Precision = 6
      Size = 2
    end
    object qrProEntradavcred_icms: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 9
      FieldName = 'vcred_icms'
      Origin = 'vcred_icms'
      Precision = 13
      Size = 2
    end
    object qrProEntradapicmsst: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 7
      FieldName = 'picmsst'
      Origin = 'picmsst'
      Precision = 6
      Size = 2
    end
    object qrProEntradavicmsst: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 6
      FieldName = 'vicmsst'
      Origin = 'vicmsst'
      Precision = 13
      Size = 2
    end
    object qrProEntradapfrete: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 7
      FieldName = 'pfrete'
      Origin = 'pfrete'
      Precision = 6
      Size = 2
    end
    object qrProEntradavfrete: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 6
      FieldName = 'vfrete'
      Origin = 'vfrete'
      Precision = 13
      Size = 2
    end
    object qrProEntradapipi: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 7
      FieldName = 'pipi'
      Origin = 'pipi'
      Precision = 6
      Size = 2
    end
    object qrProEntradavipi: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 4
      FieldName = 'vipi'
      Origin = 'vipi'
      Precision = 13
      Size = 2
    end
    object qrProEntradacusto_adic: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 8
      FieldName = 'custo_adic'
      Origin = 'custo_adic'
      Precision = 13
      Size = 2
    end
    object qrProEntradaid_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_1'
      Origin = 'id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object qrProEntradaentrada_at: TDateTimeField
      AutoGenerateValue = arDefault
      DisplayWidth = 18
      FieldName = 'entrada_at'
      Origin = 'entrada_at'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object qrProEntradabtnPreco: TStringField
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'btnPreco'
      Size = 1
      Calculated = True
    end
  end
  object FDQryCartItens: TFDQuery
    BeforeDelete = FDQryCartItensBeforeDelete
    OnCalcFields = FDQryCartItensCalcFields
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM carrinho_itens ci'
      'INNER JOIN produtos p ON p.id = ci.pro_id'
      'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id'
      'WHERE ci.cart_id = 24')
    Left = 256
    Top = 152
    object FDQryCartItenssubTotal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'subTotal'
      DisplayFormat = '#,###,##0.00'
      Calculated = True
    end
    object FDQryCartItensid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ReadOnly = True
    end
    object FDQryCartItensitem: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'item'
      Origin = 'item'
    end
    object FDQryCartItenscart_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cart_id'
      Origin = 'cart_id'
    end
    object FDQryCartItenspro_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pro_id'
      Origin = 'pro_id'
    end
    object FDQryCartItensapr_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'apr_id'
      Origin = 'apr_id'
    end
    object FDQryCartItensqtd: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtd'
      Origin = 'qtd'
      DisplayFormat = '###,##0.000'
      Precision = 18
      Size = 3
    end
    object FDQryCartItenspreco: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'preco'
      Origin = 'preco'
      DisplayFormat = '###,##0.00'
      Precision = 13
      Size = 2
    end
    object FDQryCartItensean: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ean'
      Origin = 'ean'
      ProviderFlags = []
      ReadOnly = True
      Size = 13
    end
    object FDQryCartItensnome: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 128
    end
    object FDQryCartItensun: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'un'
      Origin = 'un'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object FDQryCartItensdescricao_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao_1'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FDQryCartItenscprod: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cprod'
      Origin = 'cprod'
      ProviderFlags = []
      ReadOnly = True
      Size = 24
    end
    object FDQryCartItensprc_com_desco: TLongWordField
      AutoGenerateValue = arDefault
      FieldName = 'prc_com_desco'
      Origin = 'prc_com_desco'
    end
    object FDQryCartItensper_desco: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'per_desco'
      Origin = 'per_desco'
      Precision = 6
      Size = 2
    end
    object FDQryCartItensvlr_desco: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlr_desco'
      Origin = 'vlr_desco'
      Precision = 8
      Size = 2
    end
    object FDQryCartItensper_desc: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'per_desc'
      Origin = 'per_desc'
      ProviderFlags = []
      ReadOnly = True
      Precision = 10
      Size = 3
    end
  end
  object updProEntrada: TFDUpdateSQL
    Connection = SpigConnection
    Left = 168
    Top = 152
  end
  object dsCartItens: TDataSource
    DataSet = FDQryCartItens
    Left = 328
    Top = 152
  end
  object ImageList1: TImageList
    Left = 294
    Top = 21
    Bitmap = {
      494C010101000800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000007070700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DFDFDF000000
      0000EFEFEF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000707070000000000000000000000000000000000000000000000000000000
      0000000000008080800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C7C7C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000008F8F8F007F7F
      7F00777777000000000000000000000000000000000000000000000000003030
      3000303030000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000777777007F7F7F007F7F
      7F007777770000000000000000006F6F6F000000000000000000000000006F6F
      6F006F6F6F000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000FFFF000000000000
      FFFF000000000000FFFF000000000000FFFF000000000000FFFF000000000000
      B803000000000000BEC700000000000086F3000000000000BEDB000000000000
      84C300000000000086E7000000000000FFFF000000000000FFFF000000000000
      FFFF000000000000FFFF00000000000000000000000000000000000000000000
      000000000000}
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    Left = 152
    Top = 24
  end
  object FDQrySQL: TFDQuery
    Connection = SpigConnection
    Left = 296
    Top = 88
  end
  object FDQryConsumidor: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM pessoas '
      'WHERE nome LIKE "%" :busca "%"'
      'ORDER BY nome')
    Left = 376
    Top = 88
    ParamData = <
      item
        Name = 'BUSCA'
        DataType = ftString
        ParamType = ptInput
        Value = 'desc'
      end>
  end
  object dsPessoas: TDataSource
    DataSet = FDQryConsumidor
    Left = 448
    Top = 88
  end
  object FDQryFPagto: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM pag_forma ORDER BY nome')
    Left = 32
    Top = 208
  end
  object dsFPagto: TDataSource
    DataSet = FDQryFPagto
    Left = 96
    Top = 208
  end
  object dsProEntrada: TDataSource
    DataSet = qrProEntrada
    Left = 96
    Top = 152
  end
  object FDQryFin: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM nat_mov'
      'WHERE id = :id '
      'ORDER BY nome')
    Left = 152
    Top = 208
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsFin: TDataSource
    DataSet = FDQryFin
    Left = 192
    Top = 208
  end
  object FDQryCaixa: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = SpigConnection
    UpdateOptions.AssignedValues = [uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM caixa '
      'WHERE closedAt is null AND ope_id = :ope_id')
    Left = 240
    Top = 208
    ParamData = <
      item
        Name = 'OPE_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
    object FDQryCaixaid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryCaixaope_id: TIntegerField
      FieldName = 'ope_id'
      Origin = 'ope_id'
      Required = True
    end
    object FDQryCaixacreatedAt: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'createdAt'
      Origin = 'createdAt'
    end
    object FDQryCaixafundo_valor: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'fundo_valor'
      Origin = 'fundo_valor'
      Precision = 15
      Size = 2
    end
    object FDQryCaixaclosedAt: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'closedAt'
      Origin = 'closedAt'
    end
    object FDQryCaixahora: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'hora'
      Origin = 'hora'
    end
  end
  object FDQryOpe: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM users '
      'WHERE 1=1'
      'AND profile_id > 0 '
      'AND id = :id'
      'ORDER BY username')
    Left = 352
    Top = 208
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object dsCaixa: TDataSource
    DataSet = FDQryCaixa
    Left = 296
    Top = 208
  end
  object dsOpe: TDataSource
    DataSet = FDQryOpe
    Left = 408
    Top = 208
  end
  object qrDocEnt: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'select * from doc_entrada d'
      'inner join pessoas p on p.id = d.pes_id')
    Left = 32
    Top = 256
  end
  object dsDocEnt: TDataSource
    DataSet = qrDocEnt
    Left = 112
    Top = 256
  end
  object FDMTMovXPag: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 184
    Top = 256
    object FDMTMovXPagmov_id: TIntegerField
      FieldName = 'mov_id'
      Visible = False
    end
    object FDMTMovXPagpag_id: TIntegerField
      FieldName = 'pag_id'
      Visible = False
    end
    object FDMTMovXPagpag_descricao: TStringField
      FieldName = 'pag_descricao'
      Size = 16
    end
    object FDMTMovXPagpag_valor: TCurrencyField
      FieldName = 'pag_valor'
    end
  end
  object dsMTMovXPag: TDataSource
    DataSet = FDMTMovXPag
    Left = 264
    Top = 256
  end
  object FDQryCaixaMain: TFDQuery
    Connection = SpigConnection
    Left = 352
    Top = 256
  end
  object dsCaixaMain: TDataSource
    DataSet = FDQryCaixaMain
    Left = 440
    Top = 256
  end
  object dsLancaCaixa: TDataSource
    DataSet = FDQryLancaCaixa
    Left = 112
    Top = 304
  end
  object FDQryLancaCaixa: TFDQuery
    Connection = SpigConnection
    Left = 32
    Top = 304
  end
  object FDQryCupons: TFDQuery
    Connection = SpigConnection
    Left = 184
    Top = 304
  end
  object dsCupons: TDataSource
    DataSet = FDQryCupons
    Left = 256
    Top = 304
  end
  object FDQryCupomItens: TFDQuery
    Connection = SpigConnection
    Left = 328
    Top = 304
  end
  object dsCupomItens: TDataSource
    DataSet = FDQryCupomItens
    Left = 416
    Top = 304
  end
  object FDQryCabMov: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      
        'SELECT cm.id, cm.mov_at, nm.nome as nat_mov, u.username, p.nome ' +
        'as pessoa'
      'FROM cab_mov cm'
      'INNER JOIN nat_mov nm ON nm.id = cm.nat_mov '
      'INNER JOIN users u ON u.id = cm.user_id '
      'INNER JOIN pessoas p ON p.id = cm.pes_id '
      'WHERE cm.id = 1 ')
    Left = 32
    Top = 360
    object FDQryCabMovid: TFDAutoIncField
      DisplayWidth = 6
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryCabMovmov_at: TDateTimeField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emiss'#227'o'
      DisplayWidth = 18
      FieldName = 'mov_at'
      Origin = 'mov_at'
    end
    object FDQryCabMovnat_mov: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nat. Movimenta'#231#227'o'
      DisplayWidth = 64
      FieldName = 'nat_mov'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 64
    end
    object FDQryCabMovusername: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Operador'
      DisplayWidth = 150
      FieldName = 'username'
      Origin = 'username'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object FDQryCabMovpessoa: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pessoa'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 128
    end
    object FDQryCabMovforma_pag: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pagamento'
      DisplayWidth = 100
      FieldName = 'forma_pag'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsCabMov: TDataSource
    DataSet = FDQryCabMov
    Left = 104
    Top = 360
  end
  object FDQryProMov: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      
        'SELECT pm.id, pm.pro_id, p.ean, p.cprod, p.nome produto, f.nome ' +
        'marca, pm.pro_qtd , pm.pro_preco , '
      
        'pm.pro_vlr_desc , pm.pro_qtd * pm.pro_preco - pm.pro_vlr_desc as' +
        ' subtotal, p.un, pm.status'
      'FROM pro_mov pm '
      'INNER JOIN produtos p ON p.id = pm.pro_id '
      'INNER JOIN fabricantes f ON f.id = p.fab_id '
      'WHERE pm.mov_id = 1')
    Left = 168
    Top = 360
    object FDQryProMovean: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'EAN'
      FieldName = 'ean'
      Origin = 'ean'
      Size = 16
    end
    object FDQryProMovcprod: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
    object FDQryProMovproduto: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto'
      FieldName = 'produto'
      Origin = 'produto'
      Size = 128
    end
    object FDQryProMovmarca: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'marca'
      Origin = 'marca'
      Size = 100
    end
    object FDQryProMovpro_qtd: TBCDField
      DisplayLabel = 'Qtd'
      FieldName = 'pro_qtd'
      Origin = 'pro_qtd'
      Required = True
      Precision = 13
      Size = 3
    end
    object FDQryProMovpro_preco: TBCDField
      DisplayLabel = 'Pre'#231'o Unit.'
      FieldName = 'pro_preco'
      Origin = 'pro_preco'
      Required = True
      DisplayFormat = '#0.00'
      Precision = 13
    end
    object FDQryProMovpro_vlr_desc: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Desconto'
      FieldName = 'pro_vlr_desc'
      Origin = 'pro_vlr_desc'
      Precision = 8
      Size = 2
    end
    object FDQryProMovsubtotal: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Subtotal'
      FieldName = 'subtotal'
      Origin = 'subtotal'
      DisplayFormat = '#0.00'
      Precision = 27
      Size = 7
    end
    object FDQryProMovbotao: TStringField
      FieldKind = fkCalculated
      FieldName = 'botao'
      Size = 12
      Calculated = True
    end
    object FDQryProMovpro_id: TIntegerField
      FieldName = 'pro_id'
      Origin = 'pro_id'
      Required = True
    end
    object FDQryProMovid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryProMovun: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'un'
      Origin = 'un'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object FDQryProMovstatus: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'status'
      Origin = '`status`'
    end
  end
  object dsProMov: TDataSource
    DataSet = FDQryProMov
    Left = 232
    Top = 360
  end
  object qrPro: TFDQuery
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updPro
    SQL.Strings = (
      
        'SELECT p.id, p.ean,p.nome, p.un, p.qtd_emb, p.sit, p.createdAt, ' +
        'p.custov, p.precov, f.nome Marca,'
      
        'c.nome Categoria, p.mlv, p.cat_id, p.fab_id, p.cest, p.ncm, p.de' +
        'scricao, p.cprod'
      'FROM produtos p '
      '      LEFT JOIN fabricantes f ON f.id = p.fab_id'
      '      LEFT JOIN categorias c ON c.id = p.cat_id WHERE 1=1 '
      'AND sit = '#39'L'#39)
    Left = 568
    Top = 16
    object qrProid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrProean: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ean'
      Origin = 'ean'
      Size = 16
    end
    object qrPronome: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      Size = 128
    end
    object qrProun: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'un'
      Origin = 'un'
      Size = 8
    end
    object qrProqtd_emb: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtd_emb'
      Origin = 'qtd_emb'
      Precision = 18
      Size = 3
    end
    object qrProsit: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'sit'
      Origin = 'sit'
      FixedChar = True
      Size = 1
    end
    object qrProcreatedAt: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'createdAt'
      Origin = 'createdAt'
    end
    object qrProcustov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custov'
      Origin = 'custov'
      Precision = 13
    end
    object qrProprecov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precov'
      Origin = 'precov'
      Precision = 13
      Size = 2
    end
    object qrProMarca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'Marca'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qrProCategoria: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'Categoria'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qrPromlv: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mlv'
      Origin = 'mlv'
      Precision = 6
      Size = 2
    end
    object qrProcat_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cat_id'
      Origin = 'cat_id'
    end
    object qrProfab_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'fab_id'
      LookupDataSet = qrLstFab
      LookupKeyFields = 'id'
      LookupResultField = 'nome'
      KeyFields = 'fab_id'
      Origin = 'fab_id'
    end
    object qrProcest: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cest'
      Origin = 'cest'
      Size = 7
    end
    object qrProncm: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ncm'
      Origin = 'ncm'
      Size = 8
    end
    object qrProdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 128
    end
    object qrProcprod: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
  end
  object dsPro: TDataSource
    DataSet = qrPro
    Left = 568
    Top = 64
  end
  object qrFab: TFDQuery
    AfterPost = qrFabAfterPost
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updFab
    SQL.Strings = (
      'SELECT *'
      'FROM fabricantes'
      'ORDER BY nome')
    Left = 648
    Top = 16
  end
  object dsFab: TDataSource
    DataSet = qrFab
    Left = 648
    Top = 64
  end
  object qrCat: TFDQuery
    AfterPost = qrCatAfterPost
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updCat
    SQL.Strings = (
      'SELECT * FROM categorias'
      'ORDER BY nome')
    Left = 688
    Top = 16
  end
  object dsCat: TDataSource
    DataSet = qrCat
    Left = 688
    Top = 64
  end
  object updPro: TFDUpdateSQL
    Connection = SpigConnection
    InsertSQL.Strings = (
      'INSERT INTO produtos'
      '(ean, cprod, nome, descricao, un, qtd_emb, '
      '  ncm, cest,sit,fab_id, cat_id, createdAt)'
      'VALUES (:NEW_ean, :NEW_cprod, :NEW_nome, :NEW_descricao, '
      ':NEW_un, :NEW_qtd_emb, :NEW_ncm, :NEW_cest, :NEW_sit, '
      ':NEW_fab_id, :NEW_cat_id, CURDATE())')
    ModifySQL.Strings = (
      'UPDATE produtos'
      
        'SET ean = :NEW_ean, cprod = :NEW_cprod, nome = :NEW_nome, descri' +
        'cao = :NEW_descricao, '
      
        '  un = :NEW_un, qtd_emb = :NEW_qtd_emb, ncm = :NEW_ncm, cest = :' +
        'NEW_cest, '
      
        '  sit = :NEW_sit, mlv = :NEW_mlv, custov = :NEW_custov, precov =' +
        ' :NEW_precov,'
      
        '  fab_id = :NEW_fab_id, cat_id = :NEW_cat_id, createdAt = :NEW_c' +
        'reatedAt'
      'WHERE id = :OLD_id')
    DeleteSQL.Strings = (
      'DELETE FROM produtos'
      'WHERE id = :OLD_id')
    FetchRowSQL.Strings = (
      'SELECT id, ean, cprod, nome, descricao, un, qtd_emb, ncm, cest,'
      
        '  sit, mlv, mla, custoa, custov, precov, precoa, showpv, showpa,' +
        ' '
      '  fab_id, cat_id, createdAt'
      'FROM produtos'
      'WHERE id = :OLD_id')
    Left = 568
    Top = 112
  end
  object updFab: TFDUpdateSQL
    Connection = SpigConnection
    Left = 648
    Top = 112
  end
  object updCat: TFDUpdateSQL
    Connection = SpigConnection
    InsertSQL.Strings = (
      'INSERT INTO categorias'
      '(nome, createdAt)'
      'VALUES (:NEW_nome, curdate())')
    ModifySQL.Strings = (
      'UPDATE categorias'
      'SET nome = :NEW_nome'
      'WHERE id = :OLD_id')
    DeleteSQL.Strings = (
      'DELETE FROM categorias'
      'WHERE id = :OLD_id')
    FetchRowSQL.Strings = (
      'SELECT id, nome, createdAt'
      'FROM categorias'
      'WHERE id = :OLD_id')
    Left = 688
    Top = 112
  end
  object qrApres: TFDQuery
    Connection = SpigConnection
    UpdateObject = updApres
    SQL.Strings = (
      'SELECT * FROM pro_apresentacao WHERE pro_id = :pro_id')
    Left = 568
    Top = 176
    ParamData = <
      item
        Name = 'PRO_ID'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
  end
  object dsApres: TDataSource
    DataSet = qrApres
    Left = 568
    Top = 224
  end
  object updApres: TFDUpdateSQL
    Connection = SpigConnection
    Left = 568
    Top = 272
  end
  object qryUsers: TFDQuery
    AfterPost = qryUsersAfterPost
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updUsers
    SQL.Strings = (
      'SELECT * FROM users ORDER BY username')
    Left = 656
    Top = 176
    object qryUsersid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryUsersusername: TStringField
      DisplayWidth = 50
      FieldName = 'username'
      Origin = 'username'
      Required = True
      Size = 150
    end
    object qryUserspassword: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'password'
      Origin = '`password`'
      Visible = False
      Size = 150
    end
    object qryUsersemail: TStringField
      DisplayWidth = 50
      FieldName = 'email'
      Origin = 'email'
      Required = True
      Size = 150
    end
    object qryUsersprofile_id: TLongWordField
      FieldName = 'profile_id'
      Origin = 'profile_id'
    end
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 656
    Top = 224
  end
  object updUsers: TFDUpdateSQL
    Connection = SpigConnection
    InsertSQL.Strings = (
      'INSERT INTO users'
      '(username, `password`, email, profile_id)'
      
        'VALUES (:NEW_username, :NEW_password, :NEW_email, :NEW_profile_i' +
        'd)')
    ModifySQL.Strings = (
      'UPDATE users'
      
        'SET username = :NEW_username, `password` = :NEW_password, email ' +
        '= :NEW_email, '
      '  profile_id = :NEW_profile_id'
      'WHERE id = :OLD_id')
    DeleteSQL.Strings = (
      'DELETE FROM users'
      'WHERE id = :OLD_id')
    FetchRowSQL.Strings = (
      'SELECT id, username, `password` AS `password`, email, profile_id'
      'FROM users'
      'WHERE id = :OLD_id')
    Left = 656
    Top = 272
  end
  object qrDup: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM dup '
      'WHERE idDoc = :idDoc'
      'ORDER BY dVenc')
    Left = 616
    Top = 176
    ParamData = <
      item
        Name = 'IDDOC'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object dsDup: TDataSource
    DataSet = qrDup
    Left = 616
    Top = 224
  end
  object qrFil: TFDQuery
    Connection = SpigConnection
    UpdateObject = updFil
    SQL.Strings = (
      'SELECT *'
      'FROM filiais'
      'ORDER BY nome')
    Left = 608
    Top = 16
  end
  object dsFil: TDataSource
    DataSet = qrFil
    Left = 608
    Top = 64
  end
  object updFil: TFDUpdateSQL
    Connection = SpigConnection
    Left = 608
    Top = 112
  end
  object dsProEst: TDataSource
    DataSet = qrProEst
    Left = 520
    Top = 224
  end
  object qrProEst: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT f.nome Local, pe.pro_saldo Saldo, pe.min Min, pe.max Max'
      'FROM pro_estoque pe '
      '      LEFT JOIN filiais f ON f.id = pe.estoque_id'
      'WHERE pe.pro_id = :pro')
    Left = 520
    Top = 176
    ParamData = <
      item
        Name = 'PRO'
        DataType = ftString
        ParamType = ptInput
        Value = '98'
      end>
  end
  object qrEmp: TFDQuery
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updEmp
    SQL.Strings = (
      'SELECT * FROM empresas ORDER BY nome')
    Left = 520
    Top = 16
    object FDAutoIncField1: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qrEmpnome: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      Size = 64
    end
    object qrEmpcnpjcpf: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'cnpjcpf'
      Origin = 'cnpjcpf'
      Size = 14
    end
  end
  object dsEmp: TDataSource
    DataSet = qrEmp
    Left = 520
    Top = 64
  end
  object updEmp: TFDUpdateSQL
    Connection = SpigConnection
    InsertSQL.Strings = (
      'INSERT INTO empresas'
      '(nome, cnpjcpf)'
      'VALUES (:NEW_nome, :NEW_cnpjcpf)')
    ModifySQL.Strings = (
      'UPDATE empresas'
      'SET nome = :NEW_nome, cnpjcpf = :NEW_cnpjcpf'
      'WHERE id = :OLD_id')
    DeleteSQL.Strings = (
      'DELETE FROM empresas'
      'WHERE id = :OLD_id')
    FetchRowSQL.Strings = (
      'SELECT id, nome, cnpjcpf'
      'FROM empresas'
      'WHERE id = :OLD_id')
    Left = 520
    Top = 112
  end
  object qrLstFab: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM fabricantes ORDER BY nome')
    Left = 536
    Top = 336
  end
  object dsLstFab: TDataSource
    DataSet = qrLstFab
    Left = 592
    Top = 336
  end
  object dsLstCat: TDataSource
    DataSet = qrLstCat
    Left = 696
    Top = 336
  end
  object qrLstCat: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM categorias ORDER BY nome')
    Left = 640
    Top = 336
  end
  object qrLstRefFor: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM pro_for pf '
      'INNER JOIN pro_entrada pe ON pf.cProd = pe.cProd'
      'LEFT JOIN  doc_entrada de ON de.id = pe.idDoc'
      'LEFT JOIN pessoas pes ON pes.id = de.pes_id'
      'WHERE pf.pro_id = :pro_id'
      ' ')
    Left = 344
    Top = 368
    ParamData = <
      item
        Name = 'PRO_ID'
        DataType = ftString
        ParamType = ptInput
        Value = '163'
      end>
    object qrLstRefForcProd: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cProd'
      Origin = 'cProd'
      Size = 24
    end
    object qrLstRefFornome: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 60
      FieldName = 'nome'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 128
    end
  end
  object dsLstRefFor: TDataSource
    DataSet = qrLstRefFor
    Left = 408
    Top = 368
  end
  object qryPro: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'select p.*, f.*, pe.* from produtos p'
      'inner join fabricantes f on f.id = p.fab_id'
      'inner join pro_estoque pe on pe.pro_id = p.id')
    Left = 712
    Top = 176
    object qryProid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object qryProean: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ean'
      Origin = 'ean'
      Size = 16
    end
    object qryProcprod: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
    object qryPronome: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      Size = 128
    end
    object qryProdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 128
    end
    object qryProun: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'un'
      Origin = 'un'
      Size = 8
    end
    object qryProqtd_emb: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtd_emb'
      Origin = 'qtd_emb'
      Precision = 18
      Size = 3
    end
    object qryProncm: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ncm'
      Origin = 'ncm'
      Size = 8
    end
    object qryProcest: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cest'
      Origin = 'cest'
      Size = 7
    end
    object img: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'img'
      Origin = 'img'
      Size = 128
    end
    object qryProsit: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'sit'
      Origin = 'sit'
      FixedChar = True
      Size = 1
    end
    object qryPromlv: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mlv'
      Origin = 'mlv'
      Precision = 6
      Size = 2
    end
    object qryPromla: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mla'
      Origin = 'mla'
      Precision = 6
      Size = 2
    end
    object qryProcustoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custoa'
      Origin = 'custoa'
      Precision = 13
    end
    object qryProcustov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custov'
      Origin = 'custov'
      Precision = 13
    end
    object qryProprecov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precov'
      Origin = 'precov'
      Precision = 13
      Size = 2
    end
    object qryProprecoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precoa'
      Origin = 'precoa'
      Precision = 13
      Size = 2
    end
    object qryProshowpv: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpv'
      Origin = 'showpv'
    end
    object qryProshowpa: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpa'
      Origin = 'showpa'
    end
    object qryProfab_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'fab_id'
      Origin = 'fab_id'
    end
    object qryProcat_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cat_id'
      Origin = 'cat_id'
    end
    object qryProcreatedAt: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'createdAt'
      Origin = 'createdAt'
    end
    object qryPronome_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome_1'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object qryPropro_saldo: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'pro_saldo'
      Origin = 'pro_saldo'
      ProviderFlags = []
      ReadOnly = True
      Precision = 13
      Size = 3
    end
  end
end
