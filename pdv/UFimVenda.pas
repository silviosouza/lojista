unit UFimVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Printers,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, ACBrBase,
  ACBrEnterTab, Vcl.ExtCtrls, Vcl.Buttons, RLReport, Vcl.Imaging.pngimage,
  Data.DB, Vcl.Grids, Vcl.DBGrids, RLPrinters, PrintersCombo;

type
  TFFimVenda = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    DBLookupComboBox3: TDBLookupComboBox;
    Label3: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    Bevel1: TBevel;
    Label4: TLabel;
    EdValTotal: TEdit;
    Label5: TLabel;
    EdValPago: TEdit;
    Label6: TLabel;
    EdValTroco: TEdit;
    sbNewCustomer: TSpeedButton;
    Label7: TLabel;
    EdDesco: TEdit;
    Label8: TLabel;
    EdValLiq: TEdit;
    EdValDesco: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    EdSaldoPagar: TEdit;
    DBGrid1: TDBGrid;
    Label11: TLabel;
    EdValRec: TEdit;
    btnPrint: TButton;
    sbEnableDesco: TSpeedButton;
    cbFormaPag: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label12: TLabel;
    EdValEntrega: TEdit;
    sbEntrega: TSpeedButton;
    cbFin: TComboBox;
    cbPes: TComboBox;
    procedure FormActivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure sbNewCustomerClick(Sender: TObject);
    procedure EdDescoKeyPress(Sender: TObject; var Key: Char);
    procedure EdValDescoKeyPress(Sender: TObject; var Key: Char);
    procedure EdValDescoExit(Sender: TObject);
    procedure EdDescoExit(Sender: TObject);
    procedure DBLookupComboBox1Exit(Sender: TObject);
    procedure EdValRecExit(Sender: TObject);
    procedure EdValRecKeyPress(Sender: TObject; var Key: Char);
    procedure btnPrintClick(Sender: TObject);
    procedure sbEnableDescoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cbFormaPagSelect(Sender: TObject);
    procedure cbFormaPagExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure EdValEntregaKeyPress(Sender: TObject; var Key: Char);
    procedure EdValEntregaExit(Sender: TObject);
    procedure EdValRecKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sbEntregaClick(Sender: TObject);
    procedure cbPesExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure EdValDescoAtualiza(Sender: TObject);
    procedure EdDescoAtualiza(Sender: TObject);
    procedure EdValRecAtualiza(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFimVenda: TFFimVenda;
  numTexto, numDescoTexto, numPagoTexto, numEntrega: String;
  iLastInsertID: Integer;
  arFormaPAg : array of array of String;
  strCred, chrCred : String;

implementation

Uses UDM, UCart, UCaixa, UMain, UNewCustomer, UCupom, UPrincipal, UComum;
{$R *.dfm}

procedure TFFimVenda.Button1Click(Sender: TObject);
begin

  //
end;

procedure TFFimVenda.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFFimVenda.cbFormaPagExit(Sender: TObject);
begin
  strCred := cbFormaPag.Items[cbFormaPag.ItemIndex];
  chrCred := Copy(strCred,Pos('=',strCred)+1,1);
end;

procedure TFFimVenda.cbFormaPagSelect(Sender: TObject);
begin
  if cbFormaPag.ItemIndex <= 0 then
  begin
    Application.MessageBox('Selecione uma forma de pagamento.',
      'Forma de pagamento', MB_ICONWARNING);
    cbFormaPag.SetFocus;
    Abort;
  end;
  DM.FDQryFPagto.Locate('nome', Copy(cbFormaPag.Items[cbFormaPag.ItemIndex],1,
      Length(cbFormaPag.Items[cbFormaPag.ItemIndex])-2),
    [loCaseInsensitive]);
end;

procedure TFFimVenda.EdDescoKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdDesco.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8]) then
  begin
    numTexto := '0,00';
    EdDesco.Clear;
  end;
  numTexto.Insert(numTexto.Length + 1, Key);
  Key := #0;
  if Length(numTexto) >= 2 then
  begin
    numTexto := numTexto.Remove(Pos(',', numTexto) - 1, 1);
    numTexto.Insert(numTexto.Length - 2, ',');
  end;
  // EdDesco.Clear;
  EdDesco.Text := numTexto;

