unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls,
  ACBrBase, ACBrEnterTab;

type
  TStatusProMov = (Vendido, Cancelado, Trocado, Devolvido);

  TFPrincipal = class(TForm)
    StatusBar1: TStatusBar;
    ToolBar1: TToolBar;
    Inicio: TToolButton;
    LancamCaixa: TToolButton;
    AbrirCaixa: TToolButton;
    FecharCaixa: TToolButton;
    TrocaDevolucao: TToolButton;
    BuscaCupomVenda: TToolButton;
    NovoConsumidor: TToolButton;
    Caixa: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    procedure InicioClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure AbrirCaixaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure LancamCaixaClick(Sender: TObject);
    procedure BuscaCupomVendaClick(Sender: TObject);
    procedure TrocaDevolucaoClick(Sender: TObject);
    procedure FecharCaixaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SairClick(Sender: TObject);
    procedure NovoConsumidorClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure MakeMenu;
    procedure CaixaClick(Sender: TObject);
  private
    procedure SpigConnectionAfterConnect(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
    iOperador: Integer;
  end;

var
  FPrincipal: TFPrincipal;

implementation

Uses UCart, UMain, UCaixa, PassWord, UManCaixa, UOrc, UDM, UTrocaDevolCupom,
  UFechaCxa, UNewCustomer, UFinalizar, UBuscaOrc;
{$R *.dfm}

procedure TFPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FCaixa) then
    FCaixa.FreeOnRelease;
  if Assigned(FMain) then
    FMain.FreeOnRelease;
end;

procedure TFPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := (Application.MessageBox('Fechar a aplicação ?',
    'Sair do aplicativo', MB_YESNO + MB_ICONQUESTION) = mrYes);
end;

procedure TFPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_ESCAPE = Key then
    Close;
  if (VK_F4 = Key) then
    if (ssAlt in Shift) then
      Close;
end;

procedure TFPrincipal.FormShow(Sender: TObject);
begin
  if PasswordDlg = nil then
    Application.CreateForm(TPasswordDlg, PasswordDlg);
  if PasswordDlg.ShowModal = 2 then
    Application.Terminate;
  MakeMenu;
end;

procedure TFPrincipal.MakeMenu;
var
  qry: String; Botao : TToolButton; I:INteger;
begin
  qry := 'select * from menu_items mi '
    + 'inner join profile_license pl on mi.id = pl.menu_item '
    + 'inner join user_profile up on up.id = pl.user_profile '
    + 'inner join users u on u.profile_id = up.id '
    + 'where  u.id = ' + iOperador.ToString;

  DM.DoDatabaseQuery(DM.FDQrySQL, qry);

  with ToolBar1 do
  begin

      DM.FDQrySQL.First;

      while not DM.FDQrySQL.Eof do
      begin

        for I := 0 to ToolBar1.ButtonCount - 2 do
        begin

          if not ToolBar1.Buttons[I].Visible then
          begin
            ToolBar1.Buttons[I].Visible := ((I + 1) = DM.FDQrySQL.FieldValues['id']);
            ToolBar1.Buttons[I].Width := 151;
          end;

        end;


       DM.FDQrySQL.Next;

      end;
  end;
end;

procedure TFPrincipal.InicioClick(Sender: TObject);
begin
  if FMain = nil then
    Application.CreateForm(TFMain, FMain);
  FMain.WindowState := wsMaximized;
  FMain.Show;
end;

procedure TFPrincipal.AbrirCaixaClick(Sender: TObject);
begin
  if FCaixa = nil then
    Application.CreateForm(TFCaixa, FCaixa);
  FCaixa.Show;
end;

procedure TFPrincipal.FecharCaixaClick(Sender: TObject);
begin
  if FFechaCxa = nil then
    Application.CreateForm(TFFechaCxa, FFechaCxa);
  FFechaCxa.Show;

end;

procedure TFPrincipal.TrocaDevolucaoClick(Sender: TObject);
var
  qry, sCupom: String;
begin
  sCupom := '';
  InputQuery('Buscar Cupom/NF', 'Digite o Nº do Cupom / Nota:', sCupom);
  if Length(sCupom) > 0 then
  begin
    qry := 'SELECT cm.id, cm.mov_at, nm.nome as nat_mov, u.username, ' +
        'p.nome as pessoa ' + 'FROM cab_mov cm ' +
        'INNER JOIN nat_mov nm ON nm.id = cm.nat_mov ' +
        'INNER JOIN users u ON u.id = cm.user_id ' +
        'INNER JOIN pessoas p ON p.id = cm.pes_id ' +
        'WHERE cm.id = '
        + sCupom;
    DM.DoDatabaseQuery(DM.FDQryCabMov,qry);
    qry := 'SELECT pm.id, pm.pro_id, p.ean, p.cprod, p.nome produto, ' +
        'f.nome marca, pm.pro_qtd , pm.pro_preco , pm.pro_vlr_desc , ' +
        'pm.pro_qtd * pm.pro_preco - pm.pro_vlr_desc as subtotal, p.un, ' +
        'pm.status, pm.item, pm.apr_id ' + 'FROM pro_mov pm ' +
        'INNER JOIN produtos p ON p.id = pm.pro_id ' +
        'INNER JOIN fabricantes f ON f.id = p.fab_id ' + 'WHERE pm.mov_id = '
        + sCupom + ' AND pm.status = 0';
    DM.DoDatabaseQuery(DM.FDQryProMov,qry);
  end;
  if FTrocaDevolCupom = nil then
    Application.CreateForm(TFTrocaDevolCupom, FTrocaDevolCupom);
  FTrocaDevolCupom.Show;
end;

procedure TFPrincipal.LancamCaixaClick(Sender: TObject);
begin
  if FManCaixa = nil then
    Application.CreateForm(TFManCaixa, FManCaixa);
  FManCaixa.Show;
end;


procedure TFPrincipal.BuscaCupomVendaClick(Sender: TObject);
var
  sCupom: String;
begin
  sCupom := '';
  InputQuery('Buscar Cupom/NF', 'Digite o Nº do Cupom / Nota:', sCupom);
  if FOrc = nil then
    Application.CreateForm(TFOrc, FOrc);
  with FOrc do
  begin
    Show;
    TabSheet1.Show;
    lePesq.Text := sCupom;
    btnPesq.Click;
  end;

end;

procedure TFPrincipal.CaixaClick(Sender: TObject);
begin
  if DM.FDQryCaixa.Eof then
  begin
    Application.MessageBox('Não há caixa aberto !', 'Nenhum caixa aberto', MB_ICONWARNING);
    Abort;
  end;
  if FBuscaOrc = nil then
    Application.CreateForm(TFBuscaOrc,FBuscaOrc);
  FBuscaOrc.ShowModal;
end;

procedure TFPrincipal.SairClick(Sender: TObject);
begin
  Close
end;

procedure TFPrincipal.NovoConsumidorClick(Sender: TObject);
begin
if FNewCustomer = nil then
  TFNewCustomer.Create(Application).Show;
end;

procedure TFPrincipal.SpigConnectionAfterConnect(Sender: TObject);
begin
end;

end.
