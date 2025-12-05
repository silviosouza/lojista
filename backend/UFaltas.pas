unit UFaltas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ComCtrls, RLReport;

type
  TFFaltas = class(TForm)
    Label1: TLabel;
    GroupBox1: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    Label2: TLabel;
    Label3: TLabel;
    DateTimePicker2: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    qrFaltas: TFDQuery;
    RLReport1: TRLReport;
    DataSource1: TDataSource;
    RLBand1: TRLBand;
    RLLabel2: TRLLabel;
    RLBand2: TRLBand;
    RLSystemInfo1: TRLSystemInfo;
    RLLabel1: TRLLabel;
    RLBand3: TRLBand;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel7: TRLLabel;
    RLLabel8: TRLLabel;
    RLBand4: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    RLDBText6: TRLDBText;
    RLLabel9: TRLLabel;
    RLDBText7: TRLDBText;
    RLBand5: TRLBand;
    RLSystemInfo2: TRLSystemInfo;
    RLSystemInfo3: TRLSystemInfo;
    RLSystemInfo4: TRLSystemInfo;
    RLLabel10: TRLLabel;
    RLLabel11: TRLLabel;
    RLLabel12: TRLLabel;
    RLLabel13: TRLLabel;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFaltas: TFFaltas;

implementation

{$R *.dfm}

Uses UDM;

procedure TFFaltas.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TFFaltas.BitBtn2Click(Sender: TObject);
var
  qry: String;
begin
  qry := 'SELECT emp_nome FROM config';
  DM.DoDatabaseQuery(DM.FDQrySQL, qry);
  RLLabel1.Caption := DM.FDQrySQL.FieldByName('emp_nome').AsString;
  RLLabel11.Caption := DateToStr(DateTimePicker1.Date);
  RLLabel13.Caption := DateToStr(DateTimePicker2.Date);

  qry := 'SELECT p.id, p.nome, pa.descricao, f.nome, p.ean, p.cprod, pf.createdAt, '
    + 'sum(pf.pro_qtd) qtd ' + 'FROM pro_faltas pf ' +
    'INNER JOIN produtos p ON p.id = pf.pro_id ' +
    'INNER JOIN fabricantes f ON f.id = p.fab_id ' +
    'LEFT JOIN pro_apresentacao pa ON pa.pro_id = p.id ' +
    'WHERE pf.createdAt BETWEEN "' + FormatDateTime('yyyy-mm-dd',
    DateTimePicker1.Date) + '" ' + 'AND "' + FormatDateTime('yyyy-mm-dd',
    DateTimePicker2.Date) + '" ' + 'GROUP BY cprod ';
  DM.DoDatabaseQuery(qrFaltas, qry);
  RLReport1.Preview;
end;

procedure TFFaltas.FormActivate(Sender: TObject);
begin
  DateTimePicker1.Date := Date - 30;
  DateTimePicker2.Date := Date;
end;

end.
