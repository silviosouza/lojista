unit UDlgDigitaInventario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, ACBrBase, ACBrEnterTab;

type
  TFDlgDigitaInventario = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label3: TLabel;
    Edit3: TEdit;
    FDQuery1: TFDQuery;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtn2Click(Sender: TObject);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FDlgDigitaInventario: TFDlgDigitaInventario;
  proID: Integer;
  proEAN: String;

implementation

{$R *.dfm}

Uses UDM, UComum;

procedure TFDlgDigitaInventario.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TFDlgDigitaInventario.BitBtn2Click(Sender: TObject);
var
  qry:String; saldoAnterior, saldoAtualizado: Real; jaDigitado: Boolean;
  jaDigID: Integer; jaDigRet: Shortint;
begin
  jaDigitado := False;

  if Edit3.Text = '' then
    Abort;

  if Application.MessageBox('Confirma digitação do produto ?',
    'Inventário individual', MB_ICONQUESTION) = mrNo then
    Abort;

  qry := 'SELECT * FROM pro_estoque WHERE pro_id = ' + proID.ToString;
  DM.DoDatabaseQuery(DM.FDQrySQL, qry);
  if DM.FDQrySQL.Eof then
  begin
    qry := 'INSERT INTO pro_estoque (pro_id, estoque_id) VALUES (' +
    proID.ToString + ',1)' ;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    qry := 'SELECT * FROM pro_estoque WHERE pro_id = ' + proID.ToString;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);

  end;

  saldoAnterior := Se(VarIsNull(DM.FDQrySQL.FieldValues['pro_saldo']),0,
    DM.FDQrySQL.FieldValues['pro_saldo']);

  qry := 'SELECT * FROM pro_inventario WHERE pro_id = ' + proID.ToString +
    ' OR pro_ean = ' + proID.ToString + ' AND CURDATE() = createdAt';
  DM.DoDatabaseQuery(DM.FDQrySQL, qry);
  if not DM.FDQrySQL.Eof then
  begin
    jaDigitado := True;
    jaDigID := DM.FDQrySQL.FieldValues['id'];
    jaDigRet := Application.MessageBox('Já existe uma digitação para este produto ! Adicionar ?',
      'Inventário individual', MB_ICONQUESTION+MB_YESNOCANCEL);
    if jaDigRet = mrCancel then
      Abort;
  end;

  qry := 'BEGIN ';
  DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

  saldoAtualizado := StrToFloat(Edit3.Text);

  try
    if not jaDigitado then
      qry := 'INSERT INTO pro_inventario (pro_id, pro_ean, pro_qtd_anterior, ' +
        ' pro_qtd, createdAt) VALUES (' +
        proID.ToString + ', ' + QuotedStr(proEAN) + ', ' + FloatToStr(saldoAnterior) +
        ', ' + QuotedStr(Edit3.Text) + ', NOW());'
    else
    begin
      qry := 'UPDATE pro_inventario SET pro_qtd_anterior = ' + FloatToStr(saldoAnterior);
      if jaDigRet = mrYes then
      begin
        qry := qry + ' ,pro_qtd = pro_qtd + ' + QuotedStr(Edit3.Text) + ', createdAt = NOW() ';
        saldoAtualizado := saldoAnterior + StrToFloat(Edit3.Text);
      end
      else if jaDigRet = mrNo then
      begin
        qry := qry + ' ,pro_qtd = ' + QuotedStr(Edit3.Text) + ', createdAt = NOW() ';
        saldoAtualizado := StrToFloat(Edit3.Text);
      end;
      qry := qry + ' WHERE id = ' + jaDigID.ToString;
    end;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    qry := 'UPDATE pro_estoque SET pro_saldo = ' + FloatToStr(saldoAtualizado) +
      ' WHERE estoque_id = 1 AND pro_id = ' + proID.ToString ;

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    qry := 'COMMIT; ';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    Edit1.Clear;
    Edit2.Clear;
    Edit3.Clear;
    Edit1.SetFocus;
    ShowMessage('Saldo de estoque atualizado com sucesso !');
  except
    qry := 'ROLLBACK; ';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    ShowMessage('Problema ao atualizar o saldo de estoque !');
  end;

end;

procedure TFDlgDigitaInventario.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9',',',#8]) then
  begin
    Key := #0;
    Exit;
  end;

end;

procedure TFDlgDigitaInventario.FormActivate(Sender: TObject);
begin
  Edit1.SetFocus;
end;

procedure TFDlgDigitaInventario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  qry:String;
begin

  if Edit1.Text = '' then
    Exit;
  if Key = VK_RETURN then
  begin
    qry := 'SELECT * FROM produtos WHERE ' + Se(Length(Edit1.Text) <= 13,
      'id', 'ean') + ' = ' + QuotedStr(Edit1.Text) ;
    DM.DoDatabaseQuery(FDQuery1, qry);
    if not FDQuery1.Eof then
    begin
      Edit2.Text := FDQuery1.FieldValues['nome'];
      proID := FDQuery1.FieldValues['id'];
      proEAN := FDQuery1.FieldValues['ean'];
      Edit3.SetFocus;
    end;
  end;
end;

end.
