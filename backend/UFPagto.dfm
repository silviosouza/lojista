inherited FFPgt: TFFPgt
  Caption = 'Formas de pagamento'
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    inherited ts1: TTabSheet
      Caption = 'Formas de Pagamento'
      ExplicitWidth = 756
      ExplicitHeight = 389
      inherited PageControl1: TPageControl
        inherited tsLista: TTabSheet
          OnShow = tsListaShow
          ExplicitWidth = 748
          ExplicitHeight = 292
          inherited DBGrid1: TDBGrid
            DataSource = DM.dsFPagto
          end
        end
        inherited tsFicha: TTabSheet
          ExplicitWidth = 748
          ExplicitHeight = 292
          inherited DBEdit1: TDBEdit
            DataSource = DM.dsFPagto
          end
          inherited DBEdit2: TDBEdit
            DataSource = DM.dsFPagto
          end
        end
      end
      inherited Panel2: TPanel
        inherited DBNavigator1: TDBNavigator
          DataSource = DM.dsFPagto
          Hints.Strings = ()
        end
      end
    end
  end
end
