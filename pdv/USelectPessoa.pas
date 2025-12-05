unit USelectPessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, UDM;

type
  TFSelectPessoa = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    EdPesq: TEdit;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    DataSource1: TDataSource;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FSelectPessoa: TFSelectPessoa;

implementation

Uses UFinalizar;

{$R *.dfm}

procedure TFSelectPessoa.BitBtn1Click(Sender: TObject);
begin
  FFinalizar.sConsumidor := DM.FDQrySQL.FieldValues['nome'];
end;

procedure TFSelectPessoa.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    if DBGrid1.DataSource.DataSet.RecordCount > 0 then
      BitBtn1.Click
    else
      EdPesq.SetFocus;
end;

procedure TFSelectPessoa.FormActivate(Sender: TObject);
begin
  DM.FDQrySQL.Close;
end;

procedure TFSelectPessoa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  qry: String;
begin
  if (VK_RETURN = Key) and EdPesq.Focused then
  begin
    qry := 'SELECT * FROM pessoas WHERE nome LIKE "%' + EdPesq.Text + '%" ORDER BY nome';
    DM.DoDatabaseQuery(DM.FDQrySQL,qry);
  end;

end;

end.
