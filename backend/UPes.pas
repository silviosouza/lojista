unit UPes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, ACBrBase, ACBrEnterTab, UComum;

type
  TFPes = class(TFFab)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBEdit11: TDBEdit;
    Label12: TLabel;
    DBEdit12: TDBEdit;
    Label13: TLabel;
    DBEdit13: TDBEdit;
    Label14: TLabel;
    DBEdit14: TDBEdit;
    Label15: TLabel;
    DBEdit15: TDBEdit;
    rgFindIn: TRadioGroup;
    procedure sbPesqClick(Sender: TObject);
    procedure tsListaShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    procedure qrPesAfterOpen(DataSet: TDataSet);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPes: TFPes;

implementation

{$R *.dfm}

procedure TFPes.DBEdit2Exit(Sender: TObject);
var
  qry: String;
begin
  qry := 'SELECT * FROM pessoas WHERE doc_numero = ' + QuotedStr(DBEdit2.Text);
  DM.DoDatabaseQuery(DM.FDQrySQL, qry);
  if not DM.FDQrySQL.Eof then
  begin
    Application.MessageBox('Documento já cadastrado', 'Documento já existe',
      MB_ICONWARNING);
    DBEdit2.SetFocus;
    Abort;
  end;
end;

procedure TFPes.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsPessoas;
  DBNavigator1.DataSource := DM.dsPessoas;
  DBEdit1.DataSource := DM.dsPessoas;
  DBEdit2.DataSource := DM.dsPessoas;
  DBEdit3.DataSource := DM.dsPessoas;
  DBEdit4.DataSource := DM.dsPessoas;
  DBEdit5.DataSource := DM.dsPessoas;
  DBEdit6.DataSource := DM.dsPessoas;
  DBEdit7.DataSource := DM.dsPessoas;
  DBEdit8.DataSource := DM.dsPessoas;
  DBEdit9.DataSource := DM.dsPessoas;
  DBEdit10.DataSource := DM.dsPessoas;
  DBEdit11.DataSource := DM.dsPessoas;
  DBEdit12.DataSource := DM.dsPessoas;
  DBEdit13.DataSource := DM.dsPessoas;
  DBEdit14.DataSource := DM.dsPessoas;
  DBEdit15.DataSource := DM.dsPessoas;
  DM.FDQryConsumidor.AfterOpen := qrPesAfterOpen;
end;

procedure TFPes.FormResize(Sender: TObject);
begin
  // if not DBGrid1.DataSource.DataSet.Eof then
  // DimensionarGrid(DBGrid1,self);
end;

procedure TFPes.sbPesqClick(Sender: TObject);
var
  sqlOriginal, qry: String;
  ehNumero: Integer;
begin
  qry := 'SELECT * FROM pessoas WHERE 1=1 ';

  if not(edPesq.Text = '') then
  begin
    if not TryStrToInt(edPesq.Text, ehNumero) then
    begin
      case rgIniOuQqParte.ItemIndex of
        0:
          qry := qry + ' AND nome LIKE "%' + edPesq.Text + '%" ';
        1:
          qry := qry + ' AND nome = "' + edPesq.Text + '" ';
      end;
    end
    else
      case rgFindIn.ItemIndex of
        1:
          qry := qry + ' AND doc_numero = ' + QuotedStr(edPesq.Text);
        2:
          qry := qry + ' AND id = ' + edPesq.Text;
      end;

  end;

  qry := qry + ' ORDER BY nome';

  DM.DoDatabaseQuery(DM.FDQryConsumidor, qry);
end;

procedure TFPes.tsListaShow(Sender: TObject);
begin
  // inherited;
  edPesq.SetFocus;
end;

procedure TFPes.qrPesAfterOpen(DataSet: TDataSet);
begin
  DBGrid1.DataSource.DataSet.DisableControls;
  AjustarColunas(DBGrid1, FPes);
  DBGrid1.DataSource.DataSet.EnableControls;
  DBGrid1.DataSource.DataSet.First;
end;

end.
