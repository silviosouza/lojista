inherited FEmp: TFEmp
  Caption = 'Empresas'
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    inherited ts1: TTabSheet
      Caption = 'Empresas'
      inherited PageControl1: TPageControl
        inherited tsFicha: TTabSheet
          object Label3: TLabel [2]
            Left = 24
            Top = 135
            Width = 63
            Height = 16
            Caption = 'CNPJ / CPF'
          end
          object DBEdit3: TDBEdit
            Left = 24
            Top = 157
            Width = 241
            Height = 24
            DataField = 'cnpjcpf'
            DataSource = DM.dsEmp
            TabOrder = 2
          end
        end
      end
      inherited Panel2: TPanel
        inherited DBNavigator1: TDBNavigator
          Hints.Strings = ()
        end
      end
    end
  end
end
