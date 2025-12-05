unit UFinalizar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Printers, DateUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, ACBrBase,
  ACBrEnterTab, Vcl.ExtCtrls, Vcl.Buttons, RLReport, Vcl.Imaging.pngimage,
  Data.DB, Vcl.Grids, Vcl.DBGrids, RLPrinters, PrintersCombo, Vcl.Menus,
  Vcl.ButtonGroup, System.Generics.Collections, UClasseTPagamentos,
  Vcl.CategoryButtons, Vcl.WinXCtrls, FireDAC.Comp.Client, Registry,
  USelectPessoa;// Required for TObjectList<T>;

type

  TBaseTabela = record
    ID: Integer;
    nome: String;
  end;

  TFFinalizar = class(TForm)
    ACBrEnterTab1: TACBrEnterTab;
    btnPrint: TButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    cbFin: TComboBox;
    Panel2: TPanel;
    Label4: TLabel;
    EdValLiq: TEdit;
    Label5: TLabel;
    EdValPago: TEdit;
    Label6: TLabel;
    EdValTroco: TEdit;
    DBGrid1: TDBGrid;
    Label11: TLabel;
    EdValRec: TEdit;
    Label8: TLabel;
    EdValPagar: TEdit;
    Label2: TLabel;
    Label13: TLabel;
    Label10: TLabel;
    EdSaldoPagar: TEdit;
    Label3: TLabel;
    sbNewCustomer: TSpeedButton;
    cbPes: TComboBox;
    Panel3: TPanel;
    Memo1: TMemo;
    Panel4: TPanel;
    procedure FormActivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure sbNewCustomerClick(Sender: TObject);
    procedure EdValDescoExit(Sender: TObject);
    procedure EdDescoExit(Sender: TObject);
    procedure DBLookupComboBox1Exit(Sender: TObject);
    procedure EdValRecExit(Sender: TObject);
    procedure EdValRecKeyPress(Sender: TObject; var Key: Char);
    procedure btnPrintClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure EdValRecKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBGrid1Enter(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure cbFinSelect(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbFinKeyPress(Sender: TObject; var Key: Char);
    procedure cbFinEnter(Sender: TObject);
    procedure EdValPagarKeyPress(Sender: TObject; var Key: Char);
    procedure EdValPagarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EdSaldoPagarChange(Sender: TObject);
  private
    procedure EdValDescoAtualiza(Sender: TObject);
    procedure EdDescoAtualiza(Sender: TObject);
    procedure EdValRecAtualiza(Sender: TObject);
    function BuscaNoArray(var S: array of TBaseTabela; valor: Variant): Variant;
    procedure FDMTMovXPagBeforePost(DataSet: TDataSet);
    { Private declarations }
  public
    { Public declarations }
    vlrPago, vlrSaldoPagar, vlrLiq: Single;
    sConsumidor: String;
  end;

var
  FFinalizar: TFFinalizar;
  numTexto, numDescoTexto, numPagoTexto, numEntrega, numPagarTexto: String;
  iLastInsertID: Integer;
  strCred, chrCred: String;
  arPessoas: array of TBaseTabela;
  arNatMov: array of TBaseTabela;
  exp1, exp2: Boolean;
  fSaldoPagar, fValRec, fValPagar, fValTroco: Extended;

implementation

Uses UDM, UCart, UCaixa, UMain, UNewCustomer, UCupom, UPrincipal, UComum,
  UDigValorPag, UBuscaOrc, UPDVPrinter;
{$R *.dfm}

procedure TFFinalizar.Button1Click(Sender: TObject);
begin

  //
end;

procedure TFFinalizar.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFFinalizar.cbFinEnter(Sender: TObject);
begin
  Label2.Caption := 'Forma de pagamento';
end;

procedure TFFinalizar.cbFinKeyPress(Sender: TObject; var Key: Char);
begin
  Key := #0;
end;

procedure TFFinalizar.cbFinSelect(Sender: TObject);
begin
  DBGrid1.Enabled := not(UpperCase(cbFin.Text) = 'EMPRESTIMO PARA');
end;

procedure TFFinalizar.EdValRecExit(Sender: TObject);
begin
  TryStrToFloat(EdSaldoPagar.Text, fSaldoPagar);
  TryStrToFloat(EdSaldoPagar.Text, vlrSaldoPagar);
  TryStrToFloat(EdValRec.Text, fValRec);
  TryStrToFloat(EdValPagar.Text, fValPagar);

  exp1 := (fSaldoPagar < fValRec) and
    (DM.FDMTMovXPag.FieldValues['pag_id'] <> 1);
  exp2 := (fValPagar > fValRec) and (DM.FDMTMovXPag.FieldValues['pag_id'] = 1);

  if (EdValRec.Text <> '') and (StrToFloat(EdValRec.Text) > 0) then
  begin
    if exp1 or exp2 then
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

          Edit;
          TextToFloat(EdValRec.Text, fValRec);
          FieldValues['pag_valor'] := fValRec;
          if DM.FDMTMovXPag.FieldValues['pag_id'] = 1 then
            FieldValues['troco'] := StrToFloat(EdValTroco.Text);
          if FieldValues['cred'] = 'S' then
            chrCred := FieldValues['cred'];
          Post;
        end;
      end;
      EdValRec.Text := '0,00';
      numPagoTexto := '';
    end;
  end
  else if StrToFloat(EdSaldoPagar.Text) > 0 then
    Application.MessageBox('Digite o valor recebido !', 'Valor recebido',
      MB_ICONWARNING);

  cbFin.SetFocus;

  if StrToFloat(EdSaldoPagar.Text) = 0 then
     BitBtn1.Click;

end;

procedure TFFinalizar.EdValRecAtualiza(Sender: TObject);
begin
  if EdValPago.Text = '' then
  begin
    EdValRec.Text := '0';
    EdValRec.SelStart := 0;
    EdValRec.SelLength := 1;
  end;

  if (DM.FDMTMovXPag.FieldValues['pag_id'] = 1) then
  begin
    fValTroco := fValRec - fValPagar;
    EdValTroco.Text := FormatFloat('##0.00', fValRec - fValPagar);
    EdValTroco.Font.Color := FMain.iif(StrToFloat(EdValTroco.Text) > 0,
      clGreen, clRed);
    EdValPagar.Enabled := False;
  end;

  EdValPago.Text := FormatFloat('##0.00', StrToFloat(EdValPago.Text) +
    (StrToFloat(EdValRec.Text) - StrToFloat(EdValTroco.Text)));

  if (StrToFloat(EdValLiq.Text) - StrToFloat(EdValPago.Text)) <= 0 then
    EdSaldoPagar.Text := '0,00'
  else
    EdSaldoPagar.Text := FormatFloat('##0.00', StrToFloat(EdValLiq.Text) -
      StrToFloat(EdValPago.Text));

  EdValPagar.Text := EdSaldoPagar.Text;

  // btnPrint.Enabled := (StrToFloat(EdSaldoPagar.Text) = 0);

  // if BitBtn1.Enabled then
  // BitBtn1.SetFocus;

  if not(StrToFloat(EdSaldoPagar.Text) = 0) then
  begin
    // cbFormaPag.ItemIndex := 0;
    // cbFormaPag.SetFocus;
  end;
end;

procedure TFFinalizar.EdValRecKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_DELETE, 8]) then
  begin
    numPagoTexto := '0,00';
    EdValRec.Clear;
  end;
  EdValRec.Text := numPagoTexto;