end;

procedure TFFimVenda.EdValRecExit(Sender: TObject);
begin
  if (EdValRec.Text <> '') and (StrToFloat(EdValRec.Text) > 0) then
  begin
    if (StrToFloat(EdSaldoPagar.Text) < StrToFloat(EdValRec.Text)) and
      (DM.FDQryFPagto.FieldValues['id'] <> 1) then
    begin
      Application.MessageBox('Verifique o valor digitado !', 'Valor recebido',
        MB_ICONWARNING);
      EdValRec.Text := '0,00';
      numPagoTexto := '';
      Abort;
    end;

    if StrToFloat(EdSaldoPagar.Text) > 0 then
    begin
      if StrToFloat(EdValRec.Text) > 0 then
      begin
        with DM.FDMTMovXPag do
        begin
          EdValRecAtualiza(Sender);

          Append;
          FieldValues['mov_id'] := FMain.cart_id;
          FieldValues['pag_id'] := DM.FDQryFPagto.FieldValues['id'];
          FieldValues['pag_descricao'] := DM.FDQryFPagto.FieldValues['nome'];
          FieldValues['pag_valor'] := StrToFloat(EdValRec.Text);
          FieldValues['troco'] := StrToFloat(EdValTroco.Text);
          Post;
        end;
      end;
      EdValRec.Text := '0,00';
      numPagoTexto := '';
    end;
  end
  else
    if StrToFloat(EdSaldoPagar.Text) > 0 then
    begin
      Application.MessageBox('Digite o valor recebido !', 'Valor recebido',
        MB_ICONWARNING);
      Abort;
    end;

end;

procedure TFFimVenda.EdValRecAtualiza(Sender: TObject);
begin
  if EdValPago.Text = '' then
  begin
    EdValRec.Text := '0';
    EdValRec.SelStart := 0;
    EdValRec.SelLength := 1;
  end;

  EdValPago.Text := FormatFloat('##0.00', StrToFloat(EdValPago.Text) +
    StrToFloat(EdValRec.Text));

  if (StrToFloat(EdValLiq.Text) - StrToFloat(EdValPago.Text)) <= 0 then
    EdSaldoPagar.Text := '0,00'
  else
    EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValLiq.Text) +
      StrToFloat(EdValEntrega.Text) - StrToFloat(EdValPago.Text));

  if (DM.FDQryFPagto.FieldValues['id'] = 1) then
  begin
    EdValTroco.Text := FormatFloat('##0.00', StrToFloat(EdValPago.Text) -
      StrToFloat(EdValLiq.Text) - StrToFloat(EdValEntrega.Text));
    EdValTroco.Font.Color := FMain.iif(StrToFloat(EdValTroco.Text) > 0,
      clGreen, clRed);
  end;

  BitBtn1.Enabled := (StrToFloat(EdSaldoPagar.Text) = 0);
  btnPrint.Enabled := (StrToFloat(EdSaldoPagar.Text) = 0);

  if BitBtn1.Enabled then
    BitBtn1.SetFocus;

  if not(StrToFloat(EdSaldoPagar.Text) = 0) then
  begin
    cbFormaPag.ItemIndex := 0;
    cbFormaPag.SetFocus;
  end;
end;

procedure TFFimVenda.EdValRecKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_DELETE, 8]) then
  begin
    numPagoTexto := '0,00';
    EdValRec.Clear;
  end;
  EdValRec.Text := numPagoTexto;
end;

