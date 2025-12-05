inherited FPro: TFPro
  Caption = 'Produtos/Servi'#231'os'
  ClientHeight = 606
  ClientWidth = 1009
  KeyPreview = False
  OnShow = FormShow
  ExplicitWidth = 1025
  ExplicitHeight = 645
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    Width = 1009
    Height = 606
    MultiLine = True
    TabPosition = tpLeft
    OnChanging = PageControl3Changing
    ExplicitWidth = 1009
    ExplicitHeight = 606
    inherited ts1: TTabSheet
      Caption = 'Produtos'
      OnShow = ts1Show
      ExplicitLeft = 26
      ExplicitTop = 4
      ExplicitWidth = 979
      ExplicitHeight = 598
      inherited PageControl1: TPageControl
        Top = 66
        Width = 979
        Height = 532
        OnChanging = PageControl1Changing
        ExplicitTop = 66
        ExplicitWidth = 979
        ExplicitHeight = 532
        inherited tsLista: TTabSheet
          Caption = 'Lista'
          OnShow = tsListaShow
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 971
          ExplicitHeight = 501
          inherited Panel1: TPanel
            Width = 971
            Height = 113
            ExplicitWidth = 971
            ExplicitHeight = 113
            inherited sbPesq: TSpeedButton
              Left = 383
              Top = 27
              ExplicitLeft = 383
              ExplicitTop = 27
            end
            inherited edPesq: TLabeledEdit
              Left = 8
              Top = 28
              EditLabel.Width = 61
              EditLabel.Caption = 'Procurar...'
              EditLabel.ExplicitLeft = 8
              EditLabel.ExplicitTop = 9
              EditLabel.ExplicitWidth = 61
              OnKeyDown = edPesqKeyDown
              ExplicitLeft = 8
              ExplicitTop = 28
            end
            inherited rgIniOuQqParte: TRadioGroup
              Left = 431
              Top = 58
              TabOrder = 2
              ExplicitLeft = 431
              ExplicitTop = 58
            end
            object rgCampo: TRadioGroup
              Left = 8
              Top = 58
              Width = 417
              Height = 49
              Caption = 'no campo...'
              Color = clBtnFace
              Columns = 4
              ItemIndex = 0
              Items.Strings = (
                'Nome'
                'Ref. Fornec.'
                'Fabricante'
                'Categoria')
              ParentBackground = False
              ParentColor = False
              TabOrder = 1
              OnClick = rgCampoClick
            end
            object rgSit: TRadioGroup
              Left = 670
              Top = 58
              Width = 259
              Height = 49
              Caption = 'Situa'#231#227'o'
              Color = clBtnFace
              Columns = 3
              ItemIndex = 0
              Items.Strings = (
                'Todos'
                'Liberados'
                'Pendentes')
              ParentBackground = False
              ParentColor = False
              TabOrder = 3
            end
          end
          inherited DBGrid1: TDBGrid
            Top = 113
            Width = 971
            Height = 388
            DataSource = DM.dsPro
            OnKeyPress = DBGrid1KeyPress
            Columns = <
              item
                Expanded = False
                FieldName = 'id'
                Title.Alignment = taRightJustify
                Title.Caption = 'ID #'
                Width = 36
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'cprod'
                Title.Caption = 'Ref. Fornec.'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'nome'
                Title.Caption = 'Nome do produto'
                Width = 432
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Marca'
                Width = 60
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'precov'
                Title.Alignment = taRightJustify
                Title.Caption = '$ Venda'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'custov'
                Title.Alignment = taRightJustify
                Title.Caption = '$ Custo'
                Width = 64
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'un'
                Title.Alignment = taCenter
                Title.Caption = 'UN'
                Width = 21
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ean'
                Title.Caption = 'EAN'
                Width = 52
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'qtd_emb'
                Title.Alignment = taRightJustify
                Title.Caption = 'Qtd Emb'
                Width = 55
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'sit'
                Title.Alignment = taCenter
                Title.Caption = 'Sit'
                Width = 20
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'createdAt'
                Title.Caption = 'Cadastrado em:'
                Width = 64
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Categoria'
                Visible = True
              end>
          end
        end
        inherited tsFicha: TTabSheet
          Caption = 'Ficha'
          OnEnter = tsFichaEnter
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 971
          ExplicitHeight = 501
          object Label3: TLabel [2]
            Left = 96
            Top = 27
            Width = 23
            Height = 16
            Caption = 'EAN'
          end
          object Label5: TLabel [3]
            Left = 24
            Top = 135
            Width = 55
            Height = 16
            Caption = 'Descri'#231#227'o'
          end
          object Label6: TLabel [4]
            Left = 247
            Top = 27
            Width = 26
            Height = 16
            Caption = 'NCM'
          end
          object Label7: TLabel [5]
            Left = 398
            Top = 27
            Width = 31
            Height = 16
            Caption = 'CEST'
          end
          object Label8: TLabel [6]
            Left = 24
            Top = 195
            Width = 28
            Height = 16
            Caption = 'UNID'
          end
          object Label9: TLabel [7]
            Left = 85
            Top = 195
            Width = 54
            Height = 16
            Caption = 'QTD Emb'
          end
          object Label10: TLabel [8]
            Left = 159
            Top = 195
            Width = 112
            Height = 16
            Caption = 'Marca  / Fabricante'
          end
          object Label11: TLabel [9]
            Left = 446
            Top = 195
            Width = 55
            Height = 16
            Caption = 'Categoria'
          end
          object sbFabRefresh: TSpeedButton [10]
            Left = 415
            Top = 217
            Width = 23
            Height = 24
            Hint = 'Atualizar'
            Glyph.Data = {
              BE060000424DBE06000000000000360400002800000024000000120000000100
              0800000000008802000000000000000000000001000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
              A600000000000000000000000000000000000000000000000000000000000000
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
              000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
              0404040404040303030303030303030303FFF8F8F8F8F8F803FF030303030302
              0403030402020202020204040303030303F8F8FF03F8030303030303F8F8FF03
              030303020204040202020202020202020403030303F8FFF8F80303FFFFFFFFFF
              0303F8FF030303020202020202FAFAFAFAFA02020204030303F8FF030303FFF8
              F8F8F8F8FF0303F8FF03030202020202FA0303030303FA020202040303F8FF03
              03FFF80303030303F8FF0303F8FF03020202020203030303030303FA02020403
              03F8FF0303F803030303030303F8FF03F8FF03020202020202030303030303FA
              0404040303F8FFFFFFFFF8FF0303030303F8F8F8F80303FAFAFAFAFAFAFA0303
              030303030303030303F8F8F8F8F8F8F803030303030303030303030303030303
              030303030303030303030303030303030303030303030303FFFFFFFFFFFF0303
              030303030303030303030404040404040303FFFFFFFF030303030303F8F8F8F8
              F8F803FA040404030303030303FA02020202020403F8F8F8F8FF0303030303F8
              FF03030303F803FA02020403030303030303FA020202020403F8FF03F8FF0303
              03030303F803030303F80303FA0202040303030303040402020202040303F803
              03F8FFFFFFFFFFF8F803030303F80303FA020202040404040402020202020204
              0303F8FF0303F8F8F8F8F8030303FFFF03F8030303FA02020202020202020202
              FAFA0204030303F8FFFF030303030303FFFFF8F8FFF803030303FAFA02020202
              0202FAFA0303FA0303030303F8F8FFFFFFFFFFFFF8F80303F803030303030303
              FAFAFAFAFAFA030303030303030303030303F8F8F8F8F8F80303030303030303
              0303030303030303030303030303030303030303030303030303030303030303
              0303}
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            OnClick = sbFabRefreshClick
          end
          object sbCatRefresh: TSpeedButton [11]
            Left = 673
            Top = 217
            Width = 23
            Height = 24
            Hint = 'Atualizar'
            Glyph.Data = {
              BE060000424DBE06000000000000360400002800000024000000120000000100
              0800000000008802000000000000000000000001000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
              A600000000000000000000000000000000000000000000000000000000000000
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
              000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
              0404040404040303030303030303030303FFF8F8F8F8F8F803FF030303030302
              0403030402020202020204040303030303F8F8FF03F8030303030303F8F8FF03
              030303020204040202020202020202020403030303F8FFF8F80303FFFFFFFFFF
              0303F8FF030303020202020202FAFAFAFAFA02020204030303F8FF030303FFF8
              F8F8F8F8FF0303F8FF03030202020202FA0303030303FA020202040303F8FF03
              03FFF80303030303F8FF0303F8FF03020202020203030303030303FA02020403
              03F8FF0303F803030303030303F8FF03F8FF03020202020202030303030303FA
              0404040303F8FFFFFFFFF8FF0303030303F8F8F8F80303FAFAFAFAFAFAFA0303
              030303030303030303F8F8F8F8F8F8F803030303030303030303030303030303
              030303030303030303030303030303030303030303030303FFFFFFFFFFFF0303
              030303030303030303030404040404040303FFFFFFFF030303030303F8F8F8F8
              F8F803FA040404030303030303FA02020202020403F8F8F8F8FF0303030303F8
              FF03030303F803FA02020403030303030303FA020202020403F8FF03F8FF0303
              03030303F803030303F80303FA0202040303030303040402020202040303F803
              03F8FFFFFFFFFFF8F803030303F80303FA020202040404040402020202020204
              0303F8FF0303F8F8F8F8F8030303FFFF03F8030303FA02020202020202020202
              FAFA0204030303F8FFFF030303030303FFFFF8F8FFF803030303FAFA02020202
              0202FAFA0303FA0303030303F8F8FFFFFFFFFFFFF8F80303F803030303030303
              FAFAFAFAFAFA030303030303030303030303F8F8F8F8F8F80303030303030303
              0303030303030303030303030303030303030303030303030303030303030303
              0303}
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            OnClick = sbCatRefreshClick
          end
          inherited DBEdit2: TDBEdit
            Width = 672
            TabOrder = 4
            ExplicitWidth = 672
          end
          object DBEdit3: TDBEdit
            Left = 96
            Top = 49
            Width = 145
            Height = 24
            DataField = 'ean'
            TabOrder = 1
          end
          object DBEdit5: TDBEdit
            Left = 24
            Top = 157
            Width = 672
            Height = 24
            DataField = 'descricao'
            TabOrder = 5
          end
          object DBEdit6: TDBEdit
            Left = 247
            Top = 49
            Width = 145
            Height = 24
            DataField = 'ncm'
            TabOrder = 2
          end
          object DBEdit7: TDBEdit
            Left = 398
            Top = 49
            Width = 145
            Height = 24
            DataField = 'cest'
            TabOrder = 3
          end
          object DBEdit8: TDBEdit
            Left = 24
            Top = 217
            Width = 55
            Height = 24
            DataField = 'un'
            TabOrder = 6
          end
          object DBEdit9: TDBEdit
            Left = 85
            Top = 217
            Width = 54
            Height = 24
            Hint = 'Qtd. embalagem de compra. Ex: PCT C/100. Informar 100.'
            DataField = 'qtd_emb'
            Enabled = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 7
            OnKeyDown = DBEdit9KeyDown
          end
          object DBLookupComboBox1: TDBLookupComboBox
            Left = 159
            Top = 217
            Width = 250
            Height = 24
            DataField = 'fab_id'
            KeyField = 'id'
            ListField = 'nome'
            TabOrder = 8
          end
          object DBLookupComboBox2: TDBLookupComboBox
            Left = 446
            Top = 217
            Width = 221
            Height = 24
            DataField = 'cat_id'
            KeyField = 'id'
            ListField = 'nome'
            TabOrder = 9
          end
          object btnDescartar: TBitBtn
            Left = 152
            Top = 323
            Width = 102
            Height = 45
            Caption = '&Descartar'
            Enabled = False
            Glyph.Data = {
              66010000424D6601000000000000760000002800000014000000140000000100
              040000000000F000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777888877777
              8877777700007770888777778887777700007911088877910888777700007911
              0088879100888777000079111008891110087777000079911108911111007777
              0000779111101111110777770000777911111111077777770000777991111111
              8777777700007777991111108877777700007777791111108887777700007777
              7911111088877777000077777911111108887777000077779111991100888777
              0000777911108991100888770000777911187799110088870000777111187779
              1110888700007771110777779111087700007779997777777991777700007777
              77777777779977770000}
            TabOrder = 10
            OnClick = btnDescartarClick
          end
          object btnSave: TBitBtn
            Left = 24
            Top = 323
            Width = 102
            Height = 45
            Caption = '&Salvar'
            Enabled = False
            Glyph.Data = {
              66010000424D6601000000000000760000002800000014000000140000000100
              040000000000F000000000000000000000001000000010000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
              88888888000088877777777777777778000088000000000000000778000080BF
              B0FFFFFFF0BFB078000080FBF0F00FFFF0FBF078000080BFB0F77FFFF0BFB078
              000080FBF0FFFFFFF0FBF078000080BFBF0000000FBFB078000080FBFBFBFBFB
              FBFBF078000080BFBFBFBFBFBFBFB078000080FBFBFBFBFBFBFBF078000080BF
              BFBFBFBFBFBFB078000080FBF000000000FBF078000080BF0FFFFFFFF0BFB078
              000080FB0FCCCCCCF0FBF078000080BF0FFFFFFFF0BFB078000080FB0FCCCCCC
              F0F0F078000080BF0FFFFFFFF0BFB08800008800000000000000088800008888
              88888888888888880000}
            TabOrder = 11
            OnClick = btnSaveClick
          end
        end
        object tsEstoque: TTabSheet
          Caption = 'Estoque'
          ImageIndex = 2
          OnEnter = tsEstoqueEnter
          OnShow = tsEstoqueEnter
          object Label34: TLabel
            Left = 32
            Top = 35
            Width = 12
            Height = 16
            Caption = 'ID'
          end
          object Label35: TLabel
            Left = 104
            Top = 35
            Width = 33
            Height = 16
            Caption = 'Nome'
          end
          object Label36: TLabel
            Left = 78
            Top = 259
            Width = 20
            Height = 16
            Caption = 'Min'
          end
          object Label37: TLabel
            Left = 147
            Top = 259
            Width = 23
            Height = 16
            Caption = 'Max'
          end
          object DBEdit27: TDBEdit
            Left = 32
            Top = 57
            Width = 66
            Height = 24
            TabStop = False
            DataField = 'id'
            Enabled = False
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit28: TDBEdit
            Left = 104
            Top = 57
            Width = 672
            Height = 24
            DataField = 'nome'
            Enabled = False
            TabOrder = 1
          end
          object DBGrid3: TDBGrid
            Left = 32
            Top = 104
            Width = 833
            Height = 129
            ReadOnly = True
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'Local'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Saldo'
                Title.Alignment = taRightJustify
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Min'
                Title.Alignment = taRightJustify
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Max'
                Title.Alignment = taRightJustify
                Visible = True
              end>
          end
          object Edit4: TEdit
            Left = 40
            Top = 281
            Width = 58
            Height = 24
            Alignment = taRightJustify
            NumbersOnly = True
            TabOrder = 3
            OnChange = Edit4Change
            OnEnter = Edit4Enter
            OnExit = Edit5Exit
          end
          object Edit5: TEdit
            Left = 112
            Top = 281
            Width = 58
            Height = 24
            Alignment = taRightJustify
            NumbersOnly = True
            TabOrder = 4
            OnChange = Edit5Change
            OnEnter = Edit5Enter
            OnExit = Edit5Exit
          end
          object btnCancel: TBitBtn
            Left = 226
            Top = 278
            Width = 80
            Height = 30
            Caption = 'Cancelar'
            Enabled = False
            Kind = bkCancel
            NumGlyphs = 2
            TabOrder = 6
            OnClick = btnCancelClick
          end
          object btnOk: TBitBtn
            Left = 312
            Top = 278
            Width = 80
            Height = 30
            Caption = 'OK'
            Enabled = False
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              3333333333333333333333330000333333333333333333333333F33333333333
              00003333344333333333333333388F3333333333000033334224333333333333
              338338F3333333330000333422224333333333333833338F3333333300003342
              222224333333333383333338F3333333000034222A22224333333338F338F333
              8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
              33333338F83338F338F33333000033A33333A222433333338333338F338F3333
              0000333333333A222433333333333338F338F33300003333333333A222433333
              333333338F338F33000033333333333A222433333333333338F338F300003333
              33333333A222433333333333338F338F00003333333333333A22433333333333
              3338F38F000033333333333333A223333333333333338F830000333333333333
              333A333333333333333338330000333333333333333333333333333333333333
              0000}
            ModalResult = 1
            NumGlyphs = 2
            TabOrder = 5
            OnClick = btnOkClick
          end
        end
        object tsRef: TTabSheet
          Caption = 'Ref. Fornecedores'
          ImageIndex = 3
          OnShow = tsRefShow
          object Label4: TLabel
            Left = 24
            Top = 11
            Width = 12
            Height = 16
            Caption = 'ID'
          end
          object Label39: TLabel
            Left = 96
            Top = 11
            Width = 33
            Height = 16
            Caption = 'Nome'
          end
          object DBGrid4: TDBGrid
            Left = 24
            Top = 80
            Width = 744
            Height = 265
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
          object DBEdit4: TDBEdit
            Left = 24
            Top = 33
            Width = 66
            Height = 24
            TabStop = False
            DataField = 'id'
            Enabled = False
            ReadOnly = True
            TabOrder = 1
          end
          object DBEdit16: TDBEdit
            Left = 96
            Top = 33
            Width = 672
            Height = 24
            DataField = 'nome'
            Enabled = False
            TabOrder = 2
          end
        end
      end
      inherited Panel2: TPanel
        Top = 0
        Width = 979
        Align = alTop
        ExplicitTop = 0
        ExplicitWidth = 979
        object SpeedButton1: TSpeedButton [0]
          Left = 696
          Top = 15
          Width = 41
          Height = 45
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            33333333333FFFFFFFFF333333000000000033333377777777773333330FFFFF
            FFF03333337F333333373333330FFFFFFFF03333337F3FF3FFF73333330F00F0
            00F03333F37F773777373330330FFFFFFFF03337FF7F3F3FF3F73339030F0800
            F0F033377F7F737737373339900FFFFFFFF03FF7777F3FF3FFF70999990F00F0
            00007777777F7737777709999990FFF0FF0377777777FF37F3730999999908F0
            F033777777777337F73309999990FFF0033377777777FFF77333099999000000
            3333777777777777333333399033333333333337773333333333333903333333
            3333333773333333333333303333333333333337333333333333}
          NumGlyphs = 2
          Visible = False
        end
        inherited DBNavigator1: TDBNavigator
          Left = 13
          Top = 11
          Width = 390
          Height = 45
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
          Hints.Strings = ()
          ExplicitLeft = 13
          ExplicitTop = 11
          ExplicitWidth = 390
          ExplicitHeight = 45
        end
        object btnNovo: TBitBtn
          Left = 404
          Top = 11
          Width = 102
          Height = 45
          Caption = 'Novo'
          Enabled = False
          Glyph.Data = {
            16020000424D160200000000000076000000280000001A0000001A0000000100
            040000000000A001000000000000000000001000000000000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777777777777700000077777777777777777777777777000000777777777777
            77777777777777000000777777777778888877777777770000007777777777FA
            AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
            AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
            AAAA87777777770000007777777777FAAAAA877777777700000077778888888A
            AAAA8888888777000000777FAAAAAAAAAAAAAAAAAAA877000000777FAAAAAAAA
            AAAAAAAAAAA877000000777FAAAAAAAAAAAAAAAAAAA877000000777FAAAAAAAA
            AAAAAAAAAAA8770000007777FFFFFFFAAAAA8FFFFFF7770000007777777777FA
            AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
            AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
            AAAA87777777770000007777777777FAAAAA877777777700000077777777777F
            FFFF777777777700000077777777777777777777777777000000777777777777
            7777777777777700000077777777777777777777777777000000}
          TabOrder = 1
          OnClick = btnNovoClick
        end
        object btnEdit: TBitBtn
          Left = 506
          Top = 11
          Width = 102
          Height = 45
          Caption = 'Alterar'
          DoubleBuffered = False
          Enabled = False
          Glyph.Data = {
            16020000424D160200000000000076000000280000001A0000001A0000000100
            040000000000A001000000000000000000001000000000000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777777777777700000077777777777777777777777777000000777777777777
            7777777777777700000077778888888888887777777777000000777788888888
            88888877777777000000777444444444444488777777770000007774BFBFBFBF
            BFB488777777770000007774FBFBF00000F488777777770000007774BFBFB003
            330488777777770000007774FBFBF033B33088777777770000007774BFBFB03B
            BB3308877777770000007774FBFBF0FFBBB330887777770000007774BFBFBF0F
            FBBB33088777770000007774FBFBFBF0FFBBB3308877770000007774BFBFBFBF
            0FFBBB330887770000007774FBFBFBFBF0FFBBB33088770000007774BFBFBFB4
            440FFBBB0008770000007774FBFBFBF4FB40FFB03307770000007774BFBFBFB4
            B4770F030307770000007774FBFBFBF447777003307777000000777444444444
            7777770007777700000077777777777777777777777777000000777777777777
            7777777777777700000077777777777777777777777777000000777777777777
            7777777777777700000077777777777777777777777777000000}
          TabOrder = 2
          OnClick = btnEditClick
        end
      end
    end
    object ts2: TTabSheet
      Caption = 'Apresenta'#231#245'es'
      ImageIndex = 1
      OnShow = ts2Show
      object DBNavigator2: TDBNavigator
        Left = 7
        Top = 3
        Width = 380
        Height = 45
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
        Align = alCustom
        TabOrder = 0
        OnClick = DBNavigator2Click
      end
      object PageControl2: TPageControl
        Left = 3
        Top = 51
        Width = 878
        Height = 358
        ActivePage = tsList
        Align = alCustom
        TabOrder = 1
        object tsList: TTabSheet
          Caption = 'Lista'
          object Label38: TLabel
            Left = 16
            Top = 20
            Width = 44
            Height = 16
            Caption = 'Produto'
          end
          object DBGrid2: TDBGrid
            Left = 16
            Top = 72
            Width = 851
            Height = 265
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
          object DBEdit29: TDBEdit
            Left = 16
            Top = 42
            Width = 851
            Height = 24
            TabStop = False
            DataField = 'nome'
            Enabled = False
            TabOrder = 1
          end
        end
        object tsDet: TTabSheet
          Caption = 'Ficha'
          ImageIndex = 1
          OnShow = tsDetShow
          object Label12: TLabel
            Left = 48
            Top = 16
            Width = 44
            Height = 16
            Caption = 'Produto'
          end
          object Label13: TLabel
            Left = 48
            Top = 62
            Width = 12
            Height = 16
            Caption = 'ID'
          end
          object Label14: TLabel
            Left = 48
            Top = 110
            Width = 154
            Height = 16
            Caption = 'Descri'#231#227'o da apresenta'#231#227'o'
          end
          object Label15: TLabel
            Left = 48
            Top = 162
            Width = 85
            Height = 16
            Caption = '% de desconto'
          end
          object Label16: TLabel
            Left = 48
            Top = 214
            Width = 119
            Height = 16
            Caption = 'Qtd da apresenta'#231#227'o'
          end
          object DBEdit10: TDBEdit
            Left = 48
            Top = 32
            Width = 553
            Height = 24
            TabStop = False
            DataField = 'nome'
            Enabled = False
            TabOrder = 0
          end
          object DBEdit11: TDBEdit
            Left = 48
            Top = 80
            Width = 121
            Height = 24
            TabStop = False
            DataField = 'id'
            Enabled = False
            TabOrder = 1
          end
          object DBEdit12: TDBEdit
            Left = 48
            Top = 128
            Width = 553
            Height = 24
            DataField = 'descricao'
            TabOrder = 2
          end
          object DBEdit13: TDBEdit
            Left = 48
            Top = 184
            Width = 121
            Height = 24
            DataField = 'per_desc'
            TabOrder = 3
          end
          object DBEdit14: TDBEdit
            Left = 48
            Top = 232
            Width = 121
            Height = 24
            DataField = 'qtd_un'
            TabOrder = 4
          end
          object btnGuardar: TBitBtn
            Left = 48
            Top = 279
            Width = 102
            Height = 45
            Caption = '&Salvar'
            Enabled = False
            Glyph.Data = {
              66010000424D6601000000000000760000002800000014000000140000000100
              040000000000F000000000000000000000001000000010000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
              88888888000088877777777777777778000088000000000000000778000080BF
              B0FFFFFFF0BFB078000080FBF0F00FFFF0FBF078000080BFB0F77FFFF0BFB078
              000080FBF0FFFFFFF0FBF078000080BFBF0000000FBFB078000080FBFBFBFBFB
              FBFBF078000080BFBFBFBFBFBFBFB078000080FBFBFBFBFBFBFBF078000080BF
              BFBFBFBFBFBFB078000080FBF000000000FBF078000080BF0FFFFFFFF0BFB078
              000080FB0FCCCCCCF0FBF078000080BF0FFFFFFFF0BFB078000080FB0FCCCCCC
              F0F0F078000080BF0FFFFFFFF0BFB08800008800000000000000088800008888
              88888888888888880000}
            TabOrder = 5
            OnClick = btnGuardarClick
          end
          object btnCancelar: TBitBtn
            Left = 176
            Top = 279
            Width = 102
            Height = 45
            Caption = '&Descartar'
            Enabled = False
            Glyph.Data = {
              66010000424D6601000000000000760000002800000014000000140000000100
              040000000000F000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777888877777
              8877777700007770888777778887777700007911088877910888777700007911
              0088879100888777000079111008891110087777000079911108911111007777
              0000779111101111110777770000777911111111077777770000777991111111
              8777777700007777991111108877777700007777791111108887777700007777
              7911111088877777000077777911111108887777000077779111991100888777
              0000777911108991100888770000777911187799110088870000777111187779
              1110888700007771110777779111087700007779997777777991777700007777
              77777777779977770000}
            TabOrder = 6
            OnClick = btnCancelarClick
          end
        end
      end
      object btnNew: TBitBtn
        Left = 387
        Top = 3
        Width = 102
        Height = 45
        Caption = '&Novo'
        Enabled = False
        Glyph.Data = {
          16020000424D160200000000000076000000280000001A0000001A0000000100
          040000000000A001000000000000000000001000000000000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777777777700000077777777777777777777777777000000777777777777
          77777777777777000000777777777778888877777777770000007777777777FA
          AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
          AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
          AAAA87777777770000007777777777FAAAAA877777777700000077778888888A
          AAAA8888888777000000777FAAAAAAAAAAAAAAAAAAA877000000777FAAAAAAAA
          AAAAAAAAAAA877000000777FAAAAAAAAAAAAAAAAAAA877000000777FAAAAAAAA
          AAAAAAAAAAA8770000007777FFFFFFFAAAAA8FFFFFF7770000007777777777FA
          AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
          AAAA87777777770000007777777777FAAAAA87777777770000007777777777FA
          AAAA87777777770000007777777777FAAAAA877777777700000077777777777F
          FFFF777777777700000077777777777777777777777777000000777777777777
          7777777777777700000077777777777777777777777777000000}
        TabOrder = 2
        OnClick = btnNewClick
      end
      object btnAlterar: TBitBtn
        Left = 490
        Top = 3
        Width = 102
        Height = 45
        Caption = '&Alterar'
        Enabled = False
        Glyph.Data = {
          16020000424D160200000000000076000000280000001A0000001A0000000100
          040000000000A001000000000000000000001000000000000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777777777700000077777777777777777777777777000000777777777777
          7777777777777700000077778888888888887777777777000000777788888888
          88888877777777000000777444444444444488777777770000007774BFBFBFBF
          BFB488777777770000007774FBFBF00000F488777777770000007774BFBFB003
          330488777777770000007774FBFBF033B33088777777770000007774BFBFB03B
          BB3308877777770000007774FBFBF0FFBBB330887777770000007774BFBFBF0F
          FBBB33088777770000007774FBFBFBF0FFBBB3308877770000007774BFBFBFBF
          0FFBBB330887770000007774FBFBFBFBF0FFBBB33088770000007774BFBFBFB4
          440FFBBB0008770000007774FBFBFBF4FB40FFB03307770000007774BFBFBFB4
          B4770F030307770000007774FBFBFBF447777003307777000000777444444444
          7777770007777700000077777777777777777777777777000000777777777777
          7777777777777700000077777777777777777777777777000000777777777777
          7777777777777700000077777777777777777777777777000000}
        TabOrder = 3
        OnClick = btnAlterarClick
      end
    end
    object tsPrecificar: TTabSheet
      Caption = 'Precificar'
      ImageIndex = 2
      OnEnter = tsPrecificarEnter
      OnShow = tsPrecificarShow
      object Label17: TLabel
        Left = 56
        Top = 24
        Width = 44
        Height = 16
        Caption = 'Produto'
      end
      object Label18: TLabel
        Left = 56
        Top = 96
        Width = 95
        Height = 16
        Caption = 'Valor de compra'
      end
      object Label24: TLabel
        Left = 56
        Top = 308
        Width = 122
        Height = 16
        Caption = 'Margem de Lucro (+)'
      end
      object Label25: TLabel
        Left = 56
        Top = 368
        Width = 88
        Height = 16
        Caption = 'Valor de Venda'
      end
      object Label26: TLabel
        Left = 56
        Top = 338
        Width = 84
        Height = 16
        Caption = 'Valor de Custo'
      end
      object Label31: TLabel
        Left = 385
        Top = 283
        Width = 15
        Height = 16
        Caption = 'R$'
      end
      object Label32: TLabel
        Left = 277
        Top = 283
        Width = 12
        Height = 16
        Caption = '%'
      end
      object Label33: TLabel
        Left = 258
        Top = 76
        Width = 15
        Height = 16
        Caption = 'R$'
      end
      object DBEdit15: TDBEdit
        Left = 56
        Top = 46
        Width = 769
        Height = 24
        TabStop = False
        DataField = 'nome'
        Enabled = False
        TabOrder = 0
      end
      object GroupBox1: TGroupBox
        Left = 56
        Top = 129
        Width = 769
        Height = 144
        Caption = 'Encargos de compra:'
        TabOrder = 2
        object Label19: TLabel
          Left = 16
          Top = 40
          Width = 94
          Height = 16
          Caption = 'Cr'#233'dito ICMS (-)'
        end
        object Label20: TLabel
          Left = 421
          Top = 40
          Width = 68
          Height = 16
          Caption = 'ICMSST (+)'
        end
        object Label21: TLabel
          Left = 16
          Top = 70
          Width = 52
          Height = 16
          Caption = 'Frete (+)'
        end
        object Label22: TLabel
          Left = 421
          Top = 70
          Width = 109
          Height = 16
          Caption = 'Custo Adicional (+)'
        end
        object Label23: TLabel
          Left = 16
          Top = 100
          Width = 37
          Height = 16
          Caption = 'IPI (+)'
        end
        object Label27: TLabel
          Left = 221
          Top = 15
          Width = 12
          Height = 16
          Caption = '%'
        end
        object Label28: TLabel
          Left = 629
          Top = 15
          Width = 12
          Height = 16
          Caption = '%'
        end
        object Label29: TLabel
          Left = 329
          Top = 15
          Width = 15
          Height = 16
          Caption = 'R$'
        end
        object Label30: TLabel
          Left = 737
          Top = 15
          Width = 15
          Height = 16
          Caption = 'R$'
        end
        object Edit17: TEdit
          Left = 128
          Top = 37
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 0
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit18: TEdit
          Left = 239
          Top = 37
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 1
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit19: TEdit
          Left = 647
          Top = 37
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 3
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit20: TEdit
          Left = 536
          Top = 37
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 2
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit21: TEdit
          Left = 128
          Top = 67
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 4
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit22: TEdit
          Left = 239
          Top = 67
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 5
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit23: TEdit
          Left = 647
          Top = 67
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 6
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit24: TEdit
          Left = 128
          Top = 97
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 7
          Text = '0,00'
          OnChange = calcPV
        end
        object Edit25: TEdit
          Left = 239
          Top = 97
          Width = 105
          Height = 24
          Alignment = taRightJustify
          TabOrder = 8
          Text = '0,00'
          OnChange = calcPV
        end
      end
      object Edit1: TEdit
        Left = 295
        Top = 335
        Width = 105
        Height = 24
        Alignment = taRightJustify
        TabOrder = 5
        Text = '0,00'
      end
      object Edit2: TEdit
        Left = 295
        Top = 365
        Width = 105
        Height = 24
        Alignment = taRightJustify
        TabOrder = 6
        Text = '0,00'
        OnExit = Edit2Exit
      end
      object btnSalvar: TBitBtn
        Left = 608
        Top = 480
        Width = 75
        Height = 25
        Caption = 'OK'
        Enabled = False
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        ModalResult = 1
        NumGlyphs = 2
        TabOrder = 7
        OnClick = btnSalvarClick
      end
      object Edit3: TEdit
        Left = 295
        Top = 305
        Width = 105
        Height = 24
        Alignment = taRightJustify
        TabOrder = 4
        Text = '0,00'
        OnChange = calcPV
      end
      object btntsCancel: TBitBtn
        Left = 527
        Top = 480
        Width = 75
        Height = 25
        Enabled = False
        Kind = bkCancel
        NumGlyphs = 2
        TabOrder = 8
        OnClick = btntsCancelClick
      end
      object Edit16: TEdit
        Left = 168
        Top = 93
        Width = 105
        Height = 24
        Alignment = taRightJustify
        TabOrder = 1
        Text = '0,00'
        OnChange = calcPV
      end
      object Edit26: TEdit
        Left = 184
        Top = 305
        Width = 105
        Height = 24
        Alignment = taRightJustify
        TabOrder = 3
        Text = '0,00'
        OnChange = calcPV
        OnExit = Edit26Exit
      end
    end
  end
  inherited ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = False
    Left = 688
    Top = 95
  end
end
