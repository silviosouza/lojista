object FTrocaDevolCupom: TFTrocaDevolCupom
  Left = 0
  Top = 0
  Caption = 'Troca/Devolu'#231#227'o'
  ClientHeight = 533
  ClientWidth = 1121
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '@Microsoft YaHei UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 19
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1121
    Height = 97
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 0
    object Label1: TLabel
      Left = 1
      Top = 1
      Width = 1119
      Height = 19
      Align = alTop
      Alignment = taCenter
      Caption = 'Cupom/NF'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 72
    end
    object Label2: TLabel
      Left = 1
      Top = 73
      Width = 916
      Height = 23
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 'Itens do Cupom/NF'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitTop = 75
      ExplicitWidth = 880
      ExplicitHeight = 21
    end
    object Label3: TLabel
      Left = 925
      Top = 73
      Width = 195
      Height = 23
      Align = alRight
      Alignment = taCenter
      AutoSize = False
      Caption = 'Selecionados'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '@Microsoft YaHei UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitLeft = 944
      ExplicitTop = 185
      ExplicitWidth = 159
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 20
      Width = 1119
      Height = 53
      Align = alTop
      DataSource = DM.dsCabMov
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = '@Microsoft YaHei UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'mov_at'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nat_mov'
          Width = 203
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'username'
          Width = 82
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'fornecedor'
          Width = 392
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'forma_pag'
          Width = 158
          Visible = True
        end>
    end
  end
  object DBGrid2: TDBGrid
    Left = 0
    Top = 97
    Width = 917
    Height = 391
    Align = alLeft
    DataSource = DM.dsProMov
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = '@Microsoft YaHei UI'
    TitleFont.Style = []
    OnCellClick = DBGrid2CellClick
    OnDrawColumnCell = DBGrid2DrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'botao'
        Title.Alignment = taCenter
        Title.Caption = 'Select'
        Width = 41
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pro_id'
        Title.Alignment = taCenter
        Title.Caption = '#'
        Width = 59
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'cprod'
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto'
        Width = 313
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'marca'
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pro_qtd'
        Title.Alignment = taRightJustify
        Width = 29
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pro_preco'
        Title.Alignment = taRightJustify
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pro_vlr_desc'
        Title.Alignment = taRightJustify
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'subtotal'
        Title.Alignment = taRightJustify
        Width = 77
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ean'
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 488
    Width = 1121
    Height = 45
    Align = alBottom
    TabOrder = 2
    object bTroca: TButton
      Left = 312
      Top = 6
      Width = 97
      Height = 33
      Caption = '&Troca'
      TabOrder = 0
      OnClick = bTrocaClick
    end
    object bDevol: TButton
      Left = 672
      Top = 6
      Width = 97
      Height = 33
      Caption = '&Devolu'#231#227'o'
      TabOrder = 1
      OnClick = bTrocaClick
    end
  end
  object dbgItens: TDBGrid
    Left = 923
    Top = 97
    Width = 198
    Height = 391
    Align = alRight
    Anchors = [akLeft, akTop, akRight, akBottom]
    DataSource = dsItens
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = '@Microsoft YaHei UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'pro_id'
        Title.Alignment = taCenter
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pro_qtd'
        Title.Alignment = taRightJustify
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'subtotal'
        Title.Alignment = taRightJustify
        Width = 60
        Visible = True
      end>
  end
  object tItens: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 552
    Top = 272
    object tItenspro_id: TIntegerField
      Alignment = taCenter
      DisplayLabel = '#'
      FieldName = 'pro_id'
    end
    object tItenspro_qtd: TFloatField
      DisplayLabel = 'Qtd'
      FieldName = 'pro_qtd'
    end
    object tItenssubtotal: TFloatField
      DisplayLabel = 'Subtotal'
      FieldName = 'subtotal'
      DisplayFormat = '#0.00'
    end
    object tItensid: TIntegerField
      FieldName = 'id'
    end
    object tItensnome: TStringField
      FieldName = 'nome'
      Size = 128
    end
    object tItenspreco: TFloatField
      FieldName = 'preco'
    end
    object tItensvlr_desco: TFloatField
      FieldName = 'vlr_desco'
    end
    object tItensun: TStringField
      FieldName = 'un'
      Size = 6
    end
    object tItensapr_id: TIntegerField
      FieldName = 'apr_id'
    end
  end
  object dsItens: TDataSource
    DataSet = tItens
    Left = 592
    Top = 272
  end
end
