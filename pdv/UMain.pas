unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.ToolWin, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.ButtonGroup, Vcl.Buttons, DataSet.Serialize, UComum ;

type
  TFMain = class(TForm)
    StatusBar1: TStatusBar;
    ToolBar1: TToolBar;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    EdPesq: TEdit;
    bBuscar: TButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    Panel2: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Panel3: TPanel;
    DBMemo1: TDBMemo;
    DBText1: TDBText;
    Label2: TLabel;
    rbBuscaNome: TRadioButton;
    rbBuscaRef: TRadioButton;
    rbBuscaEan: TRadioButton;
    Label3: TLabel;
    rbBuscaMarca: TRadioButton;
    procedure FormActivate(Sender: TObject);
    procedure bBuscarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure rbBuscaNomeClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cart_id, pro_id, apr_id, ja_tem_desco: Integer;
    preco, qtd: real;
    function iif(exp, exp1, exp2: variant): variant;
    function isNull(exp: variant): Boolean;
  end;

var
  FMain: TFMain;

implementation

Uses UDM, UQtd, UCart, UPrincipal, UCaixa, USelectPessoa, UBuscaOrc;
{$R *.dfm}

procedure TFMain.bBuscarClick(Sender: TObject);
var
  qry, qry2: String;
begin

  if (Length(EdPesq.Text) = 13) and (CharInSet(EdPesq.Text[1], ['0' .. '9']))
  then
    rbBuscaEan.Checked := True;

  qry := 'SELECT p.*, pa.*, f.nome as marca '
    + ' , CASE WHEN pa.per_desc > 0 THEN '
    + 'FORMAT(COALESCE(p.precov-(p.precov*pa.per_desc/100),0), 2, "de_DE") ELSE FORMAT(COALESCE(p.precov,0), 2, "de_DE") END prcMAC '
    + 'FROM produtos p'
    + ' LEFT JOIN pro_apresentacao pa ON pa.pro_id = p.id'
    + ' INNER JOIN fabricantes f ON p.fab_id = f.id'
    + ' LEFT JOIN pro_for pf ON pf.pro_id = p.id '
    + ' WHERE 1 = 1 AND sit = "L" ';

  if Length(EdPesq.Text) > 0 then
  begin
    if rbBuscaNome.Checked then
      qry2 := 'AND p.nome LIKE "%' + EdPesq.Text + '%"'
    else if rbBuscaEan.Checked then
      qry2 := 'AND ean = "' + EdPesq.Text + '"'
    else if rbBuscaRef.Checked then
      qry2 := 'AND pf.cprod = "' + EdPesq.Text + '"'
    else if rbBuscaMarca.Checked then
      qry2 := 'AND f.nome LIKE "%' + EdPesq.Text + '%"';

  end;

  DM.DoDatabaseQuery(DM.FDQryBuscaPro, qry + qry2 + ' ORDER BY p.nome');

{  with DM.FDQryBuscaPro, SQL do
  begin
    Close;
    Clear;
    Add(qry + qry2 + ' ORDER BY p.nome');
    Open;
    DBGrid1.SetFocus;}
    if DM.FDQryBuscaPro.Eof then
    begin
      Application.MessageBox('Produto não encontrado !', 'Busca produto',
        MB_ICONINFORMATION);
      EdPesq.SetFocus;
    end;
//  end;
  EdPesq.Clear;
end;

procedure TFMain.Button1Click(Sender: TObject);
begin
  Application.CreateForm(TFBuscaOrc, FBuscaOrc);
  FBuscaOrc.ShowModal;
//    Application.CreateForm(TFSelectPessoa, FSelectPessoa);
//    FSelectPessoa.ShowModal;

end;

