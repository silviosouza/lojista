unit UFil;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab, Data.DB, ACBrBase,
  ACBrEnterTab, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls;

type
  TFFil = class(TFFab)
    procedure FormCreate(Sender: TObject);
    procedure sbPesqClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFil: TFFil;

implementation

{$R *.dfm}

procedure TFFil.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsFil;
  DBNavigator1.DataSource := DM.dsFil;
  DBEdit1.DataSource := DM.dsFil;
  DBEdit2.DataSource := DM.dsFil;
end;

procedure TFFil.sbPesqClick(Sender: TObject);
var
  ehNumero: Integer;
begin
  with DM, qrFil, SQL do
  begin
    Close;
    Clear;
    Add('SELECT * FROM filiais WHERE 1=1 ');

    if not(edPesq.Text = '') then
    begin
      if not TryStrToInt(edPesq.Text, ehNumero) then
      begin
        case rgIniOuQqParte.ItemIndex of
          0:
            Add(' AND nome LIKE "%' + edPesq.Text + '%"');
          1:
            Add(' AND nome LIKE "' + edPesq.Text + '%"');
        end;
      end
      else
        Add(' AND p.id = ' + edPesq.Text);
    end;
    Add('ORDER BY nome');
    Open;
  end;
  edPesq.Clear;
end;

end.