procedure TFFimVenda.EdValRecKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_ESCAPE)]) then
    Abort;
  if CharInSet(Key, [#8]) then
  begin
    numPagoTexto := '0,00';
    EdValRec.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    numPagoTexto.Insert(numPagoTexto.Length + 1, Key);
  Key := #0;
  if Length(numPagoTexto) >= 2 then
  begin
    numPagoTexto := numPagoTexto.Remove(Pos(',', numPagoTexto) - 1, 1);
    numPagoTexto.Insert(numPagoTexto.Length - 2, ',');
  end;
  if numPagoTexto = '' then
  begin
    numPagoTexto := '0,00';
    EdValRec.Clear;
  end;
  EdValRec.Text := numPagoTexto;
end;

procedure TFFimVenda.EdValDescoKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(EdValDesco.Text) = 0 then
    numDescoTexto := '';
  numDescoTexto.Insert(numDescoTexto.Length + 1, Key);
  Key := #0;
  if Length(numDescoTexto) >= 2 then
  begin
    numDescoTexto := numDescoTexto.Remove(Pos(',', numDescoTexto) - 1, 1);
    numDescoTexto.Insert(numDescoTexto.Length - 2, ',');
  end;
  EdValDesco.Clear;
  EdValDesco.Text := numDescoTexto;

end;

procedure TFFimVenda.EdValEntregaExit(Sender: TObject);
begin
  if StrToFloat(EdValEntrega.Text) > 0 then
    EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValLiq.Text) +
      StrToFloat(EdValEntrega.Text) - StrToFloat(EdValPago.Text));
end;

procedure TFFimVenda.EdValEntregaKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdValEntrega.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8])
  then
  begin
    numEntrega := '0,00';
    EdValEntrega.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    numEntrega.Insert(numEntrega.Length + 1, Key);
  Key := #0;
  if Length(numEntrega) >= 2 then
  begin
    numEntrega := numEntrega.Remove(Pos(',', numEntrega) - 1, 1);
    numEntrega.Insert(numEntrega.Length - 2, ',');
  end;
  EdValEntrega.Text := numEntrega;

end;

procedure TFFimVenda.FormActivate(Sender: TObject);
var i:Integer; qry: String;
begin
  cbFormaPag.SetFocus;
  EdValTotal.Text := FormatFloat('##0.00', FCart.total);
  EdValLiq.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text));
  EdValEntrega.Text := '0,00';
  EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text));
  with DM, FDQryFPagto do
  begin
    Open();
    First;

    SetLength(arFormaPag, RecordCount);
    i := 0;

    cbFormaPag.Items.Clear;
    cbFormaPag.Items.Add(' ');

    while not eof do
    begin
//      cbFormaPag.Items.Add(FieldByName('nome').Value);
      cbFormaPag.Items.AddPair(FieldByName('nome').Value, FieldByName('crediario').Value);
      Next;
      Inc(i);
    end;
    // Close;
    arFormaPag := nil;
  end;

  qry := 'SELECT nome, id FROM pessoas ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryConsumidor,qry);
  with DM.FDQryConsumidor do
  begin
    First;
    cbPes.Clear;
    while not eof do
    begin
      cbPes.Items.Add(FieldValues['nome']);
      Next;
    end;
    cbPes.Text := 'VENDA BALCAO';
  end;

  qry := 'SELECT nome, id FROM nat_mov ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryFin,qry);
  with DM.FDQryFin do
  begin
    First;
    cbFin.Clear;
    while not eof do
    begin
      cbFin.Items.Add(FieldValues['nome']);
      Next;
    end;
    cbFin.Text := 'Venda';
  end;
  with DM.FDMTMovXPag do
  begin
    Close;
    Open;
    EmptyDataSet;
  end;
{  if FCupom = nil then
    Application.CreateForm(TFCupom, FCupom);}
end;

procedure TFFimVenda.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  EdValPago.Text := '0,00';
  cbFormaPag.ItemIndex := 0;
  EdValTroco.Text := '0,00';
  EdValEntrega.Text := '0,00';
end;

procedure TFFimVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_ESCAPE = Key then
  begin
    numTexto := '';
    numDescoTexto := '';
    numPagoTexto := '';
    EdDesco.Text := '0,00';
    EdValDesco.Text := '0,00';
    EdValPago.Text := '0,00';
    EdValLiq.Text := '0,00';
    EdValEntrega.Text := '0,00';
    EdValTroco.Text := '0,00';
    if EdDesco.Enabled then
      EdDesco.SetFocus;
    Close;
  end;