procedure TFMain.FormActivate(Sender: TObject);
var qry:String;
begin
  with DM, FDQryOpe do
  begin
    ParamByName('id').AsInteger := FPrincipal.iOperador;
    Open;
  end;

  qry := 'SELECT cxa.id, cxa.createdAt, cxa.createdHr, cxa.vlr_fundo, '
    + ' cxa.ope_id, usr.username '
    + ' FROM caixa cxa INNER JOIN users usr ON usr.id = cxa.ope_id '
    + ' WHERE closedAt is null AND cxa.ope_id = ' + FPrincipal.iOperador.ToString
    + ' ORDER BY createdAt DESC ';
  DM.DoDatabaseQuery(DM.FDQryCaixa, qry);
  with DM, FDQryCaixa do
  begin
//    FMain.Enabled := (RecordCount>0);
    FMain.StatusBar1.Panels[1].Text := Se(RecordCount>0, 'CAIXA ABERTO', 'CAIXA FECHADO');
    FMain.StatusBar1.Panels[2].Text := 'OPERADOR: ' + DM.FDQryOpe.FieldValues['username'];
{
    if not (RecordCount>0) then
      if FCaixa = nil then
      begin
        TFCaixa.Create(Application).Show;
        Exit;
      end;
}
  end;
  EdPesq.Clear;
  EdPesq.SetFocus;
end;

procedure TFMain.FormCreate(Sender: TObject);
var qry:String;
begin
  with DM, FDQryOpe do
  begin
    ParamByName('id').AsInteger := FPrincipal.iOperador;
    Open;
  end;
  qry := 'SELECT cxa.id, cxa.createdAt, cxa.createdHr, cxa.vlr_fundo, '
    + ' cxa.ope_id, usr.username '
    + ' FROM caixa cxa INNER JOIN users usr ON usr.id = cxa.ope_id '
    + ' WHERE closedAt is null AND cxa.ope_id = ' + FPrincipal.iOperador.ToString
    + ' ORDER BY createdAt DESC ';
  DM.DoDatabaseQuery(DM.FDQryCaixa, qry);
  with DM, FDQryCaixa do
  begin
//    FMain.Enabled := (RecordCount>0);
    FMain.StatusBar1.Panels[1].Text := Se(RecordCount>0, 'CAIXA ABERTO', 'CAIXA FECHADO');
    FMain.StatusBar1.Panels[2].Text := 'OPERADOR: ' + DM.FDQryOpe.FieldValues['username'];
//    if not (RecordCount>0) then
//      if FCaixa = nil then
//        TFCaixa.Create(Self).Show;
  end;

  { Teste data-serialize }
  {
  with DM do
  begin
    cdsProdutos.FieldDefs.Add('id', ftInteger);
    cdsProdutos.FieldDefs.Add('ean', ftString, 16);
    cdsProdutos.FieldDefs.Add('cprod', ftString, 24);
    cdsProdutos.FieldDefs.Add('nome', ftString, 128);
    cdsProdutos.FieldDefs.Add('descricao', ftString, 128);
    cdsProdutos.FieldDefs.Add('un', ftString, 8);
    cdsProdutos.FieldDefs.Add('qtd_emb', ftFloat);
    cdsProdutos.FieldDefs.Add('ncm', ftString, 8);
    cdsProdutos.FieldDefs.Add('cest', ftString, 7);
    cdsProdutos.FieldDefs.Add('img', ftString, 128);
    cdsProdutos.FieldDefs.Add('sit', ftString, 1);
    cdsProdutos.FieldDefs.Add('mlv', ftFloat);
    cdsProdutos.FieldDefs.Add('mla', ftFloat);
    cdsProdutos.FieldDefs.Add('custoa', ftFloat);
    cdsProdutos.FieldDefs.Add('custov', ftFloat);
    cdsProdutos.FieldDefs.Add('precov', ftFloat);
    cdsProdutos.FieldDefs.Add('precoa', ftFloat);
    cdsProdutos.FieldDefs.Add('showpv', ftBoolean);
    cdsProdutos.FieldDefs.Add('showpa', ftBoolean);
    cdsProdutos.FieldDefs.Add('fab_id', ftInteger);
    cdsProdutos.FieldDefs.Add('cat_id', ftInteger);
    cdsProdutos.FieldDefs.Add('createdAt', ftDate);
    cdsProdutos.CreateDataSet;
    if not(cdsProdutos.Active) then
      cdsProdutos.Open;
    cdsProdutos.EmptyDataSet;
    Memo := TStringList.Create;
    Memo.LoadFromFile('..\..\..\json\produtos.json');
    cdsProdutos.LoadFromJSON(Memo.Text);
    Memo.Free;
  end;
  }
