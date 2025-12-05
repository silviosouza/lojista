unit UFPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, UDM, ACBrBase, ACBrEnterTab;

type
  TFFPgt = class(TFFab)
    procedure sbPesqClick(Sender: TObject);
    procedure tsListaShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFPgt: TFFPgt;

implementation

{$R *.dfm}

procedure TFFPgt.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsFPagto;
  DBNavigator1.DataSource := DM.dsFPagto;
  DBEdit1.DataSource := DM.dsFPagto;
  DBEdit2.DataSource := DM.dsFPagto;

end;

procedure TFFPgt.sbPesqClick(Sender: TObject);
var
  sqlOriginal: String;
  ehNumero: Integer;
begin
  // inherited;
  with DM, FDQryFPagto, SQL do
  begin
    sqlOriginal := Text;
    Close;
    Clear;
    Add('SELECT * FROM pag_forma WHERE 1=1 ');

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

procedure TFFPgt.tsListaShow(Sender: TObject);
begin
  // inherited;
  edPesq.SetFocus;
end;

end.