end;

procedure TFFimVenda.FormShow(Sender: TObject);
var i:Integer; qry:String;
begin
  cbFormaPag.SetFocus;
  EdValTotal.Text := FormatFloat('##0.00', FCart.total);
  EdValLiq.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text));
  EdValEntrega.Text := '0,00';
  EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text));
  with DM, FDQryFPagto do
  begin
    Open();
    First;

    SetLength(arFormaPag, RecordCount);
    i := 0;

    cbFormaPag.Items.Clear;
    cbFormaPag.Items.Add(' ');

    while not eof do
    begin
//      cbFormaPag.Items.Add(FieldByName('nome').Value);
      cbFormaPag.Items.AddPair(FieldByName('nome').Value, FieldByName('crediario').Value);
      Next;
      Inc(i);
    end;
    // Close;
    arFormaPag := nil;
  end;

  qry := 'SELECT nome, id FROM pessoas ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryConsumidor,qry);

  qry := 'SELECT nome, id FROM nat_mov ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryFin,qry);
  with DM.FDMTMovXPag do
  begin
    Close;
    Open;
    EmptyDataSet;
  end;
  if FCupom = nil then
    Application.CreateForm(TFCupom, FCupom);
  cbFin.Text := 'Venda';
  cbPes.Text := 'Venda';
end;

procedure TFFimVenda.sbEnableDescoClick(Sender: TObject);
begin
  if FCart.bolTemDescItem then
  begin
    EdDesco.Enabled :=
      (Application.MessageBox
      (PChar('Este Orçamento já possui itens com desconto.' + #13 +
      'A concessão do desconto no cupom, eliminará o(s) desconto(s) concedido(s) no(s) item(ns).'
      + #13 + 'Confirma ?'), 'Desconto no cupom',
      MB_YESNO + MB_ICONQUESTION) = mrYes);
    if EdDesco.Enabled then
    begin
      with DM.FDQrySQL, SQL do
      begin
        Close;
        Clear;
        Add('UPDATE carrinho_itens SET per_desco = 0, vlr_desco = 0 WHERE cart_id = '
          + FMain.cart_id.ToString);
        ExecSQL;
      end;
      EdValDesco.Enabled := EdDesco.Enabled;
      EdDesco.SetFocus;
      Close;
    end;
  end
  else
  begin
    EdDesco.Enabled := True;
    EdValDesco.Enabled := EdDesco.Enabled;
    EdDesco.SetFocus;
  end;
end;

procedure TFFimVenda.sbNewCustomerClick(Sender: TObject);
begin
  if FNewCustomer = nil then
    Application.CreateForm(TFNewCustomer, FNewCustomer);
  FNewCustomer.Show;
end;

procedure TFFimVenda.sbEntregaClick(Sender: TObject);
begin
  EdValEntrega.Enabled := not EdValEntrega.Enabled;
  if EdValEntrega.Enabled then
    EdValEntrega.SetFocus;
end;

procedure TFFimVenda.EdValDescoAtualiza(Sender: TObject);
var
  perDesco: Real;
begin
  if EdValDesco.Text = '' then
  begin
    EdValDesco.Text := '0';
    // EdDesco.Text := '0';
    // numDescoTexto := '';
    // numTexto := '';
    EdValDesco.SelStart := 0;
    EdValDesco.SelLength := 1;
  end;
  perDesco := StrToFloat(EdValDesco.Text) / StrToFloat(EdValTotal.Text) * 100;
  EdDesco.Text := FormatFloat('##0.00', perDesco);
  EdValLiq.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text) -
    StrToFloat(EdValDesco.Text));
  EdValDesco.Text := FormatFloat('##0.00', StrToFloat(EdValDesco.Text));
  EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValLiq.Text) +
    StrToFloat(EdValEntrega.Text) - StrToFloat(EdValPago.Text));
end;

