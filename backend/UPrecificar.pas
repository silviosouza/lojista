unit UPrecificar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Mask, Vcl.DBCtrls, Vcl.StdCtrls,
  Vcl.Buttons, ACBrBase, ACBrEnterTab;

type
  TFPrecificar = class(TForm)
    Edit1: TEdit;
    Edit26: TEdit;
    Edit16: TEdit;
    btntsCancel: TBitBtn;
    Edit3: TEdit;
    btnSalvar: TBitBtn;
    Edit2: TEdit;
    GroupBox1: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Edit17: TEdit;
    Edit18: TEdit;
    Edit19: TEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    Edit25: TEdit;
    DBEdit15: TDBEdit;
    Label33: TLabel;
    Label32: TLabel;
    Label31: TLabel;
    Label26: TLabel;
    Label25: TLabel;
    Label24: TLabel;
    Label18: TLabel;
    Label17: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    DBEdit1: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure Edit26Exit(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    custov, precov: Real;
    procedure calcPV(Sender: TObject);
    procedure carregaValores;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPrecificar: TFPrecificar;

implementation

{$R *.dfm}

Uses UDM, UComum;

procedure TFPrecificar.Edit26Exit(Sender: TObject);
begin
  Edit1.Text := FloatToStr(custov);
  Edit2.Text := FloatToStr(precov);
  Edit3.Text := FloatToStr(custov * (StrToFloat(Edit26.Text) / 100));
end;

procedure TFPrecificar.Edit2Exit(Sender: TObject);
var
  mrgp, mrgv: Real;
begin
  if Edit2.Modified then
  begin
    precov := StrToFloat(Edit2.Text);
    if custov > 0 then
      mrgp := ((precov - custov) * 100) / custov;
    Edit26.Text := FormatFloat('#0.0000',mrgp);
    Edit3.Text := FloatToStr(custov * (StrToFloat(Edit26.Text) / 100));
    Edit1.Text := FloatToStr(custov);
  end;
end;

procedure TFPrecificar.FormCreate(Sender: TObject);
begin
  carregaValores;
  Edit1.OnChange := calcPV;
//  Edit2.OnChange := calcPV;
  Edit3.OnChange := calcPV;
//  Edit16.OnChange := calcPV;
  Edit17.OnChange := calcPV;
  Edit18.OnChange := calcPV;
  Edit19.OnChange := calcPV;
  Edit20.OnChange := calcPV;
  Edit21.OnChange := calcPV;
  Edit22.OnChange := calcPV;
  Edit23.OnChange := calcPV;
  Edit24.OnChange := calcPV;
  Edit25.OnChange := calcPV;
  Edit26.OnChange := calcPV;
end;

procedure TFPrecificar.FormShow(Sender: TObject);
begin
  carregaValores;
end;

procedure TFPrecificar.carregaValores;
var
 qry: String;
begin
  if DM.qrProEntrada.Active and (not DM.qrProEntrada.Eof) then
  begin
    DBEdit15.DataSource := DM.dsProEntrada;
//    Edit16.Text := FloatToStr(DM.qrProEntradavUnTrib.AsFloat);
    Edit17.Text := FloatToStr(DM.qrProEntradapcred_icms.Value);
    Edit18.Text := FloatToStr(DM.qrProEntradavcred_icms.Value);
    Edit19.Text := FloatToStr(DM.qrProEntradavicmsst.Value);
    Edit20.Text := FloatToStr(DM.qrProEntradapicmsst.Value);
    Edit21.Text := FloatToStr(DM.qrProEntradapfrete.Value);
    Edit22.Text := FloatToStr(DM.qrProEntradavfrete.Value);
    Edit23.Text := FloatToStr(DM.qrProEntradacusto_adic.Value);
    Edit24.Text := FloatToStr(DM.qrProEntradapipi.Value);
    Edit25.Text := FloatToStr(DM.qrProEntradavipi.Value);
    qry := 'SELECT p.mlv, p.custov, p.precov FROM produtos p '
      + ' INNER JOIN pro_for pf ON pf.pro_id = p.id'
      + ' WHERE pf.cProd = ' + QuotedStr(DM.qrProEntradacProd.AsString) ;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);
    Edit26.Text := FloatToStr(DM.FDQrySQL.FieldValues['mlv']);
    Edit1.Text := FloatToStr(DM.FDQrySQL.FieldValues['custov']);
    Edit2.Text := FloatToStr(DM.FDQrySQL.FieldValues['precov']);
  end;
end;


procedure TFPrecificar.btnSalvarClick(Sender: TObject);
var
  qry, status : String; proID:Integer;
