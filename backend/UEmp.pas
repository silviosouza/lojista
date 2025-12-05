unit UEmp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UFab, Data.DB, ACBrBase, ACBrEnterTab,
  Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  Vcl.Buttons, Vcl.ComCtrls;

type
  TFEmp = class(TFFab)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure sbPesqClick(Sender: TObject);
  private
    procedure qrEmpAfterPost(DataSet: TDataSet);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FEmp: TFEmp;

implementation

Uses UDM;

{$R *.dfm}

procedure TFEmp.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsEmp;
  DBNavigator1.DataSource := DM.dsEmp;
  DBEdit1.DataSource := DM.dsEmp;
  DBEdit2.DataSource := DM.dsEmp;
  DBEdit3.DataSource := DM.dsEmp;
  DM.qrEmp.AfterPost := qrEmpAfterPost;
end;

procedure TFEmp.sbPesqClick(Sender: TObject);
var
  ehNumero: Integer;
  qry: String;
begin

  qry := 'SELECT * FROM empresas WHERE 1=1 ';

  if not(edPesq.Text = '') then
  begin
    if not TryStrToInt(edPesq.Text, ehNumero) then
    begin
      case rgIniOuQqParte.ItemIndex of
        0:
          qry := qry + ' AND nome LIKE "%' + edPesq.Text + '%"';
        1:
          qry := qry + ' AND nome LIKE "' + edPesq.Text + '%"';
      end;
    end
    else
      qry := qry + ' AND id = ' + edPesq.Text;
  end;
  qry := qry + 'ORDER BY nome';
  DM.DoDatabaseQuery(DM.qrEmp, qry);
  edPesq.Clear;

end;

procedure TFEmp.qrEmpAfterPost(DataSet: TDataSet);
begin
  DM.qrEmp.ApplyUpdates;
  DM.qrEmp.CommitUpdates;
end;

end.
