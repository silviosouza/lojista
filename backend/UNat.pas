unit UNat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, ACBrBase, ACBrEnterTab;

type
  TFNat = class(TFFab)
    procedure tsListaShow(Sender: TObject);
    procedure sbPesqClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FNat: TFNat;

implementation

{$R *.dfm}

procedure TFNat.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsOpe;
  DBNavigator1.DataSource := DM.dsOpe;
  DBEdit1.DataSource := DM.dsOpe;
  DBEdit2.DataSource := DM.dsOpe;
end;

procedure TFNat.sbPesqClick(Sender: TObject);
var
  sqlOriginal: String;
  ehNumero: Integer;
begin
  // inherited;
  with DM, FDQryOpe, SQL do
  begin
    sqlOriginal := Text;
    Close;
    Clear;
    Add('SELECT * FROM nat_mov WHERE 1=1 ');

    if not(edPesq.Text = '') then
    begin
      if not TryStrToInt(edPesq.Text, ehNumero) then
      begin
        case rgIniOuQqParte.ItemIndex of
          0:
            Add(' AND nome LIKE "%' + edPesq.Text + '%" ');
          1:
            Add(' AND nome LIKE "' + edPesq.Text + '%" ');
        end;
      end
      else
        Add(' AND id = ' + edPesq.Text);
    end;

    Add('ORDER BY nome');

    Open;
  end;
end;

procedure TFNat.tsListaShow(Sender: TObject);
begin
  // inherited;
  edPesq.SetFocus;
end;

end.