procedure TFFimVenda.BitBtn1Click(Sender: TObject);
var
  iCxaMovID: Integer; qtdBaixar: Real;
begin

  if not DM.FDqryCaixa.Active then
  begin
    DM.FDqryCaixa.ParamByName('ope_id').AsInteger := FPrincipal.iOperador;
    DM.FDqryCaixa.Active := True;
  end;

  if DM.FDqryCaixa.RecordCount = 0 then
  begin
    // Abrir caixa
    if FCaixa = nil then
      Application.CreateForm(TFCaixa, FCaixa);
    FCaixa.ShowModal;
  end;

  FormatSettings.DecimalSeparator := '.';

  try
    // Fecha orcamento e insere venda/movimento

    with DM, FDQrySQL, SQL do
    begin
      Close;
      Clear;
      Add('START TRANSACTION;');
      Add('INSERT INTO cab_mov (nat_mov, user_id, pes_id, per_desco, ' +
        'vlr_desco) VALUES (2,' + IntToStr(FPrincipal.iOperador) + ', ' +
        IntToStr(DM.FDQryCart.FieldValues['pes_id']) + ', ' +
        // IntToStr(DM.FDQryCart.FieldValues['pag_forma']) + ', ' +
        FloatToStr(DM.FDQryCart.FieldValues['per_desco']) + ', ' +
        FloatToStr(DM.FDQryCart.FieldValues['vlr_desco']) + '); ');
//      savetofile('cab_mov.sql');
      ExecSQL;
      Close;
      Clear;
      Add('SELECT LAST_INSERT_ID(); ');
      Open;

      iLastInsertID := FieldValues['LAST_INSERT_ID()'];

      Close;
      Clear;
    end;

    with DM, FDQryCartItens do
    begin
      First;
      while not eof do
      begin
        with DM, FDQrySQL, SQL do
        begin
          Close;
          Clear;
          qtdBaixar := Se(VarIsNull(FDQryCartItens.FieldValues['qtd_un']),1,
            FDQryCartItens.FieldValues['qtd_un']) * FDQryCartItens.FieldValues['qtd'];
          Close;
          Clear;
          Add('SELECT pro_saldo FROM pro_estoque WHERE pro_id = '
            + IntToStr(FDQryCartItens.FieldValues['pro_id']));
          Open;

{          if qtdBaixar > FieldByName('pro_saldo').AsInteger  then   // Estoque insuficiente
          begin

          end;}

          { Baixar estoque }
          Close;
          Clear;
          Add('UPDATE pro_estoque SET pro_saldo = pro_saldo - ' +
            FloatToStr(qtdBaixar) +
            ' WHERE pro_id = ' + IntToStr(FDQryCartItens.FieldValues['pro_id']));
          ExecSQL;

          Close;
          Clear;

          { campo "status" ref. UPrincipal, Lin 12
            TStatusProMov = (0-Vendido, 1-Cancelado, 2-Trocado, 3-Devolvido);}
          Add('INSERT INTO pro_mov (mov_id, item, pro_id, apr_id, pro_qtd, ' +
            'pro_preco, pro_per_desc, pro_vlr_desc, status) VALUES (' +
            IntToStr(iLastInsertID) + ', ' + IntToStr(FDQryCartItens.FieldValues
            ['item']) + ', ' + IntToStr(FDQryCartItens.FieldValues['pro_id']) +
            ', ' + IntToStr(FDQryCartItens.FieldValues['apr_id']) + ', ' +
            FloatToStr(FDQryCartItens.FieldValues['qtd']) + ', ' +
            FloatToStr(FDQryCartItens.FieldValues['preco']) + ', ' +
            FloatToStr(FDQryCartItens.FieldValues['per_desco']) + ', ' +
            FloatToStr(FDQryCartItens.FieldValues['vlr_desco']) + ', 0)');
          ExecSQL;

        end;
        Next;
      end;
    end;

    with DM, FDQryLancaCaixa, SQL do
    begin
      Close;
      Clear;
      Add('INSERT INTO cxa_mov (cxa_id, mcx_valor, mcx_pago, mcx_historico) ' +
        ' VALUES (' + IntToStr(FDqryCaixa.FieldValues['id']) + ', ' +
        StringReplace(EdValLiq.Text, ',', '.', [rfReplaceAll, rfIgnoreCase]) +
        ', ' + StringReplace(EdValPago.Text, ',', '.',
        [rfReplaceAll, rfIgnoreCase]) + ', "VENDA BALCAO" )');
  //    savetofile('cxa_mov.sql');
      ExecSQL;
      Close;
      Clear;
      Add('SELECT LAST_INSERT_ID(); ');
      Open;

      iCxaMovID := FieldValues['LAST_INSERT_ID()'];

      Close;
      Clear;
    end;

    with DM, FDMTMovXPag do
    begin
      DisableControls;
      First;
      while not eof do
      begin
        with DM, qryPagMovCxa, SQL do
        begin
          Close;
          Clear;
          Add('INSERT INTO pag_mov_cxa (mov_id, lcx_id, pag_id, valor, per_desco, '
            + 'vlr_desco, troco) VALUES (' + IntToStr(iLastInsertID) + ', ' +
            IntToStr(iCxaMovID) + ', ' + FDMTMovXPagpag_id.AsString + ', ' +
            FDMTMovXPagpag_valor.AsString + ', ' + StringReplace(EdDesco.Text,
            ',', '.', [rfReplaceAll, rfIgnoreCase]) + ', ' +
            StringReplace(EdValDesco.Text, ',', '.',
            [rfReplaceAll, rfIgnoreCase]) + ', ' + FDMTMovXPagtroco.AsString +
            ' ); ');
          ExecSQL;
        end;
        Next;
      end;
      // Close;
      FormatSettings.DecimalSeparator := ',';
      EnableControls;
