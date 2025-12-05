unit UBuscaOrc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFBuscaOrc = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    EdPesq: TEdit;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBuscaOrc: TFBuscaOrc;

implementation

Uses UDM, UFinalizar;

{$R *.dfm}

procedure TFBuscaOrc.BitBtn1Click(Sender: TObject);
var
  qry: String;
begin
  qry := 'SELECT c.id, c.nome_cliente, ' +
    '( SELECT SUM(qtd*preco) as total FROM carrinho_itens ci ' +
    ' WHERE ci.cart_id = c.id ) as VlrTotal, per_desco, vlr_desco FROM carrinho c ';

  if not(EdPesq.Text = '') and (EdPesq.Text[1] in ['a' .. 'z', 'A' .. 'Z']) then
    qry := qry + ' WHERE c.nome_cliente = "' + EdPesq.Text + '"'
  else if not(EdPesq.Text = '') and (EdPesq.Text[1] in ['0' .. '9']) then
    qry := qry + ' WHERE c.id = ' + EdPesq.Text;

  qry := qry + ' ORDER BY id DESC';

  DM.DoDatabaseQuery(DM.FDQryCart, qry);

  EdPesq.Clear;
  if DM.FDQryCart.Eof then
  begin
    Application.MessageBox('Orçamento não encontrado !', 'Busca orçamento',
      MB_ICONWARNING);
    Abort;
  end;
  DataSource1.DataSet := DM.FDQryCart;
  DBGrid1.Columns.Items[0].Title.Caption := 'ID #';
  DBGrid1.Columns.Items[0].Title.Alignment := taRightJustify;
  DBGrid1.Columns.Items[1].Title.Caption := 'Nome do Cliente';
  DBGrid1.Columns.Items[2].Title.Caption := 'R$ Total';
  DBGrid1.Columns.Items[2].Title.Alignment := taRightJustify;
  DBGrid1.Columns.Items[0].Width := 60;
  DBGrid1.Columns.Items[1].Width := 180;
  DBGrid1.Columns.Items[2].Width := 150;
  EdPesq.Clear;
  DBGrid1.SetFocus;
end;

procedure TFBuscaOrc.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if FFinalizar = nil then
      Application.CreateForm(TFFinalizar, FFinalizar);
    FFinalizar.Show;
    FFinalizar.SetFocus;
  end;

end;

procedure TFBuscaOrc.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9'] then
  begin
    EdPesq.SetFocus;
    EdPesq.Text := Key;
    EdPesq.SelStart := Length(EdPesq.Text) + 1;
  end;

end;

procedure TFBuscaOrc.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    if EdPesq.Focused then
      BitBtn1.Click;
  if Key = VK_ESCAPE then
    Close;
end;

procedure TFBuscaOrc.FormKeyPress(Sender: TObject; var Key: Char);
begin
  // if DBGrid1.SelectedIndex > -1 then

end;

end.
