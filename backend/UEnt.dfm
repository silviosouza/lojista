inherited FEnt: TFEnt
  Caption = 'Entradas'
  ClientHeight = 422
  ClientWidth = 842
  OnShow = FormShow
  ExplicitWidth = 858
  ExplicitHeight = 461
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    Width = 842
    Height = 422
    MultiLine = True
    TabPosition = tpLeft
    ExplicitWidth = 842
    ExplicitHeight = 422
    inherited ts1: TTabSheet
      Caption = 'Entradas'
      ExplicitLeft = 26
      ExplicitTop = 4
      ExplicitWidth = 812
      ExplicitHeight = 414
      inherited PageControl1: TPageControl
        Width = 812
        Height = 364
        OnChanging = PageControl1Changing
        ExplicitWidth = 812
        ExplicitHeight = 364
        inherited tsLista: TTabSheet
          OnShow = tsListaShow
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 804
          ExplicitHeight = 333
          inherited Panel1: TPanel
            Width = 804
            Height = 65
            ExplicitWidth = 804
            ExplicitHeight = 65
            inherited sbPesq: TSpeedButton
              Left = 343
              ExplicitLeft = 343
            end
            inherited edPesq: TLabeledEdit
              Width = 337
              ExplicitWidth = 337
            end
            inherited rgIniOuQqParte: TRadioGroup
              Left = 568
              Top = 2
              Height = 57
              Caption = 'em...'
              OnClick = rgIniOuQqParteClick
              ExplicitLeft = 568
              ExplicitTop = 2
              ExplicitHeight = 57
            end
            object rgCampoDeBusca: TRadioGroup
              Left = 377
              Top = 0
              Width = 185
              Height = 59
              Caption = 'Por...'
              Columns = 2
              ItemIndex = 0
              Items.Strings = (
                'Fornecedor'
                'NF'
                'CNPJ Transp'
                'Chave NF-e')
              TabOrder = 2
              OnClick = rgCampoDeBuscaClick
            end
          end
          inherited DBGrid1: TDBGrid
            Top = 65
            Width = 804
            Height = 268
          end
        end
        inherited tsFicha: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 804
          ExplicitHeight = 333
          inherited DBEdit1: TDBEdit
            Visible = False
          end
          inherited DBEdit2: TDBEdit
            DataField = ''
            Visible = False
          end
        end
      end
      inherited Panel2: TPanel
        Top = 364
        Width = 812
        Height = 50
        ExplicitTop = 364
        ExplicitWidth = 812
        ExplicitHeight = 50
        inherited DBNavigator1: TDBNavigator
          Left = 1
          Top = 7
          Width = 810
          Align = alBottom
          Hints.Strings = ()
          ExplicitLeft = 1
          ExplicitTop = 7
          ExplicitWidth = 810
        end
      end
    end
    object tsPro: TTabSheet
      Caption = 'Produtos'
      ImageIndex = 1
      OnShow = tsProShow
      object Label3: TLabel
        Left = 16
        Top = 11
        Width = 77
        Height = 16
        Caption = 'Documento #'
      end
      object Label4: TLabel
        Left = 120
        Top = 11
        Width = 33
        Height = 16
        Caption = 'Nome'
      end
      object DBNavigator2: TDBNavigator
        Left = 0
        Top = 373
        Width = 593
        Height = 41
        Align = alCustom
        TabOrder = 0
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 72
        Width = 729
        Height = 295
        Hint = 'Tecle [ENTER] para precificar.'
        Align = alCustom
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnKeyDown = DBGrid2KeyDown
      end
      object DBEdit3: TDBEdit
        Left = 16
        Top = 33
        Width = 89
        Height = 24
        TabStop = False
        DataField = 'numero'
        Enabled = False
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Left = 120
        Top = 33
        Width = 612
        Height = 24
        TabStop = False
        DataField = 'nome'
        ReadOnly = True
        TabOrder = 3
      end
    end
    object tsDup: TTabSheet
      Caption = 'Duplicatas'
      ImageIndex = 2
      OnShow = tsDupShow
      object Label5: TLabel
        Left = 24
        Top = 19
        Width = 77
        Height = 16
        Caption = 'Documento #'
      end
      object Label6: TLabel
        Left = 128
        Top = 19
        Width = 33
        Height = 16
        Caption = 'Nome'
      end
      object DBNavigator3: TDBNavigator
        Left = 0
        Top = 372
        Width = 812
        Height = 42
        Align = alBottom
        TabOrder = 0
      end
      object DBEdit5: TDBEdit
        Left = 24
        Top = 41
        Width = 89
        Height = 24
        DataField = 'numero'
        Enabled = False
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit6: TDBEdit
        Left = 128
        Top = 41
        Width = 612
        Height = 24
        DataField = 'nome'
        ReadOnly = True
        TabOrder = 2
      end
      object DBGrid3: TDBGrid
        Left = 0
        Top = 101
        Width = 812
        Height = 271
        Align = alBottom
        Anchors = [akLeft, akTop, akRight, akBottom]
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
  end
end
