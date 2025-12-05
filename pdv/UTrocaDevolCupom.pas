unit UTrocaDevolCupom;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, UDM, Vcl.StdCtrls, Vcl.ValEdit, Vcl.ButtonGroup, UCaixa,
  UPrincipal, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFTrocaDevolCupom = class(TForm)

    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Panel2: TPanel;
    bTroca: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    bDevol: TButton;
    tItens: TFDMemTable;
    tItenspro_id: TIntegerField;
    tItenspro_qtd: TFloatField;
    tItenssubtotal: TFloatField;
    dbgItens: TDBGrid;
    dsItens: TDataSource;
    tItensid: TIntegerField;
    tItensnome: TStringField;
    tItenspreco: TFloatField;
    tItensvlr_desco: TFloatField;
    tItensun: TStringField;
    tItensapr_id: TIntegerField;
    procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid2CellClick(Column: TColumn);
    procedure bTrocaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    function sumTotal: Real;
    function FindRow(sg: TStringGrid; sTexto: String; iCol: Integer;
      var iRow: Integer): Boolean;
    procedure DeleteRow(sg: TStringGrid; var iRow: Integer);
    procedure repoeEstoque(Acao: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FTrocaDevolCupom: TFTrocaDevolCupom;

implementation

Uses UMain, UCupom;
{$R *.dfm}

procedure TFTrocaDevolCupom.bTrocaClick(Sender: TObject);
var
  I: Integer;
  strQry, sNomeCliente: String;
  vlrTotal: Currency;
begin

  if tItens.RecordCount = 0 then
  begin
    DBGrid2.SetFocus;
    ShowMessage('Lista de itens está vazia !');
    Abort;
  end;

  FormatSettings.DecimalSeparator := '.';

  repoeEstoque(TButton(Sender).Caption);

  if not DM.FDqryCaixa.Active then
  begin
    DM.FDqryCaixa.ParamByName('ope_id').Value := FPrincipal.iOperador;
    DM.FDqryCaixa.Active := True;
  end;
  if DM.FDqryCaixa.RecordCount = 0 then
  begin
    // Abrir caixa
    if FCaixa = nil then
      Application.CreateForm(TFCaixa, FCaixa);
    FCaixa.Show;
  end;


  with DM do
  begin
    strQry := 'INSERT INTO cxa_mov (cxa_id, lct_tipo, mcx_valor, mcx_pago, '
    + 'mcx_historico) VALUES (' + IntToStr(FDqryCaixa.FieldValues['id']) + ', "D", '
    + FloatToStr(sumTotal * -1) + ', ' + FloatToStr(sumTotal * -1) +
    ', "DEVOLUÇÃO DE MERCADORIA(S) REF. CUPOM # ' +
    IntToStr(FDQryCabMov.FieldValues['id']) + '")';

    DoDatabaseQuery(FDQryLancaCaixa, strQry, True);

  end;

  vlrTotal := sumTotal;

  FormatSettings.DecimalSeparator := ',';

  if FCupom = nil then
    Application.CreateForm(TFCupom, FCupom);

  FCupom.RLLabel48.Caption := tItens.RecordCount.ToString;
  FCupom.RLLabel42.Caption := CurrToStr(vlrTotal);
  FCupom.RLLabel57.Caption := CurrToStr(vlrTotal);
  FCupom.RLLabel32.Caption := TButton(Sender).Caption;
  FCupom.RLLabel68.Caption := 'Cupom/NF referenciado: # ' +
    IntToStr(DBGrid1.DataSource.DataSet.FieldValues['id']);
  if TButton(Sender).Caption = '&Troca' then
  begin
    { Imprimir Nota de Crédito }
    FCupom.RLLabel51.Caption := 'NOTA DE CRÉDITO';
    FCupom.RLBand10.RemoveControl(FCupom.RLRichText1);
    FCupom.RLBand10.RemoveControl(FCupom.RLLabel38);
    FCupom.RLBand10.RemoveControl(FCupom.RLLabel39);
    FCupom.RLBand10.Height := 41;
    FCupom.RLReport2.Prepare;
    FCupom.RLReport2.Preview;
  end
  else { Devolução }
  begin
    { Imprimir Recibo }
    if Application.MessageBox('Imprimir RECIBO ?', 'Impressão de Recibo',
      MB_YESNO) = mrYes then
    begin
      InputQuery('Nome do Cliente', 'Informe o Nome do Cliente', sNomeCliente);
      FCupom.RLLabel51.Caption := 'Dinheiro';
      FCupom.RLRichText1.Lines.Text := 'Recebemos de MAC Ferragens & Acessórios'
        + ' a importância de ' + CurrToStr(vlrTotal) +
        ' referente à devolução da(s) ' + 'mercadoria(s) relacionada(s) acima.';
      FCupom.RLLabel39.Caption := 'Consumidor: ' + sNomeCliente;
      FCupom.RLReport2.Preview;
    end;
  end;

  { Zera tItens }
  tItens.EmptyDataSet;
  DM.FDQryProMov.Refresh;

end;

function TFTrocaDevolCupom.sumTotal: Real;
var
  rTot: Real;
begin
  rTot := 0;
  with tItens do
  begin
    DisableControls;
    First;
    while not Eof do
    begin
      rTot := rTot + tItenssubtotal.Value;
      Next;
    end;
    EnableControls;
  end;
  Result := rTot;
end;

function TFTrocaDevolCupom.FindRow(sg: TStringGrid; sTexto: String;
  iCol: Integer; var iRow: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to sg.RowCount - 1 do
  begin
    if (sg.Cells[iCol, I] = sTexto) then
    begin
      iRow := I;
      Result := True;
    end;
  end;

end;

procedure TFTrocaDevolCupom.FormCreate(Sender: TObject);
begin
  tItens.Open;
  tItens.EmptyDataSet;
end;

procedure TFTrocaDevolCupom.DeleteRow(sg: TStringGrid; var iRow: Integer);
begin
end;

procedure TFTrocaDevolCupom.DBGrid2CellClick(Column: TColumn);
var
  iRow: Integer;
begin
  if DBGrid2.DataSource.DataSet.RecordCount <= 0 then
    Exit;

  if DBGrid2.SelectedField.FieldName = 'botao' then
  begin
    // ListBox1.Items.Add(DBGrid2.DataSource.DataSet.FieldValues['produto']);
    iRow := 0;

    with tItens do
    begin
      if Locate('pro_id; apr_id', VarArrayOf(
      [DBGrid2.DataSource.DataSet.FieldValues['pro_id'],
      DBGrid2.DataSource.DataSet.FieldValues['apr_id']]), [])
      then
        Delete
      else
      begin
        if DBGrid2.DataSource.DataSet.FieldValues['status'] < 1 then
        begin
          Insert;
          tItenspro_id.Value := DBGrid2.DataSource.DataSet.FieldValues
            ['pro_id'];
          tItenspro_qtd.Value := DBGrid2.DataSource.DataSet.FieldValues
            ['pro_qtd'];
          tItenspreco.Value := DBGrid2.DataSource.DataSet.FieldValues
            ['pro_preco'];
          tItenssubtotal.Value := DBGrid2.DataSource.DataSet.FieldValues
            ['subtotal'];
          tItensid.Value := DBGrid2.DataSource.DataSet.FieldValues['id'];
          tItensnome.Value := DBGrid2.DataSource.DataSet.FieldValues['produto'];
          tItensvlr_desco.Value := DBGrid2.DataSource.DataSet.FieldValues
            ['pro_vlr_desc'];
          tItensun.Value := DBGrid2.DataSource.DataSet.FieldValues['un'];
          Post;
        end
        else
          Application.MessageBox('Item indisponível para esta operação !',
            'Item indisponível', MB_ICONWARNING);
      end;
    end;

    DBGrid2.SelectedIndex := DBGrid2.SelectedIndex - 1;
  end;
end;

procedure TFTrocaDevolCupom.DBGrid2DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  BUTTON: Integer;
  R: TRect;
  bcolor: TColor;
  // lpString : String;
begin
  if Column.FieldName = 'botao' then
  begin
    DBGrid2.Canvas.FillRect(Rect);
    BUTTON := 0;
    R := Rect;
    InflateRect(R, -1, -1); // Diminue o tamanho do Botão
    DrawFrameControl(DBGrid2.Canvas.Handle, R, BUTTON, BUTTON or BUTTON);
    bcolor := DBGrid2.Canvas.Brush.Color; // guarda a cor de fundo original
    DBGrid2.Canvas.Brush.Color := clBtnFace; // muda a cor de fundo
    // lpString := IntToStr(DBGrid2.DataSource.DataSet.FieldValues['pro_id']);
    DrawText(DBGrid2.Canvas.Handle, ' +/- ', 5, R, DT_VCENTER or DT_CENTER);
    DBGrid2.Canvas.Brush.Color := bcolor; // devolve a cor original
  end;
end;

procedure TFTrocaDevolCupom.repoeEstoque(Acao: String);
var
  pro_estoque_id: Integer;
  Sta: TStatusProMov;
  qry: String;
begin
  try
    Sta := FMain.iif(Acao = '&Troca', Trocado, Devolvido);
    with DM, FDQrySQL, SQL do
    begin
      tItens.First;
      while not tItens.Eof do
      begin
        Close;
        Clear;
        Add('SELECT id FROM pro_estoque WHERE pro_id = ' +
          tItenspro_id.AsString);
        Open;
        if FDQrySQL.Eof then
        begin
          Close;
          Clear;
          Add('START TRANSACTION; INSERT INTO pro_estoque (pro_id, ' +
            'estoque_id, pro_saldo, exibir_na_venda) ' + ' VALUES (' +
            tItenspro_id.AsString + ', 1, ' + tItenspro_qtd.AsString +
            ',1); COMMIT;');
        end
        else
        begin
          pro_estoque_id := FieldValues['id'];
          Close;
          Clear;
          Add('START TRANSACTION; UPDATE pro_estoque SET pro_id = ' +
            tItenspro_id.AsString + ', estoque_id = 1, pro_saldo = pro_saldo + '
            + tItenspro_qtd.AsString + ', exibir_na_venda = 1 WHERE id = ' +
            IntToStr(pro_estoque_id) + '; UPDATE pro_mov SET status = ' +
            IntToStr(Integer(Sta)) + ' WHERE id = ' +
            IntToStr(tItens.FieldValues['id']) + '; COMMIT;');
        end;
        ExecSQL;
        tItens.Next;
      end;

    end;
  Except
    on E: Exception do
    begin
      with DM, FDQrySQL, SQL do
      begin
        Close;
        Clear;
        Add('ROLLBACK;');
        ExecSQL;
        raise Exception.Create('Erro: ' + E.Message);
      end;
    end;
  end;
end;

end.
