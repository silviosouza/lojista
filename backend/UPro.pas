unit UPro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, UDM, ACBrBase, ACBrEnterTab;

type
  TFPro = class(TFFab)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Label10: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    Label11: TLabel;
    rgCampo: TRadioGroup;
    ts2: TTabSheet;
    DBNavigator2: TDBNavigator;
    PageControl2: TPageControl;
    tsList: TTabSheet;
    DBGrid2: TDBGrid;
    tsDet: TTabSheet;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    tsPrecificar: TTabSheet;
    Label17: TLabel;
    DBEdit15: TDBEdit;
    Label18: TLabel;
    GroupBox1: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Label26: TLabel;
    btnSalvar: TBitBtn;
    Edit3: TEdit;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    sbFabRefresh: TSpeedButton;
    sbCatRefresh: TSpeedButton;
    SpeedButton1: TSpeedButton;
    rgSit: TRadioGroup;
    tsEstoque: TTabSheet;
    Label34: TLabel;
    DBEdit27: TDBEdit;
    Label35: TLabel;
    DBEdit28: TDBEdit;
    DBGrid3: TDBGrid;
    Label36: TLabel;
    Label37: TLabel;
    Edit4: TEdit;
    Edit5: TEdit;
    btnCancel: TBitBtn;
    btnOk: TBitBtn;
    btntsCancel: TBitBtn;
    Label38: TLabel;
    DBEdit29: TDBEdit;
    tsRef: TTabSheet;
    DBGrid4: TDBGrid;
    Edit16: TEdit;
    Edit17: TEdit;
    Edit18: TEdit;
    Edit19: TEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    Edit25: TEdit;
    Edit26: TEdit;
    Label4: TLabel;
    Label39: TLabel;
    DBEdit4: TDBEdit;
    DBEdit16: TDBEdit;
    btnNovo: TBitBtn;
    btnDescartar: TBitBtn;
    btnSave: TBitBtn;
    btnNew: TBitBtn;
    btnGuardar: TBitBtn;
    btnCancelar: TBitBtn;
    btnEdit: TBitBtn;
    btnAlterar: TBitBtn;
    procedure sbPesqClick(Sender: TObject);
    procedure tsFichaShow(Sender: TObject);
    procedure DBNavigator2Click(Sender: TObject; Button: TNavigateBtn);
    procedure ts2Show(Sender: TObject);
    procedure ts1Show(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tsListaShow(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tsPrecificarShow(Sender: TObject);
    procedure calcPV(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure tsFichaEnter(Sender: TObject);
    procedure sbFabRefreshClick(Sender: TObject);
    procedure sbCatRefreshClick(Sender: TObject);
    procedure tsPrecificarEnter(Sender: TObject);
//    procedure SpeedButton1Click(Sender: TObject);
    procedure tsEstoqueEnter(Sender: TObject);
    procedure Edit4Change(Sender: TObject);
    procedure Edit5Change(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure Edit5Exit(Sender: TObject);
    procedure Edit4Enter(Sender: TObject);
    procedure Edit5Enter(Sender: TObject);
    procedure btntsCancelClick(Sender: TObject);
    procedure edPesqKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure PageControl3Changing(Sender: TObject; var AllowChange: Boolean);
    procedure tsRefShow(Sender: TObject);
    procedure DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure Edit2Change(Sender: TObject);
    procedure Edit26Exit(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure rgCampoClick(Sender: TObject);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnDescartarClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure btnGuardarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure tsDetShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    bolVarIsNull, bolPendente, bolInsert: Boolean;
    custov, precov: Real;
    intIdProEnt: Integer;

    procedure qrProBeforePost
    (DataSet: TDataSet);
    procedure dsProStateChange(Sender: TObject);
    procedure qrProAfterPost(DataSet: TDataSet);
    procedure GetEstoque;
    procedure dsProEstAfterScroll(DataSet: TDataSet);
    procedure dsProEntradaStateChange(Sender: TObject);
    procedure qrProBeforeInsert(DataSet: TDataSet);
    procedure GetFor;
    procedure EditKeyPress(Sender: TObject; var Key: Char);
    procedure EditExit(Sender: TObject);
    procedure dsApresStateChange(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPro: TFPro;

implementation

uses
  System.JSON, UComum, UHelp;

{$R *.dfm}

procedure TFPro.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
  begin
    if FHelp = nil then
      Application.CreateForm(TFHelp,FHelp);
    FHelp.Memo1.Lines.Add('Se a embalagem do produto adquirido for diferente de '
    +'unidade, deve ser informada a quantidade aqui.');
    FHelp.ShowModal;
  end;
end;

procedure TFPro.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9'] then
  begin
    edPesq.SetFocus;
    edPesq.SelLength := 0;
    edPesq.Text := Key;
    edPesq.SelStart := 2;
  end;
end;

procedure TFPro.qrProBeforeInsert(DataSet: TDataSet);
begin
  tsFicha.Show;
  DBEdit9.Enabled := True;
  bolInsert := True;
end;

procedure TFPro.DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
begin
  if Button in [nbNext, nbPrior, nbFirst, nbLast] then
    GetFor;
end;

procedure TFPro.DBNavigator2Click(Sender: TObject; Button: TNavigateBtn);
begin
  // inherited;
  if Button in [nbInsert, nbEdit] then
  begin
    tsDet.Show;
    if Button = nbInsert then
      DM.qrApres.FieldValues['pro_id'] := DM.qrPro.FieldValues['id'];
  end;
end;

procedure TFPro.FormCreate(Sender: TObject);
begin
  // inherited;
  tsLista.Show;
  DBGrid1.DataSource := DM.dsPro;
  DBNavigator1.DataSource := DM.dsPro;
  DBEdit1.DataSource := DM.dsPro;
  DBEdit2.DataSource := DM.dsPro;
  DBEdit3.DataSource := DM.dsPro;
  DBEdit4.DataSource := DM.dsPro;
  DBEdit5.DataSource := DM.dsPro;
  DBEdit6.DataSource := DM.dsPro;
  DBEdit7.DataSource := DM.dsPro;
  DBEdit8.DataSource := DM.dsPro;
  DBEdit9.DataSource := DM.dsPro;
  DBLookupComboBox1.DataSource := DM.dsPro;
  DBLookupComboBox1.ListSource := DM.dsLstFab;
  DBLookupComboBox2.DataSource := DM.dsPro;
  DBLookupComboBox2.ListSource := DM.dsLstCat;
  DBGrid2.DataSource := DM.dsApres;
  DBNavigator2.DataSource := DM.dsApres;

  DBEdit10.DataSource := DM.dsPro;
  DBEdit11.DataSource := DM.dsApres;
  DBEdit12.DataSource := DM.dsApres;
  DBEdit13.DataSource := DM.dsApres;
  DBEdit14.DataSource := DM.dsApres;

  DBEdit15.DataSource := DM.dsPro;
  DBEdit16.DataSource := DM.dsPro;
  DBEdit27.DataSource := DM.dsPro;
  DBEdit28.DataSource := DM.dsPro;
  DBEdit29.DataSource := DM.dsPro;

  DBGrid3.DataSource := DM.dsProEst;
  DBGrid4.DataSource := DM.dsLstRefFor;

  DM.qrPro.BeforePost := qrProBeforePost;
  DM.qrPro.AfterPost := qrProAfterPost;
  DM.dsPro.OnStateChange := dsProStateChange;
  DM.dsPro.DataSet.AfterScroll := dsProEstAfterScroll;
  DM.dsProEntrada.OnStateChange := dsProEntradaStateChange;
  DM.qrPro.BeforeInsert := qrProBeforeInsert;
  DM.dsApres.OnStateChange := dsApresStateChange;

  Edit16.OnKeyPress := EditKeyPress;
  Edit17.OnKeyPress := EditKeyPress;
  Edit18.OnKeyPress := EditKeyPress;
  Edit19.OnKeyPress := EditKeyPress;
  Edit20.OnKeyPress := EditKeyPress;
  Edit21.OnKeyPress := EditKeyPress;
  Edit22.OnKeyPress := EditKeyPress;
  Edit23.OnKeyPress := EditKeyPress;
  Edit24.OnKeyPress := EditKeyPress;
  Edit25.OnKeyPress := EditKeyPress;
  Edit26.OnKeyPress := EditKeyPress;
  // DM.qrPro.Open;
end;

procedure TFPro.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin

  if ssCtrl in Shift then
  begin
    case Chr(Key) of
      'a': btnEdit.Click;
      'A': btnEdit.Click;
      'n': btnNovo.Click;
      'N': btnNovo.Click;
      'l': tsLista.Show;
      'L': tsLista.Show;
      'f': tsFicha.Show;
      'F': tsFicha.Show;
      'e': tsEstoque.Show;
      'E': tsEstoque.Show;
      'r': tsRef.Show;
      'R': tsRef.Show;
    end;
  end
  else if not edPesq.Focused and tsLista.Focused then
    if Chr(Key) in ['a' .. 'z', 'A' .. 'Z', '0' .. '9'] then
    begin
      edPesq.SetFocus;
      edPesq.SelLength := 0;
      edPesq.Text := Chr(Key);
      edPesq.SelStart := 2;
  //    Key := 0;
    end;



end;

procedure TFPro.FormShow(Sender: TObject);
begin
  // inherited;
  tsLista.Show;
  PageControl3.TabIndex := 0;
end;

procedure TFPro.sbCatRefreshClick(Sender: TObject);
begin
  // inherited;
  with DM.qrLstCat do
  begin
    Close;
    Open;
  end;
end;

procedure TFPro.sbFabRefreshClick(Sender: TObject);
begin
  // inherited;
  with DM.qrLstFab do
  begin
    Close;
    Open;
  end;
end;

procedure TFPro.sbPesqClick(Sender: TObject);
var
  qry, sqlOriginal: String;
  ehNumero: Integer;
begin

  sqlOriginal := DM.qrPro.SQL.Text;

  qry := 'SELECT p.id, p.ean,p.nome, p.un, p.qtd_emb, p.sit, p.createdAt, ' +
    ' ROUND(p.custov,4) AS custov, ROUND(p.precov,2) AS precov, f.nome Marca, ' +
    ' c.nome Categoria, ROUND(p.mlv,2) AS mlv, p.cat_id, p.fab_id, p.cest, ' +
    ' p.ncm, p.descricao, p.cprod FROM produtos p ' +
    ' LEFT JOIN fabricantes f ON f.id = p.fab_id ' +
    ' LEFT JOIN pro_for pf ON p.id = pf.pro_id ' +
    ' LEFT JOIN categorias c ON c.id = p.cat_id WHERE 1=1 ';

  case rgSit.ItemIndex of
    1:
      qry := qry + ' AND sit = "L" ';
    2:
      qry := qry + ' AND sit = "P" ';
  end;

  if not(edPesq.Text = '') then
  begin

//    if rgCampo.ItemIndex = 1 then
//      qry := qry + ' AND pf.cProd = "' + edPesq.Text + '"';

    if not TryStrToInt(edPesq.Text, ehNumero) then
    begin
      case rgIniOuQqParte.ItemIndex of
        0:
          begin
            case rgCampo.ItemIndex of
              0:
                qry := qry + ' AND p.nome LIKE "%' + edPesq.Text + '%"';
              1:
                qry := qry + ' AND pf.cProd = "' + edPesq.Text + '"';
              2:
                qry := qry + ' AND f.nome LIKE "%' + edPesq.Text + '%"';
              3:
                qry := qry + ' AND c.nome LIKE "%' + edPesq.Text + '%"';
            end;
          end;
        1:
          begin
            case rgCampo.ItemIndex of
              0:
                qry := qry + ' AND p.nome LIKE "' + edPesq.Text + '%"';
              1:
                qry := qry + ' AND f.nome LIKE "' + edPesq.Text + '%"';
              2:
                qry := qry + ' AND c.nome LIKE "' + edPesq.Text + '%"';
            end;
          end;
      end;

    end
    else
      case rgCampo.ItemIndex of
        0:
          qry := qry + ' AND p.id = ' + edPesq.Text;
        1:
          qry := qry + ' AND pf.cProd = ' + edPesq.Text;
        2:
          qry := qry + ' AND p.fab_id = ' + edPesq.Text;
        3:
          qry := qry + ' AND p.cat_id = ' + edPesq.Text;
      end;

  end;
  qry := qry + ' ORDER BY p.nome';

  DM.DoDatabaseQuery(DM.qrPro, qry);

  DBGrid1.SetFocus;
  edPesq.Clear;

end;
{
procedure TFPro.SpeedButton1Click(Sender: TObject);
var
  LJSONArray: TJSONArray;
  txtPro: TMemo;
begin
  LJSONArray := DM.qrPro.ToJSONArray; // export all records
  txtPro := TMemo.Create(Self);
  txtPro.Text := LJSONArray.Format;
  txtPro.Lines.SaveToFile('..\..\..\json\produtos.json');
  LJSONArray.Free;
end;
}
procedure TFPro.GetFor;
begin
  DM.qrLstRefFor.Close;
  DM.qrLstRefFor.ParamByName('pro_id').Value := DM.qrProid.Value;
  DM.qrLstRefFor.Open;
end;

procedure TFPro.tsRefShow(Sender: TObject);
begin
  GetFor;
end;

procedure TFPro.ts1Show(Sender: TObject);
begin
  PageControl1.TabIndex := 0;
  ACBrEnterTab1.EnterAsTab := False;
end;

procedure TFPro.ts2Show(Sender: TObject);
begin
  ACBrEnterTab1.EnterAsTab := True;
  with DM, qrApres do
  begin
    ParamByName('pro_id').AsString := DBEdit1.Text;
    Close;
    Open;
  end;
end;

procedure TFPro.tsDetShow(Sender: TObject);
begin
  DBEdit12.SetFocus;
end;

procedure TFPro.GetEstoque;
var
  qry: String;
begin
  // inherited;
  qry := 'SELECT f.nome Local, pe.pro_saldo Saldo, pe.min Min, pe.max Max ' +
    ' FROM pro_estoque pe ' + ' LEFT JOIN filiais f ON f.id = pe.estoque_id ' +
    ' WHERE pe.pro_id = ' + Se(DM.qrPro.RecordCount > 0,
    IntToStr(DM.qrPro.FieldValues['id']), 0);
  DM.DoDatabaseQuery(DM.qrProEst, qry);
end;

procedure TFPro.PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
begin
  AllowChange := DM.qrPro.Active;
end;

procedure TFPro.PageControl3Changing(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  AllowChange := DM.qrPro.Active;
end;

procedure TFPro.tsEstoqueEnter(Sender: TObject);
begin
  // inherited;
  GetEstoque;
end;

procedure TFPro.dsProEstAfterScroll(DataSet: TDataSet);
begin
  if tsEstoque.Showing then
  begin
    GetEstoque;
    Edit4.Text := Se(VarIsNull(DM.qrProEst.FieldValues['min']), 0,
      DM.qrProEst.FieldValues['min']);
    Edit5.Text := Se(VarIsNull(DM.qrProEst.FieldValues['max']), 0,
      DM.qrProEst.FieldValues['max']);
  end;
end;

procedure TFPro.tsFichaEnter(Sender: TObject);
begin
  inherited;
  DM.qrLstFab.Open;
  DM.qrLstCat.Open;
  ACBrEnterTab1.EnterAsTab := True;
end;

procedure TFPro.tsFichaShow(Sender: TObject);
begin
  DBEdit3.SetFocus;
end;

procedure TFPro.tsListaShow(Sender: TObject);
begin
//  inherited;
  edPesq.SetFocus;
  ACBrEnterTab1.EnterAsTab := False;
end;

procedure TFPro.tsPrecificarEnter(Sender: TObject);
begin
  // inherited;

end;

procedure TFPro.tsPrecificarShow(Sender: TObject);
var
  qry: String;
begin
  // inherited;
  ACBrEnterTab1.EnterAsTab := True;

  Edit16.SetFocus;

  custov := 0;
  precov := 0;

  qry := 'SELECT pe.*, de.id, de.entrada_at FROM pro_for pf ' +
    ' INNER JOIN pro_entrada pe ON pe.cprod= pf.cprod' +
    ' LEFT JOIN doc_entrada de ON de.id = pe.idDoc ' + ' WHERE pf.pro_id = ' +
    DBEdit1.Text + ' ORDER BY de.entrada_at DESC';

  DM.DoDatabaseQuery(DM.qrProEntrada, qry);

  intIdProEnt := DM.qrProEntradaid.AsInteger;

  Edit16.Text := Se(DM.qrProEntradavUnCom.AsString = '', '0,00',
    DM.qrProEntradavUnCom.AsString);
  Edit17.Text := Se(DM.qrProEntradapcred_icms.AsString = '', '0,00',
    DM.qrProEntradapcred_icms.AsString);
  Edit18.Text := Se(DM.qrProEntradavcred_icms.AsString = '', '0,00',
    DM.qrProEntradavcred_icms.AsString);
  Edit19.Text := Se(DM.qrProEntradavicmsst.AsString = '', '0,00',
    DM.qrProEntradavicmsst.AsString);
  Edit20.Text := Se(DM.qrProEntradapicmsst.AsString = '', '0,00',
    DM.qrProEntradapicmsst.AsString);
  Edit21.Text := Se(DM.qrProEntradapfrete.AsString = '', '0,00',
    DM.qrProEntradapfrete.AsString);
  Edit22.Text := Se(DM.qrProEntradavfrete.AsString = '', '0,00',
    DM.qrProEntradavfrete.AsString);
  Edit23.Text := Se(DM.qrProEntradacusto_adic.AsString = '', '0,00',
    DM.qrProEntradacusto_adic.AsString);
  Edit24.Text := Se(DM.qrProEntradapipi.AsString = '', '0,00',
    DM.qrProEntradapipi.AsString);
  Edit25.Text := Se(DM.qrProEntradavipi.AsString = '', '0,00',
    DM.qrProEntradavipi.AsString);
  Edit26.Text := Se(DM.qrPromlv.AsString = '', '0,00', DM.qrPromlv.AsString);
  Edit1.Text := Se(DM.qrProcustov.AsString = '', '0,00',
    DM.qrProcustov.AsString);
  Edit2.Text := Se(DM.qrProprecov.AsString = '', '0,00',
    DM.qrProprecov.AsString);

  if DM.qrPro.Active then
  begin
    custov := Se(VarIsNull(DM.qrPro.FieldValues['custov']), 0,
      DM.qrProcustov.AsString);
    precov := Se(VarIsNull(DM.qrPro.FieldValues['precov']), 0,
      DM.qrProprecov.AsString);

  end;

  Edit1.Text := FloatToStr(custov);
  Edit2.Text := FloatToStr(precov);

end;

procedure TFPro.btnAlterarClick(Sender: TObject);
begin
  DM.qrApres.Edit;
  tsDet.Show;
end;

procedure TFPro.btnCancelarClick(Sender: TObject);
begin
  DM.qrApres.Cancel;
end;

procedure TFPro.btnCancelClick(Sender: TObject);
begin
  // inherited;
  Edit4.Clear;
  Edit5.Clear;
  btnCancel.Enabled := False;
  btnOk.Enabled := False;
end;

procedure TFPro.btnDescartarClick(Sender: TObject);
begin
  DM.qrPro.Cancel;
end;

procedure TFPro.btnEditClick(Sender: TObject);
begin
  DM.qrPro.Edit;
end;

procedure TFPro.btnGuardarClick(Sender: TObject);
begin
  DM.qrApres.Post;
end;

procedure TFPro.btnNewClick(Sender: TObject);
begin
  DM.qrApres.Insert;
  tsDet.Show;
end;

procedure TFPro.btnNovoClick(Sender: TObject);
begin
  DM.qrPro.Insert;
end;

procedure TFPro.btnOkClick(Sender: TObject);
var
  qry: String;
begin
  // inherited;
  if (Length(Edit4.Text) > 0) or (Length(Edit5.Text) > 0) then
  begin
    qry := 'UPDATE pro_estoque SET min = ' + Edit4.Text + ', max = ' +
      Edit5.Text + ' WHERE pro_id = ' + DM.qrPro.FieldByName('id').AsString;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    Edit4.Clear;
    Edit5.Clear;
    btnCancel.Enabled := False;
    btnOk.Enabled := False;
    GetEstoque;
  end;
end;

procedure TFPro.btnSalvarClick(Sender: TObject);
var
  qry, status: String;
begin
  // inherited
  FormatSettings.DecimalSeparator := '.';
  DM.SpigConnection.StartTransaction;

  qry := 'BEGIN';
  DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

  if DM.qrProEntrada.Eof then
    qry := 'INSERT IGNORE INTO pro_for (pro_id, cProd) VALUES ( ' + DBEdit1.Text +
      ', "_F' + DBEdit1.Text + '"); ' + ' INSERT IGNORE INTO pro_entrada (cProd, ' +
      'pcred_icms, vcred_icms, picmsst, vicmsst, pfrete, vfrete, custo_adic, ' +
      'pipi, vipi, vUnCom, vUnTrib) VALUES ( "_F' + DBEdit1.Text + '", ' +
      TrocarSepDec(Edit17.Text,',','.') + ', ' +
      TrocarSepDec(Edit18.Text,',','.') + ', ' +
      TrocarSepDec(Edit20.Text,',','.') + ', ' + TrocarSepDec(Edit19.Text,',','.') +
      ', ' + TrocarSepDec(Edit21.Text,',','.') + ', ' +
      TrocarSepDec(Edit22.Text,',','.') + ', ' + TrocarSepDec(Edit23.Text,',','.') +
    ', ' + TrocarSepDec(Edit24.Text,',','.') + ', ' + TrocarSepDec(Edit25.Text,',','.') +
    ', ' + TrocarSepDec(Edit16.Text,',','.') + ', ' + TrocarSepDec(Edit16.Text,',','.') +
    '); '
  else
    qry := 'UPDATE pro_entrada SET pcred_icms = ' + TrocarSepDec(Edit17.Text,',','.') +
    ', vcred_icms = ' + TrocarSepDec(Edit18.Text,',','.') + ', picmsst = ' +
    TrocarSepDec(Edit20.Text,',','.') +
    ', vicmsst = ' + TrocarSepDec(Edit19.Text,',','.') + ', pfrete = ' +
    TrocarSepDec(Edit21.Text,',','.') +
    ', vfrete = ' + TrocarSepDec(Edit22.Text,',','.') + ', custo_adic = ' +
    TrocarSepDec(Edit23.Text,',','.') +
    ', pipi = ' + TrocarSepDec(Edit24.Text,',','.') + ', vipi = ' +
    TrocarSepDec(Edit25.Text,',','.') +
    ', vUnCom = ' + TrocarSepDec(Edit16.Text,',','.') + ', vUnTrib = ' +
    TrocarSepDec(Edit16.Text,',','.') + ' WHERE id = ' + intIdProEnt.ToString + ';';

  try
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    status := Se((DM.qrProfab_id.AsInteger = 0) or (DM.qrProcat_id.AsInteger = 0), 'P', 'L');

    qry := 'UPDATE produtos SET mlv = ' + TrocarSepDec(Edit26.Text,',','.') +
    ', custov = ' + FloatToStr(custov) + ', precov = ' + FloatToStr(precov) +
    ', sit = ' + QuotedStr(status) + ' WHERE id = ' + DBEdit1.Text + ';';

    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

    DM.SpigConnection.Commit;
    qry := 'COMMIT;';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    Application.MessageBox('Concluído !', 'Precificação', MB_ICONINFORMATION);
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

procedure TFPro.btnSaveClick(Sender: TObject);
begin
  DM.qrPro.Post;
end;

procedure TFPro.btntsCancelClick(Sender: TObject);
begin
  DM.qrProEntrada.Cancel;
  DM.qrPro.Cancel;
end;

procedure TFPro.calcPV(Sender: TObject);
begin
  Edit16.Text := Se(Edit16.Text = '', '0,00', Edit16.Text);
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

  if Edit16.Text <> '' then
  begin

    if not EditVazio(Edit17) then
      if (StrToFloat(Edit17.Text) >= 0) then
        Edit18.Text :=
          FloatToStr((StrToFloat(Edit16.Text) * StrToFloat(Edit17.Text)) / 100);

    if not EditVazio(Edit21) then
      if (StrToFloat(Edit21.Text) >= 0) then
        Edit22.Text :=
          FloatToStr((StrToFloat(Edit16.Text) * StrToFloat(Edit21.Text)) / 100);

    if not EditVazio(Edit24) then
      if (StrToFloat(Edit24.Text) >= 0) then
        Edit25.Text :=
          FloatToStr((StrToFloat(Edit16.Text) * StrToFloat(Edit24.Text)) / 100);

    if not EditVazio(Edit20) then
      if (StrToFloat(Edit20.Text) >= 0) then
        Edit19.Text :=
          FloatToStr((StrToFloat(Edit16.Text) * StrToFloat(Edit20.Text)) / 100);

    custov := StrToFloat(Edit16.Text) - StrToFloat(Edit18.Text) +
      StrToFloat(Edit22.Text) + StrToFloat(Edit19.Text) +
      StrToFloat(Edit23.Text) + StrToFloat(Edit25.Text);

    precov := custov + (custov * (StrToFloat(Edit26.Text) / 100));

    btnSalvar.Enabled := True;
  end;

end;

procedure TFPro.qrProBeforePost(DataSet: TDataSet);
var
  staStr: String;
begin

  if DataSet.State in [dsInsert] then
  begin
    if Application.MessageBox
      (PChar('Confira se a quantidade da embalagem está correta.' +
      'Pois não será possível alterar posteriormente!'), 'ATENÇÃO !!!',
      MB_ICONQUESTION + MB_OKCANCEL + MB_DEFBUTTON2) = mrCancel then
    begin
      tsFicha.Show;
      DBEdit9.SetFocus;
      Abort;
    end;
  end;

  bolVarIsNull := VarIsNull(DM.qrPro.FieldByName('qtd_emb').OldValue);
  { Estava sem valor }
  bolPendente := (DM.qrPro.FieldByName('sit').AsString = 'P');

  staStr := 'L';

  if DM.qrPro.FieldByName('qtd_emb').AsInteger = 0 then
  begin
    Application.MessageBox(PChar('A Quantidade da embalagem é obrigatória !' +
      #13 + 'Status do produto permanecerá PENDENTE'), 'Qtd na embalagem',
      MB_ICONWARNING);
    staStr := 'P';
  end;

  if DM.qrPro.FieldByName('precov').AsFloat = 0 then
  begin
    Application.MessageBox('A Precificação está pendente !', 'Precificar.',
      MB_ICONWARNING);
    staStr := 'P';
  end;

  if DM.qrPro.FieldByName('fab_id').AsFloat = 0 then
  begin
    Application.MessageBox('O Fabricante é necessário !', 'Precificar.',
      MB_ICONWARNING);
    staStr := 'P';
    tsFicha.Show;
    DBLookupComboBox1.SetFocus;
  end;

  if DM.qrPro.FieldByName('cat_id').AsFloat = 0 then
  begin
    Application.MessageBox('A Categoria é necessária !', 'Precificar.',
      MB_ICONWARNING);
    staStr := 'P';
    tsFicha.Show;
    DBLookupComboBox2.SetFocus;
  end;

  DM.qrPro.FieldByName('sit').AsString := staStr;

end;

procedure TFPro.rgCampoClick(Sender: TObject);
begin
  edPesq.SetFocus;
end;

procedure TFPro.dsProStateChange(Sender: TObject);
begin

  if not tsPrecificar.Showing then
  begin
    if (DM.dsPro.State in [dsEdit]) then
    begin
      tsFicha.Show;
      DBEdit9.Enabled := (DM.qrPro.FieldByName('sit').AsString = 'P');
    end;
  end
  else
  begin
    btnSalvar.Enabled := (DM.qrProEntrada.State in [dsInsert, dsEdit]) or
      (DM.qrPro.State in [dsInsert, dsEdit]);
    btntsCancel.Enabled := btnSalvar.Enabled;

  end;
  if tsFicha.Showing then
  begin
    btnSave.Enabled := (DM.dsPro.State in [dsEdit, dsInsert]);
    btnDescartar.Enabled := (DM.dsPro.State in [dsEdit, dsInsert]);
  end;
  btnNovo.Enabled :=  (DM.dsPro.State in [dsBrowse]);
  btnEdit.Enabled :=  (DM.dsPro.State in [dsBrowse]);
end;

procedure TFPro.Edit26Exit(Sender: TObject);
begin
  Edit1.Text := FloatToStr(custov);
  Edit2.Text := FloatToStr(precov);
  Edit3.Text := FloatToStr(custov * (StrToFloat(Edit26.Text) / 100));
end;

procedure TFPro.Edit2Change(Sender: TObject);
var
  mrgp, mrgv: Real;
begin
  precov := StrToFloat(Edit2.Text);
  if custov > 0 then
    mrgp := ((precov - custov) * 100) / custov;
  Edit26.Text := FloatToStr(mrgp);
  Edit3.Text := FloatToStr(custov * (StrToFloat(Edit26.Text) / 100));
end;

procedure TFPro.Edit2Exit(Sender: TObject);
var
  mrgp, mrgv: Real;
begin
  if Edit2.Modified then
  begin
    precov := StrToFloat(Edit2.Text);
    if custov > 0 then
      mrgp := ((precov - custov) * 100) / custov;
    Edit26.Text := FloatToStr(mrgp);
    Edit3.Text := FloatToStr(custov * (StrToFloat(Edit26.Text) / 100));
  end;
end;

procedure TFPro.Edit4Change(Sender: TObject);
begin
  // inherited;
  btnCancel.Enabled := True;
  btnOk.Enabled := True;
end;

procedure TFPro.Edit4Enter(Sender: TObject);
begin
  // inherited;
  Edit4.Text := Se(VarIsNull(DM.qrProEst.FieldValues['min']), 0,
    DM.qrProEst.FieldValues['min']);
end;

procedure TFPro.Edit5Change(Sender: TObject);
begin
  // inherited;
  Edit4Change(Sender);
end;

procedure TFPro.Edit5Enter(Sender: TObject);
begin
  // inherited;
  Edit5.Text := Se(VarIsNull(DM.qrProEst.FieldValues['max']), 0,
    DM.qrProEst.FieldValues['max']);
end;

procedure TFPro.Edit5Exit(Sender: TObject);
begin
  // inherited;
  Edit4.Text := Se(Length(Edit4.Text) = 0, 0, Edit4.Text);
  Edit5.Text := Se(Length(Edit5.Text) = 0, 0, Edit5.Text);
end;

procedure TFPro.edPesqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
//    sbPesqClick(Sender);
    Key := 0;
  end;
end;

procedure TFPro.qrProAfterPost(DataSet: TDataSet);
var
  sqlText, qry: String;
begin
  DM.qrPro.ApplyUpdates;
  DM.qrPro.CommitUpdates;
  if bolInsert then
  begin
    qry := 'INSERT IGNORE INTO pro_estoque (pro_id, estoque_id, exibir_na_venda) VALUES ('
      + DM.qrPro.FieldByName('id').AsString + ', 1, 1)';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
  end;

{  if bolVarIsNull and (DM.qrPro.FieldByName('qtd_emb').CurValue > 0) and
    (bolPendente) then}
  if (DM.qrPro.FieldByName('qtd_emb').CurValue > 1) and
    (bolPendente) then
  begin
    if Application.MessageBox('Atualizar saldo de estoque ?',
      'Qtd da embalagem alterada', MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) = mrYes
    then
    begin
      sqlText := 'UPDATE pro_estoque SET pro_saldo = pro_saldo * ' +
        DM.qrPro.FieldByName('qtd_emb').AsString + ' WHERE pro_id = ' +
        DM.qrPro.FieldByName('id').AsString;
      DM.DoDatabaseQuery(DM.FDQrySQL, sqlText, True);
    end;
  end;

end;

procedure TFPro.dsProEntradaStateChange(Sender: TObject);
begin
  if tsPrecificar.Showing then
  begin
    btnSalvar.Enabled := (DM.qrProEntrada.State in [dsInsert, dsEdit]) or
      (DM.qrPro.State in [dsInsert, dsEdit]);
    btntsCancel.Enabled := btnSalvar.Enabled;
  end;
end;

procedure TFPro.EditKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0', ','])
  then
    Key := #0;

end;

procedure TFPro.EditExit(Sender: TObject);
begin
  try
    if Self.Text <> '' then
      Self.Text := FormatFloat('#,##0.00', StrToFloat(Edit1.Text));
  except
    on E: EConvertError do
    begin
      ShowMessage('Valor inválido');
      Self.SetFocus;
    end;
  end;
end;

procedure TFPro.dsApresStateChange(Sender: TObject);
begin
  btnNew.Enabled := DM.dsApres.State in [dsBrowse];
  btnAlterar.Enabled := DM.dsApres.State in [dsBrowse];
  btnGuardar.Enabled := DM.dsApres.State in [dsEdit, dsInsert];
  btnCancelar.Enabled := DM.dsApres.State in [dsEdit, dsInsert];
end;

end.