//      btnPrint.Click;
      with DM, FDQrySQL, SQL do
      begin
        Close;
        Clear;
        Add('DELETE FROM carrinho_itens WHERE cart_id = ' +
          FCart.sOrc + ';  ');
        ExecSQL;
        Close;
        Clear;
        Add('DELETE FROM carrinho WHERE id = ' + FCart.sOrc + '; COMMIT;');
        ExecSQL;
      end;
      FCart.DBGrid1.DataSource.DataSet.Close;
      FCart.DBGrid1.DataSource.DataSet.Open;
    end;

  except
    with DM, FDQrySQL, SQL do
    begin
      Close;
      Clear;
      Add('ROLLBACK;');
      ExecSQL;
    end;
  end;

  btnPrintClick(Self);

  DM.FDQryFin.Open();
  with DM.FDMTMovXPag do
  begin
    Close;
    Open;
    EmptyDataSet;
  end;

  FMain.Show;
  Close;
end;

procedure TFFimVenda.BitBtn2Click(Sender: TObject);
begin
  Close;
end;

procedure TFFimVenda.btnPrintClick(Sender: TObject);
begin

  FCupom.RLReport1.Clear;
  FCupom.RLLblTotItens.Caption := FCart.lblItens.Caption;
  FCupom.RLLabel7.Caption := IntToStr(iLastInsertID);
  FCupom.RLLbltotBru.Caption := EdValTotal.Text;
  FCupom.RLLblValDesco.Caption := EdValDesco.Text;
  FCupom.RLLbltotLiq.Caption := EdValLiq.Text;
  FCupom.RLLblValPago.Caption := EdValPago.Text;
  FCupom.RLLblTroco.Caption := EdValTroco.Text;
  FCupom.RLLblConsumidor.Caption := cbPes.Text;
  FCupom.RLLabel6.Caption := cbFin.Text + ':';
  FCupom.RLLabel70.Caption := EdValEntrega.Text;
  FCupom.ACBrBarCode1.Text := Format('%8.8d',[iLastInsertID]);

  with DM.FDMTMovXPag do
  begin
    if not Active then
      Open;
    First;
    if not eof then
    begin
      FCupom.RLLblFormaPag1.Caption := FieldValues['pag_descricao'];
      FCupom.RLLblFormaPag1Val.Caption :=
        FormatFloat('##0.00', FieldValues['pag_valor']);
      Next;
    end;
    if not eof then
    begin
      FCupom.RLLblFormaPag2.Visible := True;
      FCupom.RLLblFormaPag2Val.Visible := True;
      FCupom.RLLblFormaPag2.Caption := FieldValues['pag_descricao'];
      FCupom.RLLblFormaPag2Val.Caption :=
        FormatFloat('##0.00', FieldValues['pag_valor']);
      Next;
    end;
    if not eof then
    begin
      FCupom.RLLblFormaPag3.Visible := True;
      FCupom.RLLblFormaPag3Val.Visible := True;
      FCupom.RLLblFormaPag3.Caption := FieldValues['pag_descricao'];
      FCupom.RLLblFormaPag3Val.Caption :=
        FormatFloat('##0.00', FieldValues['pag_valor']);
    end;

  end;

  FCupom.RLReport1.Print;