end;

procedure TFFinalizar.EdValRecKeyPress(Sender: TObject; var Key: Char);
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

procedure TFFinalizar.EdValPagarKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_DELETE, 8]) then
  begin
    numPagarTexto := '0,00';
    EdValPagar.Clear;
  end;
  EdValPagar.Text := Se((numPagarTexto = '') and (EdValPagar.Text <> ''),
    EdValPagar.Text, numPagarTexto);

end;

procedure TFFinalizar.EdValPagarKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_ESCAPE)]) then
    Abort;
  if CharInSet(Key, [#8]) then
  begin
    numPagarTexto := '0,00';
    EdValPagar.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    numPagarTexto.Insert(numPagarTexto.Length + 1, Key);
  Key := #0;
  if Length(numPagarTexto) >= 2 then
  begin
    numPagarTexto := numPagarTexto.Remove(Pos(',', numPagarTexto) - 1, 1);
    numPagarTexto.Insert(numPagarTexto.Length - 2, ',');
  end;
  if numPagarTexto = '' then
  begin
    numPagarTexto := '0,00';
    EdValPagar.Clear;
  end;
  EdValPagar.Text := numPagarTexto;
end;

function TFFinalizar.BuscaNoArray(var S: array of TBaseTabela;
  valor: Variant): Variant;
var
  i: Integer;
begin
  result := 0;
  for i := 0 to Length(S) - 1 do
  begin
    if S[i].nome = valor then
      result := S[i].ID;
  end;
end;

procedure TFFinalizar.FormActivate(Sender: TObject);
var
  qry: String;
  i: Integer;
  J: Integer;
begin
  J := 0;
  i := 0;
  { Pessoas }
  qry := 'SELECT nome, id FROM pessoas ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryConsumidor, qry);
  with DM.FDQryConsumidor do
  begin
    First;
    cbPes.Clear;
    while not eof do
    begin
      Inc(i);
      SetLength(arPessoas, i);
      arPessoas[i - 1].nome := FieldValues['nome'];
      arPessoas[i - 1].ID := FieldValues['id'];
      cbPes.Items.Add(FieldValues['nome']);
      Next;
    end;
    cbPes.Text := '';
    cbPes.Text := 'VENDA BALCAO';
  end;

  i := 0;
  { NatMov (Finalidade) }
  qry := 'SELECT nome, id FROM nat_mov ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryFin, qry);
  with DM.FDQryFin do
  begin
    First;
    cbFin.Clear;
    while not eof do
    begin
      Inc(i);
      SetLength(arNatMov, i);
      arNatMov[i - 1].nome := UpperCase(FieldValues['nome']);
      arNatMov[i - 1].ID := FieldValues['id'];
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

  with DM.FDMTMovXPag do
  begin
    Close;
    Open;
    EmptyDataSet;
  end;

  qry := 'SELECT * FROM pag_forma ORDER BY id';
  DM.DoDatabaseQuery(DM.FDQryFPagto, qry);

  with DM.FDQryFPagto do
  begin
    First;
    while not eof do
    begin
      with DM.FDMTMovXPag do
      begin
        // Pagto := TPagamentos.Create;
        Append;
        FieldValues['mov_id'] := DM.FDQryCart.FieldValues['id'];
        FieldValues['pag_id'] := DM.FDQryFPagto.FieldValues['id'];
        FieldValues['pag_descricao'] := DM.FDQryFPagto.FieldValues['nome'];
        FieldValues['pag_valor'] := 0.00;
        FieldValues['troco'] := 0.00;
        FieldValues['cred'] := DM.FDQryFPagto.FieldValues['crediario'];
        Post;
        ApplyUpdates;
        Inc(J);
      end;
      Next;
    end;
    DM.FDMTMovXPag.First;
    DM.FDMTMovXPagpag_descricao.ReadOnly := True;
    DBGrid1.SelectedIndex := 1;
  end;

  DM.FDQryCart.Refresh;
  Memo1.Clear;

  EdValLiq.Text := Se(VarIsNull(DM.FDQryCart.FieldValues['VlrTotal']), '0,00',
    FormatFloat('##0.00',DM.FDQryCart.FieldValues['VlrTotal']));
  EdValPagar.Text := EdValLiq.Text;
  EdSaldoPagar.Text := EdValLiq.Text;

  cbFin.SetFocus;
end;

procedure TFFinalizar.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  EdValPago.Text := '0,00';
  EdValTroco.Text := '0,00';
  if Assigned(FDigValorPag) then
    FDigValorPag.Destroy;
  if Assigned(arNatMov) then
    arNatMov:=nil;
  if Assigned(arPessoas) then
    arPessoas:=nil;
end;

procedure TFFinalizar.FormCreate(Sender: TObject);
BEGIN
  DM.FDMTMovXPag.BeforePost := FDMTMovXPagBeforePost;
  chrCred := '';
  sConsumidor := '';
end;

procedure TFFinalizar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_RETURN = Key then
  begin

  end;
  if VK_ESCAPE = Key then
  begin
    numTexto := '';
    numDescoTexto := '';
    numPagoTexto := '';
    numPagarTexto := '';
    EdValPago.Text := '0,00';
    EdValLiq.Text := '0,00';
    EdValTroco.Text := '0,00';
    Close;
  end;
  if (Ord(Key) = VK_F3) or (Ord(Key) = VK_F4) or (Ord(Key) = VK_F5) or
    (Ord(Key) = VK_F6) or (Ord(Key) = VK_F7) or (Ord(Key) = VK_F8) then
  begin
    if not Assigned(FDigValorPag) then
      Application.CreateForm(TFDigValorPag, FDigValorPag);
    FDigValorPag.Label1.Caption := DBGrid1.DataSource.DataSet.FieldByName
      ('pag_descricao').AsString;
    FDigValorPag.idxPag := DBGrid1.DataSource.DataSet.FieldByName('pag_id')
      .AsInteger;
    FDigValorPag.vlrMax := vlrSaldoPagar;
    FDigValorPag.Edit1.Text := EdSaldoPagar.Text;

    if FDigValorPag.ModalResult = mrClose then
    begin
      DBGrid1.DataSource.DataSet.Edit;
      DBGrid1.DataSource.DataSet.FieldByName('pag_valor').AsString :=
        FDigValorPag.Edit2.Text;
      DBGrid1.DataSource.DataSet.Post;
    end;
  end;
end;

procedure TFFinalizar.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if not EdValRec.Focused and not EdValPagar.Focused then
  begin
    if CharInSet(Key, ['1' .. '6', #13, #9]) and not(Key = #$D) then
    begin
      if DBGrid1.DataSource.DataSet.Active then
      begin
        DBGrid1.DataSource.DataSet.Locate('pag_id', Key, []);
        Label2.Caption := DBGrid1.DataSource.DataSet.FieldValues
          ['pag_descricao'];
        if Key = '1' then
        begin
          EdValPagar.Enabled := True;
          EdValPagar.SetFocus;
        end
        else
          EdValRec.SetFocus;
      end;
    end;
  end;
end;

procedure TFFinalizar.FormShow(Sender: TObject);
var
//  i: Integer;
  strNomeCliente, qry: String;
begin
  strNomeCliente := Se(VarIsNull(DM.FDQryCart.FieldValues['nome_cliente']), '',
    DM.FDQryCart.FieldValues['nome_cliente']);
  if (not (strNomeCliente = '') or (sConsumidor <> '')) then
  begin
    Label13.Visible := True;
    Label13.Caption := Se((strNomeCliente <> ''),
      DM.FDQryCart.FieldValues['nome_cliente'], sConsumidor);
  end;
  Panel4.Caption := 'Orçamento # ' + IntToStr(DM.FDQryCart.FieldValues['id']);
  vlrSaldoPagar := 0;
  vlrPago := 0;
  // cbFormaPag.SetFocus;
  EdValLiq.Text := FormatFloat('##0.00', vlrLiq);
  EdSaldoPagar.Text := FormatFloat('##0.00', vlrLiq);
  EdValPagar.Text := EdSaldoPagar.Text;

  qry := 'SELECT nome, id FROM pessoas ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryConsumidor, qry);

  qry := 'SELECT nome, id FROM nat_mov ORDER BY nome';
  DM.DoDatabaseQuery(DM.FDQryFin, qry);
  cbFin.Text := 'Venda';
  cbPes.Text := 'VENDA BALCAO';
end;

procedure TFFinalizar.sbNewCustomerClick(Sender: TObject);
begin
  if FNewCustomer = nil then
    Application.CreateForm(TFNewCustomer, FNewCustomer);
  FNewCustomer.Show;
end;

procedure TFFinalizar.EdValDescoAtualiza(Sender: TObject);
//var
//  perDesco: Single;
begin
end;

procedure TFFinalizar.BitBtn1Click(Sender: TObject);
var
  iCxaMovID: Integer;
  qtdBaixar: Single;
  i, J, l, m: Integer;
//  hasMoney: Boolean;
  qry: String;
begin

  { Criticas gerais }

  if UpperCase(cbFin.Text) = 'EMPRESTIMO PARA' then
  begin
    if (cbPes.Text = '') or (UpperCase(cbPes.Text) = 'VENDA BALCAO') then
    begin
      Application.MessageBox('É necessário um Consumidor válido !',
        'Empréstimo para', MB_ICONWARNING);
      cbFin.SetFocus;
      Exit;
    end;
  end;

  if UpperCase(cbPes.Text) = '' then
  begin
    Application.MessageBox('É necessário um Consumidor válido !',
      'Sem consumidor', MB_ICONWARNING);
    cbPes.SetFocus;
    Exit;
  end;

  // Checa venda fiada
  if (StrToFloat(EdSaldoPagar.Text) = 0) and (chrCred = 'S') and
    ((cbPes.Text = 'VENDA BALCAO') or (cbPes.Text = '')) then
  begin
    // Crédito da loja ou Nota de crédito
    { Abrir tela pra escolher consumidor }
    Application.CreateForm(TFSelectPessoa, FSelectPessoa);
    FSelectPessoa.ShowModal;
  end;

  chrCred := '';
  i := 0;
//  hasMoney := False;

  FormatSettings.DecimalSeparator := '.';

  try
    // Fecha orcamento e insere venda/movimento

    qry := 'START TRANSACTION; ';
    qry := qry +
      'INSERT INTO cab_mov (nat_mov, user_id, pes_id, per_desco, vlr_desco) ';

    m := BuscaNoArray(arPessoas, FFinalizar.sConsumidor);
    l := BuscaNoArray(arNatMov, cbFin.Text);

    qry := qry + 'VALUES (' + IntToStr(l);

    qry := qry + ', ' + IntToStr(FPrincipal.iOperador) + ', ';

    qry := qry + IntToStr(m) + ', ';

    qry := qry + FloatToStr(DM.FDQryCart.FieldValues['per_desco']) + ', ' +
      FloatToStr(DM.FDQryCart.FieldValues['vlr_desco']) + '); ';

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    qry := 'SELECT LAST_INSERT_ID(); ';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);

    iLastInsertID := DM.FDQrySQL.FieldValues['LAST_INSERT_ID()'];

    if not DM.FDQryCartItens.Active then
    begin
      qry := 'SELECT * FROM carrinho_itens ci ' +
        'INNER JOIN produtos p ON p.id = ci.pro_id ' +
        'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id ' +
        'WHERE ci.cart_id = ' + IntToStr(DM.FDQryCart.FieldValues['id']);
      DM.DoDatabaseQuery(DM.FDQryCartItens, qry);
    end;

    with DM, FDQryCartItens do
    begin
      First;
      while not eof do
      begin

        qtdBaixar := Se(VarIsNull(FDQryCartItens.FieldValues['qtd_un']), 1,
          FDQryCartItens.FieldValues['qtd_un']) *
          FDQryCartItens.FieldValues['qtd'];

        qry := 'SELECT pro_saldo FROM pro_estoque WHERE pro_id = ' +
          IntToStr(FDQryCartItens.FieldValues['pro_id']);
        DM.DoDatabaseQuery(DM.FDQrySQL, qry);

        { if qtdBaixar > FieldByName('pro_saldo').AsInteger  then   // Estoque insuficiente
          begin

          end; }

        { Baixar estoque }

        qry := 'UPDATE pro_estoque SET pro_saldo = pro_saldo - ' +
          FloatToStr(qtdBaixar) + ' WHERE pro_id = ' +
          IntToStr(FDQryCartItens.FieldValues['pro_id']);

        DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

        { campo "status" ref. UPrincipal, Lin 12
          TStatusProMov = (0-Vendido, 1-Cancelado, 2-Trocado, 3-Devolvido); }
        qry := 'INSERT INTO pro_mov (mov_id, item, pro_id, apr_id, pro_qtd, ' +
          'pro_preco, pro_per_desc, pro_vlr_desc, status) VALUES (' +
          IntToStr(iLastInsertID) + ', ' +
          IntToStr(FDQryCartItens.FieldValues['item']) + ', ' +
          IntToStr(FDQryCartItens.FieldValues['pro_id']) + ', ' +
          IntToStr(FDQryCartItens.FieldValues['apr_id']) + ', ' +
          FloatToStr(FDQryCartItens.FieldValues['qtd']) + ', ' +
          FloatToStr(FDQryCartItens.FieldValues['preco']) + ', ' +
          FloatToStr(FDQryCartItens.FieldValues['per_desco']) + ', ' +
          FloatToStr(FDQryCartItens.FieldValues['vlr_desco']) + ', 0)';

        DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

        Next;
      end;
    end;

    if UpperCase(cbFin.Text) = 'VENDA' then
    begin

      qry := 'INSERT INTO cxa_mov (cxa_id, mcx_valor, mcx_pago, mcx_historico) '
        + ' VALUES (' + IntToStr(DM.FDqryCaixa.FieldValues['id']) + ', ' +
        StringReplace(EdValLiq.Text, ',', '.', [rfReplaceAll, rfIgnoreCase]) +
        ', ' + StringReplace(EdValPago.Text, ',', '.',
        [rfReplaceAll, rfIgnoreCase]) + ', "VENDA BALCAO" )';
      // savetofile('cxa_mov.sql');
      DM.DoDatabaseQuery(DM.FDQryLancaCaixa, qry, True);

      qry := 'SELECT LAST_INSERT_ID(); ';
      DM.DoDatabaseQuery(DM.FDQryLancaCaixa, qry);

      iCxaMovID := DM.FDQryLancaCaixa.FieldValues['LAST_INSERT_ID()'];

      with DM, FDMTMovXPag do
      begin
        DisableControls;
        First;
        while not eof do
        begin
          if FDMTMovXPagpag_valor.AsFloat > 0 then
          begin
            qry := 'INSERT INTO pag_mov_cxa (mov_id, lcx_id, pag_id, valor, ' +
              'troco) VALUES (' + IntToStr(iLastInsertID) + ', ' +
              IntToStr(iCxaMovID) + ', ' + FDMTMovXPagpag_id.AsString + ', ' +
              FDMTMovXPagpag_valor.AsString + ', ' +
              FDMTMovXPagtroco.AsString + ' ); ';
            DM.DoDatabaseQuery(DM.qryPagMovCxa, qry, True);
          end;
          Next;
        end;
        // Close;

        EnableControls;
      end;

    end;

    FormatSettings.DecimalSeparator := ',';

    btnPrintClick(Self);

    ShowMessage('Tecle algo para imprimir 2ª via.');

    btnPrintClick(Self);

    // btnPrint.Click;
    qry := 'DELETE FROM carrinho_itens WHERE cart_id = ' +
    IntToStr(DM.FDQryCart.FieldValues['id']) + ';  ';

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    qry := 'DELETE FROM carrinho WHERE id = ' +
    IntToStr(DM.FDQryCart.FieldValues['id']) + '; COMMIT;';

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    DM.FDQryCartItens.Close;
    DM.FDQryCartItens.Open;

  except
    qry := 'ROLLBACK;';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
  end;

  DM.FDQryFin.Open();
  with DM.FDMTMovXPag do
  begin
    Close;
    Open;
    EmptyDataSet;
  end;

  if Assigned(FCart) then
  begin
    FCart.lblOrc.Caption := IntToStr(0);
    FCart.lblItens.Caption := IntToStr(0);
    FCart.lblTotal.Caption := FormatFloat('#,###,##0.00', 0.00);
  end;

  DM.FDQryCart.Close;

  if Assigned(FBuscaOrc) then
    FBuscaOrc.Show
  else
    FMain.Show;
  Close;
end;

procedure TFFinalizar.BitBtn2Click(Sender: TObject);
begin
  chrCred := '';
  Close;
end;

procedure TFFinalizar.btnPrintClick(Sender: TObject);
var
  // Memo1: TMemo;
  i: Integer;
const
  ALTURA_LINHA = 20;
  MARGEM_ESQUERDA = 10;
  LARGURA = 37;
begin
  Memo1.Lines.Clear;

  if not DM.qrConfig.Active then
    DM.qrConfig.Open;

  Memo1.Lines.Add(CenterText(DM.qrConfig.FieldValues['emp_nome'],
    LARGURA, ' '));
  Memo1.Lines.Add(CenterText('Documento sem valor fiscal', LARGURA, ' '));
  Memo1.Lines.Add(StringOFChar('-', LARGURA));
  Memo1.Lines.Add('PRODUTO');
  Memo1.Lines.Add('     QTD   UN  V.UNIT  DESC  SUBTOTAL');
  Memo1.Lines.Add(StringOFChar('-', LARGURA));

  { Itens do pedido }
  DM.FDQryCartItens.First;
  while not DM.FDQryCartItens.eof do
  begin
    Memo1.Lines.Add(DM.FDQryCartItens.FieldValues['nome']);
    Memo1.Lines.Add(PadL(FormatFloat('#,##0.00',
      DM.FDQryCartItens.FieldValues['qtd']), 8) +
      PadL(DM.FDQryCartItens.FieldValues['un'], 5) +
      PadL(FormatFloat('#,###,##0.00', DM.FDQryCartItens.FieldValues['preco']),
      8) + PadL(FormatFloat('##0.00', DM.FDQryCartItens.FieldValues['vlr_desco']
      ), 6) + PadL(FormatFloat('#,###,##0.00',
      (DM.FDQryCartItens.FieldValues['preco'] - DM.FDQryCartItens.FieldValues
      ['vlr_desco']) * DM.FDQryCartItens.FieldValues['qtd']), 10));
    DM.FDQryCartItens.Next;
  end;

  Memo1.Lines.Add(StringOFChar('-', LARGURA));

  Memo1.Lines.Add(PadR('TOT. ITENS', 20, ' ') +
    PadL(DM.FDQryCartItens.RecordCount.ToString, 17));
  Memo1.Lines.Add(PadR('VAL. BRUTO', 20, ' ') +
    PadL(FormatFloat('#,###,###,##0.00', vlrLiq), 17));
  Memo1.Lines.Add(PadR('VAL. DESCO', 20, ' ') +
    PadL(FormatFloat('#,###,###,##0.00', 0.0), 17));
  Memo1.Lines.Add(PadR('VAL. LIQUIDO', 20, ' ') +
    PadL(FormatFloat('#,###,###,##0.00', vlrLiq), 17));
  // Memo1.Lines.Add('VAL. ACRESCIMO                   '+EdValDesco.Text);
  Memo1.Lines.Add(PadR('VAL. PAGO', 20, ' ') +
    PadL(FormatFloat('#,###,###,##0.00', vlrPago), 17));
  Memo1.Lines.Add(PadR('VAL. TROCO', 20, ' ') +
    PadL(FormatFloat('#,###,###,##0.00', fValTroco), 17));
  Memo1.Lines.Add(StringOFChar('-', LARGURA));

  Memo1.Lines.Add(CenterText('FORMAS DE PAGAMENTO', LARGURA, ' '));

  with DM.FDMTMovXPag do
  begin
    if not Active then
      Open;
    First;
    while not eof do
    begin
      if (FieldValues['pag_valor'] > 0) then
      begin
        Memo1.Lines.Add(PadR(FieldValues['pag_descricao'], 20, ' ') +
          PadL(FormatFloat('#,###,###,##0.00', FieldValues['pag_valor']), 17));
      end;

      Next;
    end;

  end;
  Memo1.Lines.Add(StringOFChar('-', LARGURA));
  Memo1.Lines.Add(CenterText('CONSUMIDOR', LARGURA, ' '));
  Memo1.Lines.Add(CenterText(sConsumidor, LARGURA, ' '));
  Memo1.Lines.Add(StringOFChar('-', LARGURA));
  Memo1.Lines.Add(cbFin.Text + ': ' + IntToStr(iLastInsertID));
  Memo1.Lines.Add('EMISSAO: ' + FormatDateTime('dd/mm/yyyy HH:NN:SS', Now));

  SelecionarImpressoraEspecifica(GetPDVPrinter);

//  ShowMessage(GetPDVPrinter);

  Printer.BeginDoc;

  Printer.Canvas.Font.Name := 'Courier New';
  Printer.Canvas.Font.Size := 6;
  Printer.Canvas.Font.Style := [fsBold]; // Aplica o estilo negrito

  for i := 0 to Memo1.Lines.Count - 2 do
    Printer.Canvas.TextOut(MARGEM_ESQUERDA, ALTURA_LINHA * i, Memo1.Lines[i]);
  // Imprime o conteúdo do Memo1

  Printer.EndDoc; // Finaliza a impressão

end;

procedure TFFinalizar.DBGrid1Enter(Sender: TObject);
begin
  // KeyPreview := False
end;

procedure TFFinalizar.DBGrid1Exit(Sender: TObject);
begin
  // KeyPreview := True
end;

procedure TFFinalizar.DBLookupComboBox1Exit(Sender: TObject);
begin
  if DM.FDQryCart.FieldValues['pag_forma'] > 1 then
  begin
    EdValRec.Text := FormatFloat('##0.00', StrToFloat(EdSaldoPagar.Text));
  end;
end;

procedure TFFinalizar.EdDescoAtualiza(Sender: TObject);
begin
end;

procedure TFFinalizar.EdDescoExit(Sender: TObject);
begin
  if numTexto <> '' then
    EdDescoAtualiza(Sender);
end;

procedure TFFinalizar.EdSaldoPagarChange(Sender: TObject);
begin
  BitBtn1.Enabled := (StrToFloat(EdSaldoPagar.Text) = 0);
end;

procedure TFFinalizar.EdValDescoExit(Sender: TObject);
begin
  if numDescoTexto <> '' then
    EdValDescoAtualiza(Sender);
end;

procedure TFFinalizar.FDMTMovXPagBeforePost(DataSet: TDataSet);
var
  fPagValor: Single;
begin

  vlrLiq := StrToFloat(EdValLiq.Text);
  fPagValor := DM.FDMTMovXPagpag_valor.Value;

  if (fPagValor > vlrSaldoPagar) then
  begin

    if UpperCase(DM.FDMTMovXPagpag_descricao.AsString) <> 'DINHEIRO' then
    begin
      Application.MessageBox
        ('Valor incompatível com a(s) forma(s) de pagamento !',
        'Verifique o valor informado', MB_ICONWARNING);
      Abort;
    end;
  end;

  vlrPago := vlrPago + (DM.FDMTMovXPagpag_valor.Value -
    DM.FDMTMovXPagtroco.Value);
  vlrSaldoPagar := Se(vlrPago > vlrLiq, 0, vlrLiq - vlrPago);
  EdValPago.Text := FormatFloat('##0.00', vlrPago);
  EdSaldoPagar.Text := FormatFloat('##0.00', vlrSaldoPagar);
  EdValPagar.Text := EdSaldoPagar.Text;

  if not(DM.FDMTMovXPag.State in [dsInsert]) then
  begin
    if (vlrPago > 0) then
    begin

      // --------------------

      if not DM.FDqryCaixa.Active then
      begin
        DM.FDqryCaixa.ParamByName('ope_id').AsInteger := FPrincipal.iOperador;
        DM.FDqryCaixa.Active := True;
      end;

    end
    else if UpperCase(cbFin.Text) = 'VENDA' then
    begin
      Application.MessageBox('Digite o valor pago ! ', 'Sem valor',
        MB_ICONWARNING);
      if DBGrid1.Enabled then
        DBGrid1.SetFocus;
      Abort;
    end;

  end;

end;

end.

{
  01/11/25 - Implantada a seleção de impressora específica para os cupons.
}