begin
  qry := 'SELECT pro_id FROM pro_for WHERE cProd = ' +
    QuotedStr(DM.qrProEntradacProd.AsString);

  DM.DoDatabaseQuery(DM.FDQrySQL, qry);

  proID := DM.FDQrySQL.FieldValues['pro_id'];

  qry := 'BEGIN';
  DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

  qry := 'UPDATE pro_entrada SET pcred_icms = ' + TrocarSepDec(Edit17.Text,',','.') +
    ', vcred_icms = ' + TrocarSepDec(Edit18.Text,',','.') + ', picmsst = ' +
    TrocarSepDec(Edit20.Text,',','.') +
    ', vicmsst = ' + TrocarSepDec(Edit19.Text,',','.') + ', pfrete = ' +
    TrocarSepDec(Edit21.Text,',','.') +
    ', vfrete = ' + TrocarSepDec(Edit22.Text,',','.') + ', custo_adic = ' +
    TrocarSepDec(Edit23.Text,',','.') +
    ', pipi = ' + TrocarSepDec(Edit24.Text,',','.') + ', vipi = ' +
    TrocarSepDec(Edit25.Text,',','.') +
    ', vUnCom = ' + TrocarSepDec(DBEdit1.Text,',','.') + ', vUnTrib = ' +
    TrocarSepDec(DBEdit1.Text,',','.') + ' WHERE id = ' +
    DM.qrProEntradaid.AsString + ';';

  try
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    status := Se((DM.qrProfab_id.AsInteger = 0) or (DM.qrProcat_id.AsInteger = 0), 'P', 'L');

    qry := 'UPDATE produtos SET mlv = ' + TrocarSepDec(Edit26.Text,',','.') +
    ', custov = ' + TrocarSepDec(Edit1.Text,',','.') + ', precov = ' +
    TrocarSepDec(Edit2.Text,',','.') + ' WHERE id = ' + proID.ToString + ';';

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

//    DM.SpigConnection.Commit;
    qry := 'COMMIT;';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    Application.MessageBox('Concluído !', 'Precificação', MB_ICONINFORMATION);
    btnSalvar.Enabled := False;
  except
    on E: Exception do
    begin
      qry := 'ROLLBACK;';
      DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
      DM.SpigConnection.Rollback;
      Application.MessageBox(PChar('Houve problema ao gravar as informações: ' +
        E.Message), 'Falha na gravação', MB_ICONERROR);
    end;
  end;
    FormatSettings.DecimalSeparator := ',';
end;

procedure TFPrecificar.calcPV(Sender: TObject);
begin

  Edit1.Text := Se(Edit1.Text = '', '0,00', Edit1.Text);
  DBEdit1.Text := Se(DBEdit1.Text = '', '0,00', DBEdit1.Text);
  Edit17.Text := Se(Edit17.Text = '', '0,00', Edit17.Text);
  Edit18.Text := Se(Edit18.Text = '', '0,00', Edit18.Text);
  Edit19.Text := Se(Edit19.Text = '', '0,00', Edit19.Text);
  Edit20.Text := Se(Edit20.Text = '', '0,00', Edit20.Text);
  Edit21.Text := Se(Edit21.Text = '', '0,00', Edit21.Text);
  Edit22.Text := Se(Edit22.Text = '', '0,00', Edit22.Text);
  Edit23.Text := Se(Edit23.Text = '', '0,00', Edit23.Text);
  Edit24.Text := Se(Edit24.Text = '', '0,00', Edit24.Text);
  Edit25.Text := Se(Edit25.Text = '', '0,00', Edit25.Text);
  Edit26.Text := Se(Edit26.Text = '', '0,00', Edit26.Text);

  if DBEdit1.Text <> '' then
  begin

    if not EditVazio(Edit17) then
      if (StrToFloat(Edit17.Text) >= 0) then
        Edit18.Text :=
          FloatToStr((StrToFloat(DBEdit1.Text) * StrToFloat(Edit17.Text)) / 100);

    if not EditVazio(Edit21) then
      if (StrToFloat(Edit21.Text) >= 0) then
        Edit22.Text :=
          FloatToStr((StrToFloat(DBEdit1.Text) * StrToFloat(Edit21.Text)) / 100);

    if not EditVazio(Edit24) then
      if (StrToFloat(Edit24.Text) >= 0) then
        Edit25.Text :=
          FloatToStr((StrToFloat(DBEdit1.Text) * StrToFloat(Edit24.Text)) / 100);

    if not EditVazio(Edit20) then
      if (StrToFloat(Edit20.Text) >= 0) then
        Edit19.Text :=
          FloatToStr((StrToFloat(DBEdit1.Text) * StrToFloat(Edit20.Text)) / 100);

    custov := StrToFloat(DBEdit1.Text) - StrToFloat(Edit18.Text) +
      StrToFloat(Edit22.Text) + StrToFloat(Edit19.Text) +
      StrToFloat(Edit23.Text) + StrToFloat(Edit25.Text);

    precov := custov + (custov * (StrToFloat(Edit26.Text) / 100));

    btnSalvar.Enabled := True;
  end;

end;


end.