end;

procedure TFFimVenda.DBLookupComboBox1Exit(Sender: TObject);
begin
  if DM.FDQryCart.FieldValues['pag_forma'] > 1 then
  begin
    EdValRec.Text := FormatFloat('##0.00', StrToFloat(EdSaldoPagar.Text));
  end;
end;

procedure TFFimVenda.cbPesExit(Sender: TObject);
begin
  if (chrCred = 'S') and
  ((cbPes.Text = 'VENDA') or (cbPes.Text = '')) then
  begin
    Application.MessageBox('É obrigatório selecionar um Consumidor válido',
                            'Selecione um consumidor', MB_ICONERROR);
    cbPes.SetFocus;
    Exit;
  end;

  if cbFormaPag.ItemIndex <= 0 then
  begin
    Application.MessageBox('Selecione uma forma de pagamento.',
      'Forma de pagamento', MB_ICONWARNING);
    cbFormaPag.SetFocus;
    Abort;
  end;

    // Checa venda fiada
  if ((chrCred = 'S') or
      (Copy(strCred, 1, Pos('=',strCred)-1) = UpperCase('nota de credito'))) then // Crédito da loja ou Nota de crédito
    if(cbPes.Text = 'VENDA') or (cbPes.Text = '') then
    begin
      Application.MessageBox('Esta forma de pagamento requer um consumidor !',
        'Fechamento de venda', MB_ICONWARNING);
      cbPes.SetFocus;
      Exit;
    end;


  if DM.FDMTMovXPag.Locate('pag_descricao',
    cbFormaPag.Items[cbFormaPag.ItemIndex], [loCaseInsensitive]) then
  begin
    Application.MessageBox('Forma de pagamento já utilizada !', 'Pagamento',
      MB_ICONWARNING);
    cbFormaPag.SetFocus;
    Exit;
  end;
end;

procedure TFFimVenda.EdDescoAtualiza(Sender: TObject);
begin
  if EdDesco.Text = '' then
  begin
    EdDesco.Text := '0';
    EdDesco.SelStart := 0;
    EdDesco.SelLength := 1;
  end;
  EdValDesco.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text) *
    StrToFloat(EdDesco.Text) / 100);
  EdValLiq.Text := FormatFloat('##0.00', StrToFloat(EdValTotal.Text) -
    StrToFloat(EdValDesco.Text));
  EdDesco.Text := FormatFloat('##0.00', StrToFloat(EdDesco.Text));
  EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValLiq.Text) +
    StrToFloat(EdValEntrega.Text) - StrToFloat(EdValPago.Text));
  if DM.FDQryCart.FieldValues['pag_forma'] > 1 then
    EdValPago.Text := FormatFloat('##0.00', StrToFloat(EdSaldoPagar.Text));
end;

procedure TFFimVenda.EdDescoExit(Sender: TObject);
begin
  if numTexto <> '' then
    EdDescoAtualiza(Sender);
end;

procedure TFFimVenda.EdValDescoExit(Sender: TObject);
begin
  if numDescoTexto <> '' then
    EdValDescoAtualiza(Sender);
end;

end.
