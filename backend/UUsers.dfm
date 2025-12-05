inherited FUsers: TFUsers
  Caption = 'Usu'#225'rios'
  ClientWidth = 917
  ExplicitWidth = 933
  PixelsPerInch = 96
  TextHeight = 16
  inherited PageControl3: TPageControl
    Width = 917
    ExplicitWidth = 917
    inherited ts1: TTabSheet
      Caption = 'Usu'#225'rios'
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 909
      ExplicitHeight = 389
      inherited PageControl1: TPageControl
        Width = 909
        ExplicitWidth = 909
        inherited tsLista: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 901
          ExplicitHeight = 292
          inherited Panel1: TPanel
            Width = 901
            ExplicitWidth = 901
          end
          inherited DBGrid1: TDBGrid
            Width = 901
          end
        end
        inherited tsFicha: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 27
          ExplicitWidth = 901
          ExplicitHeight = 292
          object Label3: TLabel [2]
            Left = 24
            Top = 135
            Width = 36
            Height = 16
            Caption = 'E-mail'
          end
          object Label4: TLabel [3]
            Left = 24
            Top = 199
            Width = 36
            Height = 16
            Caption = 'Senha'
          end
          object Label5: TLabel [4]
            Left = 368
            Top = 199
            Width = 87
            Height = 16
            Caption = 'Repita a Senha'
          end
          inherited DBEdit2: TDBEdit
            DataField = 'username'
          end
          object DBEdit3: TDBEdit
            Left = 24
            Top = 157
            Width = 641
            Height = 24
            DataField = 'email'
            TabOrder = 2
          end
          object edSenha: TEdit
            Left = 24
            Top = 221
            Width = 297
            Height = 24
            Enabled = False
            PasswordChar = '*'
            TabOrder = 3
          end
          object edConfirme: TEdit
            Left = 368
            Top = 221
            Width = 297
            Height = 24
            Enabled = False
            PasswordChar = '*'
            TabOrder = 4
          end
        end
      end
      inherited Panel2: TPanel
        Width = 909
        ExplicitWidth = 909
        inherited DBNavigator1: TDBNavigator
          Left = 233
          Top = 6
          Hints.Strings = ()
          ExplicitLeft = 233
          ExplicitTop = 6
        end
      end
    end
  end
end
