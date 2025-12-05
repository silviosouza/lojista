unit UFechaCxa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, Vcl.Grids, Vcl.DBGrids,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Buttons,
  ShellApi, Vcl.Printers, RDprint;

type
  TFFechaCxa = class(TForm)
    mtCaixa: TFDMemTable;
    DBGrid1: TDBGrid;
    mtCaixaid: TIntegerField;
    mtCaixadescricao: TStringField;
    mtCaixavalor: TCurrencyField;
    dsMtCaixa: TDataSource;
    DBGrid2: TDBGrid;
    btnApurar: TBitBtn;
    mtCaixavlr_apurado: TCurrencyField;
    Label1: TLabel;
    lblTotal: TLabel;
    lblTotApurado: TLabel;
    btnFechar: TBitBtn;
    lblDif: TLabel;
    btnClose: TBitBtn;
    Memo1: TMemo;
    btnPrint: TBitBtn;
    RDprint1: TRDprint;
    procedure FormActivate(Sender: TObject);
    procedure btnApurarClick(Sender: TObject);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure mtCaixaCalcFields(DataSet: TDataSet);
    procedure dsMtCaixaUpdateData(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure mtCaixaAfterPost(DataSet: TDataSet);
    procedure mtCaixaAfterOpen(DataSet: TDataSet);
    procedure mtCaixaBeforePost(DataSet: TDataSet);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
    vDif, curTot, curTotApu: Real;
    sqlOriginal: String;
    bolRecalcular: Boolean;
    procedure Calcula;
    procedure FDQryCaixaAfterOpen(DataSet: TDataSet);
    procedure PrintFile(aFile: TFileName);
    procedure OnExit(Sender: TObject);
  public
    { Public declarations }
  end;

var
  FFechaCxa: TFFechaCxa;
  strQryCaixa: String;
  // procedure PrintFile(aFile : TFileName);

const
  MAX_LENGTH = 42;

implementation

{$R *.dfm}

Uses Ucomum, UMain;

procedure TFFechaCxa.btnFecharClick(Sender: TObject);
var
  qry: String;
begin

  if Application.MessageBox('REVISE OS DADOS INFORMADOS E CONFIRME ?',
    'Fechar Caixa', MB_ICONQUESTION + MB_YESNO + MB_DEFBUTTON2) = mrNo then
  begin
    DBGrid2.SetFocus;
    Exit;
  end;

  if curTotApu < curTot then
  begin
    if Application.MessageBox(PChar('Valor apurado menor que Valor Total! ' +
      #13 + 'Confirma ?'), 'ATENÇÃO!', MB_ICONWARNING + MB_YESNO +
      MB_DEFBUTTON2) = mrNo then
    begin
      DBGrid2.SetFocus;
      Exit;
    end;
  end;

  Memo1.Lines.Clear;
  Memo1.Lines.Add(textAlign(DM.qrConfig.FieldByName('emp_nome').AsString, 'C',
    ' ', MAX_LENGTH));
  Memo1.Lines.Add(textAlign('Fechamento do Caixa #' + DM.FDQryCaixa.FieldByName
    ('id').AsString, 'E', ' ', MAX_LENGTH));
  Memo1.Lines.Add(textAlign('Abertura: ' + DateToStr(DM.FDQryCaixa.FieldByName
    ('createdAt').AsDateTime) + ' ' + TimeToStr(DM.FDQryCaixa.FieldByName
    ('createdHr').AsDateTime), 'E', ' ', MAX_LENGTH));
  Memo1.Lines.Add(textAlign('Operador: ' + DM.FDQryCaixa.FieldByName('username')
    .AsString, 'E', ' ', MAX_LENGTH));
  Memo1.Lines.Add(StringOfChar('-', MAX_LENGTH));
  Memo1.Lines.Add(textAlign('Descrição', 'E', ' ', MAX_LENGTH));
  Memo1.Lines.Add(textAlign('       Valor     Apurado  Diferença ', 'E', ' ',
    MAX_LENGTH));
  Memo1.Lines.Add(StringOfChar('-', MAX_LENGTH));

  with mtCaixa do
  begin
    First;
    while not Eof do
    begin
      with DM, FDQrySQL, SQL do
      begin
        Close;
        Clear;

        Memo1.Lines.Add(mtCaixa.FieldByName('descricao').AsString);
        Memo1.Lines.Add(textAlign(FormatFloat('#,###,##0.00',
          mtCaixa.FieldByName('valor').AsFloat), 'D', ' ', 12) +
          textAlign(FormatFloat('#,###,##0.00',
          mtCaixa.FieldByName('vlr_apurado').AsFloat), 'D', ' ', 12) +
          textAlign(FormatFloat('#,###,##0.00',
          mtCaixa.FieldByName('vlr_apurado').AsFloat -
          mtCaixa.FieldByName('valor').AsFloat), 'D', ' ', 12));

        FormatSettings.DecimalSeparator := '.';

        qry := 'START TRANSACTION; INSERT INTO cxa_fechamento (cxa_id, pag_nome, '
          + 'pag_valor, apu_valor,apu_diferenca) VALUES (' +
          DM.FDQryCaixa.FieldByName('id').AsString + ', "' +
          mtCaixa.FieldByName('descricao').AsString + '", ' +
          mtCaixa.FieldByName('valor').AsString + ', ' +
          mtCaixa.FieldByName('vlr_apurado').AsString + ', ' +
          FloatToStr(mtCaixa.FieldByName('vlr_apurado').AsFloat -
          mtCaixa.FieldByName('valor').AsFloat) + ');';

        Savetofile('qry.sql');
        try
          DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
        except
          with DM, FDQrySQL, SQL do
          begin
            Close;
            Clear;
            Add('ROLLBACK;');
            ExecSQL;
          end;
          Exit;
        end;
        FormatSettings.DecimalSeparator := ',';

      end;
      Next;
    end;

    Memo1.Lines.Add(StringOfChar('-', MAX_LENGTH));
    Memo1.Lines.Add('Totais:');
    Memo1.Lines.Add(textAlign(FormatFloat('#,###,##0.00', curTot), 'D', ' ', 12)
      + textAlign(FormatFloat('#,###,##0.00', curTotApu), 'D', ' ', 12) +
      textAlign(FormatFloat('#,###,##0.00', vDif), 'D', ' ', 12));

    Memo1.Lines.Add(StringOfChar('-', MAX_LENGTH));
    Memo1.Lines.Add('Fechamento: ' + DateTimeToStr(Now));
    btnPrint.Enabled := Memo1.Lines.Count > 0;

  end;

  qry := ' UPDATE caixa SET closedAt = CURRENT_TIMESTAMP WHERE id = ' +
        DM.FDQryCaixa.FieldByName('id').AsString + '; COMMIT;';

  try
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
  except
    with DM, FDQrySQL, SQL do
    begin
      Close;
      Clear;
      Add('ROLLBACK;');
      ExecSQL;
    end;
    Exit;
  end;

  PrintFile('C:\Exemplos\ShowDelphi.txt');
  mtCaixa.EmptyDataSet;

  FMain.StatusBar1.Panels[1].Text := Se(DM.FDQryCaixa.RecordCount>0,
    'CAIXA ABERTO', 'CAIXA FECHADO');

  DM.FDQryCaixa.SQL.Text := sqlOriginal;
  DM.FDQryCaixa.Close;

  Close;
end;

procedure TFFechaCxa.btnPrintClick(Sender: TObject);
begin
  PrintFile('C:\Exemplos\ShowDelphi.txt');
end;

procedure TFFechaCxa.btnApurarClick(Sender: TObject);
var
  qry: String;
begin
  if DM.FDQryCaixa.Eof then
    Exit;

  curTot := 0;
  curTotApu := 0;
  qry := 'SELECT pf.nome, SUM(pmc.valor-pmc.vlr_desco - pmc.troco) val_forma ' +
    ' FROM pag_mov_cxa pmc ' + ' INNER JOIN cxa_mov cxm ON cxm.id = pmc.lcx_id '
    + ' inner join pag_forma pf ON pf.id = pmc.pag_id ' + ' WHERE cxm.cxa_id = '
    + IntToStr(DM.FDQryCaixa.FieldValues['id']) + ' GROUP BY pf.nome ' +
    ' ORDER BY pf.nome ';

  DM.DoDatabaseQuery(DM.qryPagMovCxa, qry);

  with DM, qryPagMovCxa do
  begin

    First;

    mtCaixa.Open;
    mtCaixadescricao.ReadOnly := False;
    mtCaixavalor.ReadOnly := False;
    mtCaixa.EmptyDataSet;
    mtCaixa.Append;
    mtCaixa.FieldValues['descricao'] := 'Fundo de caixa';
    mtCaixa.FieldValues['valor'] := DM.FDQryCaixa.FieldValues['vlr_fundo'];
    mtCaixa.FieldValues['vlr_apurado'] := 0;
    curTot := curTot + DM.FDQryCaixa.FieldValues['vlr_fundo'];
    mtCaixa.Post;

    if RecordCount > 0 then
    begin
      while not Eof do
      begin
        with mtCaixa do
        begin
          Append;
          FieldValues['descricao'] := qryPagMovCxa.FieldValues['nome'];
          FieldValues['valor'] := qryPagMovCxa.FieldValues['val_forma'];
          FieldValues['vlr_apurado'] := 0;
          curTot := curTot + mtCaixa.FieldByName('valor').AsFloat;
          Post;
        end;
        Next;
      end;
      DBGrid2.SetFocus;
      mtCaixa.First;
    end;
  end;

  qry := 'SELECT SUM(mcx_valor) mcx_vlr_subtotal ' + ' FROM cxa_mov ' +
    ' WHERE cxa_id = ' + IntToStr(DM.FDQryCaixa.FieldValues['id']) +
    ' AND lct_tipo = "D" ' + ' GROUP BY lct_tipo ' +
    ' ORDER BY lct_tipo, cxa_id, id ';

  DM.DoDatabaseQuery(DM.FDQryLancaCaixa, qry);

  with DM, FDQryLancaCaixa do
  begin
    First;
    if RecordCount > 0 then
    begin
      mtCaixa.Append;
      mtCaixa.FieldValues['descricao'] := 'Despesas';
      mtCaixa.FieldValues['valor'] := DM.FDQryLancaCaixa.FieldValues
        ['mcx_vlr_subtotal'];
      mtCaixa.FieldValues['vlr_apurado'] := 0;
      curTot := curTot + DM.FDQryLancaCaixa.FieldValues['mcx_vlr_subtotal'];
      mtCaixa.Post;

      mtCaixa.First;
      DBGrid2.SetFocus;
      mtCaixadescricao.ReadOnly := True;
      mtCaixavalor.ReadOnly := True;
    end;
  end;

end;

procedure TFFechaCxa.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    if mtCaixa.State in [dsInsert, dsEdit] then
      mtCaixa.Post
    else
      mtCaixa.Edit;
end;

procedure TFFechaCxa.dsMtCaixaUpdateData(Sender: TObject);
begin
  // Calcula;
end;

procedure TFFechaCxa.FormActivate(Sender: TObject);
var
  qry: String;
begin
  qry := 'SELECT cxa.id, cxa.createdAt, cxa.createdHr, cxa.vlr_fundo, '
    + 'cxa.ope_id, usr.username '
    + 'FROM caixa cxa INNER JOIN users usr ON usr.id = cxa.ope_id '
    + 'WHERE closedAt is null ORDER BY createdAt DESC ';

  with DM, FDQryCaixa, SQL do
  begin
    sqlOriginal := SQL.Text;
    AfterOpen := FDQryCaixaAfterOpen;
    DM.DoDatabaseQuery(DM.FDQryCaixa, qry);
  end;
  DM.qrConfig.Open;
end;

procedure TFFechaCxa.OnExit(Sender: TObject);
begin
  with DM, FDQryCaixa, SQL do
  begin
    Close;
    Clear;
    Text := sqlOriginal;
  end;
end;

procedure TFFechaCxa.mtCaixaAfterOpen(DataSet: TDataSet);
begin
  curTotApu := 0;
  vDif := 0;
  DBGrid2.SelectedField := mtCaixavlr_apurado;
  btnFechar.Enabled := True;
end;

procedure TFFechaCxa.mtCaixaAfterPost(DataSet: TDataSet);
begin
  curTotApu := curTotApu + Se(VarIsNull(mtCaixavlr_apurado.CurValue), 0,
    mtCaixavlr_apurado.CurValue);
  lblTotal.Caption := FormatFloat('#0.00', curTot);
  lblTotApurado.Caption := FormatFloat('#0.00', curTotApu);
  vDif := curTotApu - curTot;
  lblDif.Caption := FormatFloat('#0.00', curTotApu - curTot);
  lblDif.Color := Se(vDif < 0, clRed, clGreen);
  mtCaixa.Next;
  Application.ProcessMessages;
end;

procedure TFFechaCxa.mtCaixaBeforePost(DataSet: TDataSet);
begin
  if not VarIsNull(mtCaixavlr_apurado.OldValue) then
    if (mtCaixavlr_apurado.OldValue <> mtCaixavlr_apurado.CurValue) then
      curTotApu := curTotApu - mtCaixavlr_apurado.OldValue;
end;

procedure TFFechaCxa.mtCaixaCalcFields(DataSet: TDataSet);
begin
  // Calcula;
end;

procedure TFFechaCxa.Calcula;
var
  vDif: Real;
begin
  with mtCaixa do
  begin
    DisableControls;
    First;
    curTotApu := 0;
    while not Eof do
    begin
      curTotApu := curTotApu + mtCaixa.FieldByName('vlr_apurado').AsFloat;
      Next;
    end;
    lblTotal.Caption := FormatFloat('#0.00', curTot);
    lblTotApurado.Caption := FormatFloat('#0.00', curTotApu);
    vDif := curTotApu - curTot;
    lblDif.Caption := FormatFloat('#0.00', curTotApu - curTot);
    lblDif.Color := Se(vDif < 0, clRed, clGreen);
    EnableControls;
    Application.ProcessMessages;
  end;

end;

procedure TFFechaCxa.FDQryCaixaAfterOpen(DataSet: TDataSet);
begin
  btnApurar.Enabled := True;
end;

procedure TFFechaCxa.PrintFile(aFile: TFileName);
var
  Device: array [0 .. 255] of Char;
  Driver: array [0 .. 255] of Char;
  Port: array [0 .. 255] of Char;
  S: string;
  hDeviceMode: THandle;
  X, Y, I: Integer;
  pagHeight: Integer;
begin
  // Selecione uma impresora, neste caso é a padrão.
  with Printer do
  begin
    PrinterIndex := -1;
    GetPrinter(Device, Driver, Port, hDeviceMode);
    { S := Format('"%s" "%s" "%s"', [Device, Driver, Port]);
      ShellExecute(Application.Handle, 'printto', PChar(aFile),
      PChar(S), nil, SW_HIDE); }
    Title := 'MAC Ferragens';

    SelecionarImpressoraEspecifica('POS-58');

    BeginDoc;
    Printer.Canvas.Pen.Width := 10;
    // Printer.Canvas.Font.Name := 'Times New Roman';
    Printer.Canvas.Font.Size := 9;
    Y := 20;
    X := 0;
    I := 0;
    for I := 0 to Memo1.Lines.Count - 1 do
    begin
      // Canvas.TextRect(Rect(X, Y, PageWidth-margin, PageHeight-margin),
      // Canvas.TextRect(Rect(X, Y, PageWidth-margin, pagHeight),X, Y, Memo1.Lines[I]);
      Canvas.TextOut(X, Y, Memo1.Lines[I]);
      // x := X - Printer.Canvas.Font.Height + 5;
      Y := Y + 30;
    end;
    Y := Y + 50;
    Canvas.TextOut(X, Y, StringOfChar('-', MAX_LENGTH));
    EndDoc;
  end;
end;

end.

{
  01/11/25 - Implantada a seleção de impressora específica para os cupons.
}
