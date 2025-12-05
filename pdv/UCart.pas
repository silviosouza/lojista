unit UCart;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.DBCGrids,
  System.ImageList, Vcl.ImgList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  Vcl.Buttons, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TFCart = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    lblItens: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    lblTotal: TLabel;
    Timer1: TTimer;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    Label1: TLabel;
    lblOrc: TLabel;
    Label6: TLabel;
    DBText9: TDBText;
    DBText8: TDBText;
    SpeedButton3: TSpeedButton;
    sbF12: TSpeedButton;
    sbDescItem: TSpeedButton;
    sbDescCupom: TSpeedButton;
    sbPrint: TSpeedButton;
    SpeedButton1: TSpeedButton;
    sbSubQtd: TSpeedButton;
    sbAddQtd: TSpeedButton;
    sbItemRemove: TSpeedButton;
    SpeedButton2: TSpeedButton;
    procedure FormActivate(Sender: TObject);
    procedure sumTotal;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure sbItemRemoveClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure sbSubQtdClick(Sender: TObject);
    procedure sbAddQtdClick(Sender: TObject);
    procedure sbPrintClick(Sender: TObject);
    procedure sbDescItemClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure sbF12Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure alteraQtd(acao: Char; qtd: Integer);
    { Private declarations }
  public
    { Public declarations }
    total: Real;
    sOrc: String;
  end;

var
  FCart: TFCart;

implementation

Uses UDM, UMain, UPessoas, UFPagto, UCupom, UDescontos, UFinalizar,
  UAcrescimos;
{$R *.dfm}

procedure TFCart.FormActivate(Sender: TObject);
var
  qry: String;
begin
  if FMain.cart_id > 0 then
  begin

    lblOrc.Caption := FMain.cart_id.ToString;
    sOrc := FMain.cart_id.ToString;

    qry := 'SELECT * FROM carrinho_itens ci INNER JOIN produtos p ' +
      'ON p.id = ci.pro_id LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id' +
      ' WHERE 1 = 1 AND cart_id = ' + FMain.cart_id.ToString;

    DM.DoDatabaseQuery(DM.FDQryCartItens, qry);

//    qry := 'SELECT * FROM pessoas WHERE id = ' + DM.FDQryCart.FieldByName
//      ('pes_id').AsString;
//
//    DM.DoDatabaseQuery(DM.FDQryConsumidor, qry);

    sumTotal;
  end;
end;

procedure TFCart.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not (FCupom = nil) then
    FCupom.Destroy;
end;

procedure TFCart.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if CharInSet(Chr(Key), ['L' .. 'l']) then
    SpeedButton1.Click;
  if Key = VK_ESCAPE then
    FMain.Show;
  if Key = VK_DELETE then
    sbItemRemove.Click;
  if Key = VK_SUBTRACT then
    sbSubQtd.Click;
  if Key = VK_ADD then
    sbAddQtd.Click;
  if VK_F12 = Key then
  begin
    Key := 0;
    {
      if DBGrid1.DataSource.DataSet.RecordCount > 0 then
      begin
      if FFinalizar = nil then
      Application.CreateForm(TFFinalizar, FFinalizar);
      FFinalizar.Show;
      FFinalizar.SetFocus;
      end;
    }
    sbF12.Click;
  end;
end;

procedure TFCart.sbAddQtdClick(Sender: TObject);
begin
  alteraQtd('+', 1);
end;

procedure TFCart.sbDescItemClick(Sender: TObject);
begin
  if not DBGrid1.DataSource.DataSet.Eof then
  begin
    if DBGrid1.DataSource.DataSet.FieldValues['prc_com_desco'] > 0 then
    begin
      Application.MessageBox
        ('Este item está incluso em outra política de desconto !', 'Descontos',
        MB_ICONINFORMATION);
      Abort;
    end;
    if FDescontos = nil then
      Application.CreateForm(TFDescontos, FDescontos);
    FDescontos.ShowModal;
  end;

  DBGrid1.DataSource.DataSet.Active := False;
  DBGrid1.DataSource.DataSet.Active := True;

  sumTotal;
end;

procedure TFCart.sbF12Click(Sender: TObject);
var
  sNomeCliente, qry: String;
begin
  if DBGrid1.DataSource.DataSet.RecordCount > 0 then
  begin
    { Caixa aberto }
    if DM.FDQryCaixa.RecordCount > 0 then
    begin
      if FFinalizar = nil then
        Application.CreateForm(TFFinalizar, FFinalizar);
      FFinalizar.Show;
      FFinalizar.SetFocus;
//      FFinalizar.FreeOnRelease;
    end
    else
    begin
      { Caixa fechado }

      { Libera orçamento }

      if InputQuery('Orçamento #' + lblOrc.Caption, 'Nome do cliente:',
        sNomeCliente) then
        ShowMessage('Orçamento #: ' + lblOrc.Caption);

      if (sNomeCliente <> '') then
      begin
        qry := 'UPDATE carrinho SET nome_cliente = "' + sNomeCliente +
        '" WHERE id = ' + lblOrc.Caption;
        DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
      end;

      DM.FDQryCart.Close;
      DM.FDQryCartItens.Close;
      FMain.cart_id := 0;
      lblOrc.Caption := FMain.cart_id.ToString;
      lblItens.Caption := '0';
      lblTotal.Caption := '0,00';

      FMain.Show;

    end;
  end;
