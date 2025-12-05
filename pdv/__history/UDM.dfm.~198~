object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 556
  Width = 782
  object SpigConnection: TFDConnection
    Params.Strings = (
      'User_Name=spig_root'
      'Server=spig.mysql.uhserver.com'
      'ConnectionDef=Spig')
    ResourceOptions.AssignedValues = [rvPersistent, rvAutoReconnect]
    ResourceOptions.Persistent = True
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
  object FDQryCart: TFDQuery
    Connection = SpigConnection
    UpdateObject = FDUpdCart
    SQL.Strings = (
      'SELECT * FROM carrinho')
    Left = 24
    Top = 152
  end
  object FDQryCartItens: TFDQuery
    BeforeDelete = FDQryCartItensBeforeDelete
    AfterDelete = FDQryCartItensAfterDelete
    OnCalcFields = FDQryCartItensCalcFields
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM carrinho_itens ci'
      'INNER JOIN produtos p ON p.id = ci.pro_id'
      'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id'
      'WHERE ci.cart_id = 60')
    Left = 192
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
      DisplayFormat = '###,##0.00'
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
    object FDQryCartItensprc_com_desco: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'prc_com_desco'
      Origin = 'prc_com_desco'
    end
    object FDQryCartItensqtd_un: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtd_un'
      Origin = 'qtd_un'
      ProviderFlags = []
      ReadOnly = True
    end
    object FDQryCartItensacrescimo: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'acrescimo'
      Origin = 'acrescimo'
      DisplayFormat = '###,##0.00'
      Precision = 6
      Size = 2
    end
  end
  object FDUpdCart: TFDUpdateSQL
    Connection = SpigConnection
    Left = 120
    Top = 152
  end
  object dsCartItens: TDataSource
    DataSet = FDQryCartItens
    Left = 264
    Top = 152
  end
  object ImageList1: TImageList
    Left = 254
    Top = 5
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
    Left = 360
    Top = 152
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
    Left = 440
    Top = 152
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
  object dsCart: TDataSource
    DataSet = FDQryCart
    Left = 72
    Top = 152
  end
  object FDQryFin: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM nat_mov'
      'ORDER BY nome')
    Left = 152
    Top = 208
  end
  object dsFin: TDataSource
    DataSet = FDQryFin
    Left = 192
    Top = 208
  end
  object FDQryCaixa: TFDQuery
    BeforePost = FDQryCaixaBeforePost
    FieldOptions.UpdatePersistent = True
    Connection = SpigConnection
    UpdateOptions.AssignedValues = [uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT cxa.id, cxa.createdAt, cxa.createdHr, cxa.vlr_fundo, '
      '    cxa.ope_id, usr.username '
      '    FROM caixa cxa INNER JOIN users usr ON usr.id = cxa.ope_id '
      '    WHERE closedAt is null  AND ope_id = :ope_id'
      'ORDER BY createdAt DESC')
    Left = 240
    Top = 208
    ParamData = <
      item
        Name = 'OPE_ID'
        DataType = ftString
        ParamType = ptInput
        Value = '2'
      end>
    object FDQryCaixaid: TFDAutoIncField
      Alignment = taCenter
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryCaixaope_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ope_id'
      Origin = 'ope_id'
    end
    object FDQryCaixacreatedAt: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'createdAt'
      Origin = 'createdAt'
    end
    object FDQryCaixacreatedHr: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'createdHr'
      Origin = 'createdHr'
    end
    object FDQryCaixavlr_fundo: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlr_fundo'
      Origin = 'vlr_fundo'
      currency = True
      Precision = 13
      Size = 2
    end
    object FDQryCaixausername: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'username'
      Origin = 'username'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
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
        Value = 2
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
  object qryPagMovCxa: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM pag_mov_cxa pmc'
      'INNER JOIN pag_forma pf ON pf.id = pmc.pag_id '
      'WHERE pmc.mov_id = :mov_id')
    Left = 32
    Top = 256
    ParamData = <
      item
        Name = 'MOV_ID'
        DataType = ftString
        ParamType = ptInput
        Value = '92'
      end>
  end
  object dsPagMovCxa: TDataSource
    DataSet = qryPagMovCxa
    Left = 112
    Top = 256
  end
  object FDMTMovXPag: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode, evAutoFetchAll]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable, uvAutoCommitUpdates]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockWait = True
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 184
    Top = 256
    object FDMTMovXPagmov_id: TIntegerField
      FieldName = 'mov_id'
      Visible = False
    end
    object FDMTMovXPagpag_id: TIntegerField
      DisplayWidth = 4
      FieldName = 'pag_id'
      ReadOnly = True
    end
    object FDMTMovXPagpag_descricao: TStringField
      FieldName = 'pag_descricao'
      Size = 16
    end
    object FDMTMovXPagpag_valor: TCurrencyField
      FieldName = 'pag_valor'
    end
    object FDMTMovXPagtroco: TCurrencyField
      FieldName = 'troco'
    end
    object FDMTMovXPagcred: TStringField
      FieldName = 'cred'
      Size = 1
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
    CachedUpdates = True
    Connection = SpigConnection
    UpdateObject = updLancaCaixa
    SQL.Strings = (
      'select * from cxa_mov')
    Left = 32
    Top = 304
  end
  object FDQryCupons: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM carrinho WHERE 1=1 ')
    Left = 272
    Top = 304
  end
  object dsCupons: TDataSource
    DataSet = FDQryCupons
    Left = 344
    Top = 304
  end
  object FDQryCupomItens: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM carrinho_itens ci '
      '            INNER JOIN produtos p ON p.id = ci.pro_id '
      
        '            LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id W' +
        'HERE 1=1 '
      '            ORDER BY ci.item')
    Left = 416
    Top = 304
    object FDQryCupomItensid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItensitem: TIntegerField
      AutoGenerateValue = arDefault
      DisplayWidth = 3
      FieldName = 'item'
      Origin = 'item'
    end
    object FDQryCupomItensean: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 13
      FieldName = 'ean'
      Origin = 'ean'
      ProviderFlags = []
      ReadOnly = True
      Size = 16
    end
    object FDQryCupomItensnome: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto'
      DisplayWidth = 48
      FieldName = 'nome'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 128
    end
    object FDQryCupomItenscart_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cart_id'
      Origin = 'cart_id'
      Visible = False
    end
    object FDQryCupomItenspro_id: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod'
      DisplayWidth = 5
      FieldName = 'pro_id'
      Origin = 'pro_id'
    end
    object FDQryCupomItensapr_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'apr_id'
      Origin = 'apr_id'
      Visible = False
    end
    object FDQryCupomItensqtd: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 7
      FieldName = 'qtd'
      Origin = 'qtd'
      Precision = 18
      Size = 3
    end
    object FDQryCupomItenspreco: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 9
      FieldName = 'preco'
      Origin = 'preco'
      Precision = 13
      Size = 2
    end
    object FDQryCupomItensper_desco: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = '%(-)'
      DisplayWidth = 3
      FieldName = 'per_desco'
      Origin = 'per_desco'
      Precision = 6
      Size = 2
    end
    object FDQryCupomItensvlr_desco: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'R$(-)'
      DisplayWidth = 3
      FieldName = 'vlr_desco'
      Origin = 'vlr_desco'
      Precision = 13
      Size = 2
    end
    object FDQryCupomItensprc_com_desco: TBooleanField
      AutoGenerateValue = arDefault
      DisplayWidth = 12
      FieldName = 'prc_com_desco'
      Origin = 'prc_com_desco'
      Visible = False
    end
    object FDQryCupomItensid_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_1'
      Origin = 'id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItenscprod: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ref.For.'
      DisplayWidth = 12
      FieldName = 'cprod'
      Origin = 'cprod'
      ProviderFlags = []
      ReadOnly = True
      Size = 24
    end
    object FDQryCupomItensdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 128
    end
    object FDQryCupomItensun: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 3
      FieldName = 'un'
      Origin = 'un'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object FDQryCupomItensqtd_emb: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 4
      FieldName = 'qtd_emb'
      Origin = 'qtd_emb'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object FDQryCupomItensncm: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ncm'
      Origin = 'ncm'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 8
    end
    object FDQryCupomItenscest: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cest'
      Origin = 'cest'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 7
    end
    object FDQryCupomItensimg: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'img'
      Origin = 'img'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 128
    end
    object FDQryCupomItenssit: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'sit'
      Origin = 'sit'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 1
    end
    object FDQryCupomItensmlv: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mlv'
      Origin = 'mlv'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 6
      Size = 2
    end
    object FDQryCupomItensmla: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mla'
      Origin = 'mla'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 6
      Size = 2
    end
    object FDQryCupomItenscustoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custoa'
      Origin = 'custoa'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 13
    end
    object FDQryCupomItenscustov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custov'
      Origin = 'custov'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 13
    end
    object FDQryCupomItensprecov: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precov'
      Origin = 'precov'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 13
      Size = 2
    end
    object FDQryCupomItensprecoa: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'precoa'
      Origin = 'precoa'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 13
      Size = 2
    end
    object FDQryCupomItensshowpv: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpv'
      Origin = 'showpv'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItensshowpa: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'showpa'
      Origin = 'showpa'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItensfab_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'fab_id'
      Origin = 'fab_id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItenscat_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'cat_id'
      Origin = 'cat_id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItenscreatedAt: TDateField
      AutoGenerateValue = arDefault
      DisplayWidth = 10
      FieldName = 'createdAt'
      Origin = 'createdAt'
      ProviderFlags = []
      ReadOnly = True
    end
    object FDQryCupomItensid_2: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_2'
      Origin = 'id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItenspro_id_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pro_id_1'
      Origin = 'pro_id'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object FDQryCupomItensdescricao_1: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apresenta'#231#227'o'
      DisplayWidth = 10
      FieldName = 'descricao_1'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FDQryCupomItensper_desc: TBCDField
      AutoGenerateValue = arDefault
      DisplayWidth = 11
      FieldName = 'per_desc'
      Origin = 'per_desc'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 10
      Size = 3
    end
    object FDQryCupomItensqtd_un: TIntegerField
      AutoGenerateValue = arDefault
      DisplayWidth = 10
      FieldName = 'qtd_un'
      Origin = 'qtd_un'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
  end
  object dsCupomItens: TDataSource
    DataSet = FDQryCupomItens
    Left = 504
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
      DisplayWidth = 8
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQryCabMovmov_at: TDateTimeField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emiss'#227'o'
      DisplayWidth = 10
      FieldName = 'mov_at'
      Origin = 'mov_at'
    end
    object FDQryCabMovnat_mov: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nat. Movimenta'#231#227'o'
      DisplayWidth = 20
      FieldName = 'nat_mov'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 64
    end
    object FDQryCabMovpessoa: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 27
      FieldName = 'pessoa'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 128
    end
    object FDQryCabMovusername: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Operador'
      DisplayWidth = 13
      FieldName = 'username'
      Origin = 'username'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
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
        ' subtotal, p.un, pm.status, pm.item,'
      'pm.apr_id'
      'FROM pro_mov pm '
      'INNER JOIN produtos p ON p.id = pm.pro_id '
      'INNER JOIN fabricantes f ON f.id = p.fab_id '
      'WHERE pm.mov_id = 80')
    Left = 168
    Top = 360
    object FDQryProMovitem: TIntegerField
      AutoGenerateValue = arDefault
      DisplayWidth = 3
      FieldName = 'item'
      Origin = 'item'
    end
    object FDQryProMovean: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'EAN'
      DisplayWidth = 13
      FieldName = 'ean'
      Origin = 'ean'
      Size = 16
    end
    object FDQryProMovcprod: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      DisplayWidth = 10
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
    object FDQryProMovpro_id: TIntegerField
      DisplayWidth = 5
      FieldName = 'pro_id'
      Origin = 'pro_id'
      Required = True
    end
    object FDQryProMovproduto: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto'
      DisplayWidth = 38
      FieldName = 'produto'
      Origin = 'produto'
      Size = 128
    end
    object FDQryProMovmarca: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      DisplayWidth = 10
      FieldName = 'marca'
      Origin = 'marca'
      Size = 100
    end
    object FDQryProMovpro_qtd: TBCDField
      DisplayLabel = 'Qtd'
      DisplayWidth = 3
      FieldName = 'pro_qtd'
      Origin = 'pro_qtd'
      Required = True
      Precision = 13
      Size = 3
    end
    object FDQryProMovpro_preco: TBCDField
      DisplayLabel = 'Pre'#231'o Unit.'
      DisplayWidth = 8
      FieldName = 'pro_preco'
      Origin = 'pro_preco'
      Required = True
      DisplayFormat = '#0.00'
      Precision = 13
    end
    object FDQryProMovpro_vlr_desc: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = '%(-)'
      DisplayWidth = 3
      FieldName = 'pro_vlr_desc'
      Origin = 'pro_vlr_desc'
      Precision = 8
      Size = 2
    end
    object FDQryProMovsubtotal: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Subtotal'
      DisplayWidth = 7
      FieldName = 'subtotal'
      Origin = 'subtotal'
      DisplayFormat = '#0.00'
      Precision = 27
      Size = 7
    end
    object FDQryProMovbotao: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'botao'
      Visible = False
      Size = 12
      Calculated = True
    end
    object FDQryProMovid: TFDAutoIncField
      DisplayWidth = 3
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Visible = False
    end
    object FDQryProMovun: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 2
      FieldName = 'un'
      Origin = 'un'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object FDQryProMovstatus: TIntegerField
      AutoGenerateValue = arDefault
      DisplayWidth = 4
      FieldName = 'status'
      Origin = '`status`'
    end
    object FDQryProMovapr_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'apr_id'
      Origin = 'apr_id'
    end
  end
  object dsProMov: TDataSource
    DataSet = FDQryProMov
    Left = 232
    Top = 360
  end
  object qrConfig: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM config')
    Left = 296
    Top = 360
  end
  object qrNatMov: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM nat_mov  '
      'ORDER BY nome')
    Left = 344
    Top = 360
    object StringField1: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'EAN'
      FieldName = 'ean'
      Origin = 'ean'
      Size = 16
    end
    object StringField2: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'cprod'
      Origin = 'cprod'
      Size = 24
    end
    object StringField3: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto'
      FieldName = 'produto'
      Origin = 'produto'
      Size = 128
    end
    object StringField4: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'marca'
      Origin = 'marca'
      Size = 100
    end
    object BCDField1: TBCDField
      DisplayLabel = 'Qtd'
      FieldName = 'pro_qtd'
      Origin = 'pro_qtd'
      Required = True
      Precision = 13
      Size = 3
    end
    object BCDField2: TBCDField
      DisplayLabel = 'Pre'#231'o Unit.'
      FieldName = 'pro_preco'
      Origin = 'pro_preco'
      Required = True
      DisplayFormat = '#0.00'
      Precision = 13
    end
    object BCDField3: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Desconto'
      FieldName = 'pro_vlr_desc'
      Origin = 'pro_vlr_desc'
      Precision = 8
      Size = 2
    end
    object FMTBCDField1: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Subtotal'
      FieldName = 'subtotal'
      Origin = 'subtotal'
      DisplayFormat = '#0.00'
      Precision = 27
      Size = 7
    end
    object StringField5: TStringField
      FieldKind = fkCalculated
      FieldName = 'botao'
      Size = 12
      Calculated = True
    end
    object IntegerField1: TIntegerField
      FieldName = 'pro_id'
      Origin = 'pro_id'
      Required = True
    end
    object FDAutoIncField1: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object StringField6: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'un'
      Origin = 'un'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object IntegerField2: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'status'
      Origin = '`status`'
    end
    object IntegerField3: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'item'
      Origin = 'item'
    end
  end
  object DataSource1: TDataSource
    DataSet = qrNatMov
    Left = 408
    Top = 360
  end
  object updLancaCaixa: TFDUpdateSQL
    Connection = SpigConnection
    InsertSQL.Strings = (
      'INSERT INTO spig.cxa_mov'
      '(cxa_id, mcx_historico, mcx_valor, mcx_pago, lct_tipo)'
      'VALUES (:NEW_cxa_id, :NEW_mcx_historico, :NEW_mcx_valor, '
      ':NEW_mcx_pago, :NEW_lct_tipo)')
    ModifySQL.Strings = (
      'UPDATE spig.cxa_mov'
      
        'SET cxa_id = :NEW_cxa_id, mcx_historico = :NEW_mcx_historico, mc' +
        'x_valor = :NEW_mcx_valor, '
      '  mcx_pago = :NEW_mcx_pago, lct_tipo = , :NEW_lct_tipo'
      'WHERE id = :OLD_id')
    DeleteSQL.Strings = (
      'DELETE FROM spig.cxa_mov'
      'WHERE id = :OLD_id')
    FetchRowSQL.Strings = (
      'SELECT id, cxa_id, mcx_historico, mcx_valor, mcx_pago'
      'FROM spig.cxa_mov'
      'WHERE id = :OLD_id')
    Left = 192
    Top = 304
  end
  object DataSource2: TDataSource
    DataSet = cdsProdutos
    Left = 512
    Top = 16
  end
  object cdsProdutos: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 448
    Top = 16
  end
  object qryPro: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'select p.*, f.*, pe.* from produtos p'
      'inner join fabricantes f on f.id = p.fab_id'
      'inner join pro_estoque pe on pe.pro_id = p.id')
    Left = 512
    Top = 72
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
  object qrFil: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM filiais ORDER BY nome')
    Left = 504
    Top = 224
  end
  object qryFab: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'select * from fabricantes order by nome')
    Left = 512
    Top = 120
  end
  object dsFab: TDataSource
    DataSet = qryFab
    Left = 512
    Top = 168
  end
  object dsPro: TDataSource
    DataSet = qryPro
    Left = 464
    Top = 72
  end
end
