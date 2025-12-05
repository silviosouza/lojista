inherited FNat: TFNat
  Caption = 'Nat. Opera'#231#227'o'
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    inherited ts1: TTabSheet
      Caption = 'Nat. Opera'#231#227'o'
      ExplicitWidth = 756
      ExplicitHeight = 389
      inherited PageControl1: TPageControl
        inherited tsLista: TTabSheet
          OnShow = tsListaShow
          ExplicitWidth = 748
          ExplicitHeight = 292
          inherited DBGrid1: TDBGrid
            DataSource = DM.dsOpe
          end
        end
        inherited tsFicha: TTabSheet
          ExplicitWidth = 748
          ExplicitHeight = 292
          inherited DBEdit1: TDBEdit
            DataSource = DM.dsOpe
          end
          inherited DBEdit2: TDBEdit
            DataSource = DM.dsOpe
          end
        end
      end
      inherited Panel2: TPanel
        inherited DBNavigator1: TDBNavigator
          DataSource = DM.dsOpe
          Hints.Strings = ()
        end
      end
    end
  end
end