end;

procedure TFCart.sbItemRemoveClick(Sender: TObject);
begin
  if not DBGrid1.DataSource.DataSet.Eof then
  begin
    DBGrid1.DataSource.DataSet.Delete;
    sumTotal;
  end;
end;

procedure TFCart.sbPrintClick(Sender: TObject);
begin
  if not DBGrid1.DataSource.DataSet.Eof then
  begin
    if FCupom = nil then
      Application.CreateForm(TFCupom, FCupom);
    FCupom.RLLblTotItens.Caption := lblItens.Caption;
    FCupom.RLLabel7.Caption := FMain.cart_id.ToString;
    FCupom.RLLbltotBru.Caption := FormatFloat('##0.00', FCart.total);
    FCupom.RLLblValDesco.Caption := '0,00';
    FCupom.RLLbltotLiq.Caption := FormatFloat('##0.00', FCart.total);
    FCupom.RLLblValPago.Caption := '0,00';
    FCupom.RLLblTroco.Caption := '0,00';
    FCupom.RLLblConsumidor.Caption := 'Desconhecido';
    FCupom.RLLabel11.Caption := 'Orçamento';
    FCupom.RLLabel11.Visible := True;
    FCupom.ACBrBarCode1.Text := FMain.cart_id.ToString;

    FCupom.RLReport1.Preview()

  end;
end;

procedure TFCart.sbSubQtdClick(Sender: TObject);
begin
  alteraQtd('-', 1);
end;

procedure TFCart.SpeedButton1Click(Sender: TObject);
var
  qry: String;
begin
  sOrc := '';
  if InputQuery('Buscar Orçamento', 'Digite o Nº do Orçamento:', sOrc) then
  begin
    qry := 'SELECT c.id, c.nome_cliente, c.pes_id, ' +
      '( SELECT SUM(qtd*preco) as total FROM carrinho_itens ci ' +
      ' WHERE ci.cart_id = c.id ) as VlrTotal, per_desco, vlr_desco FROM carrinho c ';
    qry := qry + ' WHERE c.id = ' + sOrc + ';';
    DM.DoDatabaseQuery(DM.FDQryCart, qry);
    if DM.FDQryCart.Eof then
    begin
      Application.MessageBox('Orçamento não encontrado !', 'Busca Orçamento',
        MB_ICONINFORMATION);
      Abort;
    end;
    lblOrc.Caption := sOrc;

    with DM.FDQryCartItens, SQL do
    begin
      Close;
      Clear;
      Add('SELECT * FROM carrinho_itens ci ');
      Add('INNER JOIN produtos p ON p.id = ci.pro_id ');
      Add('LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id ');
      Add('WHERE ci.cart_id = ' + sOrc);
//      savetofile('_SpeedButton1Click.sql');

      Open;
    end;
    with DM.FDQryConsumidor, SQL do
    begin
      Close;
      Clear;
      Add('SELECT * FROM pessoas WHERE id = ' + DM.FDQryCart.FieldByName
        ('pes_id').AsString);
      Open;
    end;
    sumTotal;
  end;
end;

procedure TFCart.SpeedButton2Click(Sender: TObject);
begin
  while not DBGrid1.DataSource.DataSet.Eof do
  begin
    DBGrid1.DataSource.DataSet.First;
    DBGrid1.DataSource.DataSet.Delete;
    Next;
  end;
end;

procedure TFCart.SpeedButton3Click(Sender: TObject);
begin
  if not DBGrid1.DataSource.DataSet.Eof then
  begin
    TFAcrescimos.Create(Application).ShowModal;
    DBGrid1.DataSource.DataSet.Active := False;
    DBGrid1.DataSource.DataSet.Active := True;
    sumTotal;
  end;
end;

procedure TFCart.sumTotal;
begin
  with DM.FDQryCartItens do
  begin
    total := 0;
    DisableControls;
    First;
    while not Eof do
    begin
      total := total + FieldByName('subTotal').Value;
      Next;
    end;
    EnableControls;
    First;
    lblItens.Caption := IntToStr(RecordCount);

  end;
  lblTotal.Caption := FormatFloat('#,###,##0.00', total);
end;

procedure TFCart.Timer1Timer(Sender: TObject);
begin
  Self.FormActivate(Sender);
end;

procedure TFCart.alteraQtd(acao: Char; qtd: Integer);
begin
  // if DBCtrlGrid1.DataSource.DataSet.FieldValues['qtd']  then
  if not DBGrid1.DataSource.DataSet.Eof then
  begin

    with DM.FDQrySQL, SQL do
    begin
      Close;
      Clear;
      Add('UPDATE carrinho_itens SET qtd = qtd ' + acao + ' ' + qtd.ToString +
        ' WHERE 1=1 AND cart_id = ' + DBGrid1.DataSource.DataSet.FieldByName
        ('cart_id').AsString + ' AND ' + ' pro_id = ' +
        DBGrid1.DataSource.DataSet.FieldByName('pro_id').AsString +
        ' AND apr_id = ' + DBGrid1.DataSource.DataSet.FieldByName('apr_id')
        .AsString);
      if acao = '-' then
        Add(' AND qtd > 1 ');
      ExecSQL;
      Close;
    end;
    DM.FDQryCartItens.Active := False;
    DM.FDQryCartItens.Active := True;
    sumTotal;
    Application.ProcessMessages;
  end;
end;

end.
