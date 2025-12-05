unit UManCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, Data.DB, Vcl.StdCtrls,
  Vcl.WinXPickers, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.Mask, UComum, UDlgNovoLancaCaixa;

type
  TFManCaixa = class(TForm)
    PageControl1: TPageControl;
    Caixas: TTabSheet;
    Lancamentos: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    Button1: TButton;
    DBGrid1: TDBGrid;
    DatePicker1: TDatePicker;
    DBGrid2: TDBGrid;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure LancamentosShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
//    procedure FDQryLancaCaixaAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FManCaixa: TFManCaixa;

implementation

{$R *.dfm}

procedure TFManCaixa.BitBtn2Click(Sender: TObject);
begin
  DM.FDQryLancaCaixa.Cancel;
end;

procedure TFManCaixa.Button1Click(Sender: TObject);
VAR
  qry:String;
begin
  qry := 'SELECT * FROM caixa WHERE createdAt = ' +
      QuotedStr(FormatDateTime('yyy-mm-dd', DatePicker1.Date)) +
      ' ORDER BY createdHr DESC';
  DM.DoDatabaseQuery(DM.FDQryCaixaMain, qry);
  Button2.Enabled := (DM.FDQryCaixaMain.State = dsBrowse);
end;

procedure TFManCaixa.Button2Click(Sender: TObject);
begin
  if not DM.FDQryCaixaMain.FieldByName('closedAt').IsNull then
  begin
    Application.MessageBox('Favor selecionar o Caixa aberto ',
      'O Caixa está fechado!', MB_ICONWARNING);
    Caixas.Show;
    Exit;
  end;

  if FDlgNovoLancaCaixa = nil then
    Application.CreateForm(TFDlgNovoLancaCaixa, FDlgNovoLancaCaixa);
  FDlgNovoLancaCaixa.Show;
end;

procedure TFManCaixa.FormActivate(Sender: TObject);
begin
  DatePicker1.Date := Date;
end;

procedure TFManCaixa.LancamentosShow(Sender: TObject);
var id:integer; qry:String;
begin
  if not DM.FDQryCaixaMain.Eof then
  begin
    id := DM.FDQryCaixaMain.FieldValues['id'];
    qry:= 'SELECT * FROM cxa_mov WHERE cxa_id = ' + id.ToString;
    DM.DoDatabaseQuery(DM.FDQryLancaCaixa, qry);
  end;

end;

end.