end;

procedure TFMain.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if ssAlt in Shift then
    case Key of
      77:
        rbBuscaMarca.Checked := True;
      78:
        rbBuscaNome.Checked := True;
      82:
        rbBuscaRef.Checked := True;
      69:
        rbBuscaEan.Checked := True;
    end;

  if (VK_RETURN = Key) then
  begin
    if DBGrid1.Focused then
    begin
      Key := 0;

      if (DBGrid1.DataSource.State in [dsBrowse]) and (not DBGrid1.DataSource.DataSet.Eof) then
      begin
        pro_id := DBGrid1.DataSource.DataSet.FieldByName('id').Value;
        apr_id := iif(isNull(DBGrid1.DataSource.DataSet.FieldByName('id_1')
          .Value), 0, DBGrid1.DataSource.DataSet.FieldByName('id_1').Value);
        preco := DBGrid1.DataSource.DataSet.FieldByName('prcMAC').Value;
        ja_tem_desco :=
        iif(DBGrid1.DataSource.DataSet.FieldByName('per_desc').Value > 0, 1, 0);

        if FQtd = nil then
          Application.CreateForm(TFQtd, FQtd);
        FQtd.ShowModal;
      end;
    end;
    if EdPesq.Focused then
      bBuscar.Click
  end;

  if VK_F12 = Key then
    Key := 0;

  if VK_F10 = Key then
  begin
    Key := 0;
//    if DBGrid1.DataSource.DataSet.RecordCount > 0 then
//    begin
      if FCart = nil then
        Application.CreateForm(TFCart, FCart);
      FCart.Show;
//    end;
  end;

  if VK_ESCAPE = Key then
    FPrincipal.Close;

  if VK_DOWN = Key then
    DBGrid1.SetFocus;

end;

procedure TFMain.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, ['0' .. '9', 'a' .. 'z', 'A' .. 'Z']) and DBGrid1.Focused
  then
  begin
    with EdPesq do
    begin
      Text := Key;
      SetFocus;
      SelStart := 2;
      SelLength := 0;
    end;
  end;

end;

procedure TFMain.rbBuscaNomeClick(Sender: TObject);
begin
  EdPesq.SetFocus;
end;

procedure TFMain.SpeedButton1Click(Sender: TObject);
begin
  ToolButton1.Click;
end;

procedure TFMain.SpeedButton3Click(Sender: TObject);
begin
  ToolButton4.Click;
end;

procedure TFMain.SpeedButton4Click(Sender: TObject);
begin
  ToolButton2.Click;
end;

procedure TFMain.ToolButton1Click(Sender: TObject);
begin
  if FCart = nil then
    Application.CreateForm(TFCart, FCart);
  FCart.Show;
end;

procedure TFMain.ToolButton2Click(Sender: TObject);
begin
  FMain.Font.Size := FMain.Font.Size + 1;
  DBGrid1.Font.Size := DBGrid1.Font.Size + 1;
  DBGrid1.TitleFont.Size := DBGrid1.TitleFont.Size + 1;
  Application.ProcessMessages;
end;

procedure TFMain.ToolButton4Click(Sender: TObject);
begin
  FMain.Font.Size := FMain.Font.Size - 1;
  DBGrid1.Font.Size := DBGrid1.Font.Size - 1;
  DBGrid1.TitleFont.Size := DBGrid1.TitleFont.Size - 1;
  Application.ProcessMessages;
end;

function TFMain.iif(exp, exp1, exp2: variant): variant;
begin
  if exp then
    result := exp1
  else
    result := exp2;
end;

function TFMain.isNull(exp: variant): Boolean;
begin
  result := (exp = null);
end;

end.
