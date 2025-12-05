unit UQtd;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.DBCtrls;

type
  TFQtd = class(TForm)
    Label1: TLabel;
    EdQtd: TEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Button1: TButton;
    DBText1: TDBText;
    DBText2: TDBText;
    procedure Button1Click(Sender: TObject);
    procedure EdQtdKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EdQtdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure EdQtdEnter(Sender: TObject);
  private
    { Private declarations }
    function itemJaExiste(idCarrinho, idPro, idApre: Integer): Boolean;
  public
    { Public declarations }
    item: Integer;
  end;

var
  FQtd: TFQtd;
  numQtdTexto: String;

implementation

Uses UMain, UDM, UComum, UPrincipal;
{$R *.dfm}

procedure TFQtd.Button1Click(Sender: TObject);
var
  qry: String;
  qtd, qtdDif : Extended;
begin
  if EdQtd.Text = '' then
  begin
    Application.MessageBox('Digite a quantidade !', 'Quantidade não informada', MB_ICONWARNING);
    Abort;
  end;
  if (FMain.cart_id = 0) then
  begin
    with DM.FDQryCart, SQL do
    begin
      qry := 'INSERT INTO carrinho (pes_id, finalidade, user_id ) VALUES (1,4,'+
              FPrincipal.iOperador.ToString +')';
      DM.DoDatabaseQuery(DM.FDQryCart, qry, True);

      qry := 'SELECT LAST_INSERT_ID()';
      DM.DoDatabaseQuery(DM.FDQryCart, qry);
      FMain.cart_id := DM.FDQryCart.FieldByName('LAST_INSERT_ID()').Value;
      item := 0;

    end;
    FMain.SpeedButton1.Enabled := True;
  end;

  qry := 'SELECT c.id, c.nome_cliente, ' +
    '( SELECT SUM(qtd*preco) as total FROM carrinho_itens ci ' +
    ' WHERE ci.cart_id = c.id ) as VlrTotal, per_desco, vlr_desco FROM carrinho c ' +
    ' WHERE c.id = ' + FMain.cart_id.ToString ;

  DM.DoDatabaseQuery(DM.FDQryCart, qry);

  qtd := StrToFloat(EdQtd.Text);

  FormatSettings.DecimalSeparator := '.';

  with DM, FDQrySQL, SQL do
  begin
    Close; Clear;
    qry := 'SELECT pro_saldo, min FROM pro_estoque WHERE pro_id = '
            + FMain.pro_id.ToString;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);

    qtdDif := qtd - Se(FieldByName('pro_saldo').AsInteger < 0, 0,
      FieldByName('pro_saldo').AsInteger);

    if qtdDif > 0  then   // Estoque insuficiente
    begin
      Close; Clear;

      { registra faltas }
      qry := 'INSERT INTO pro_faltas (pro_id, pro_qtd, createdAt) VALUES ( '
        + FMain.pro_id.ToString + ', ' + FormatFloat('###,##0.000', qtdDif)
        + ', CURDATE())';

      DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);

      EdQtd.Text := FloatToStr(qtd - qtdDif);

      if Application.MessageBox(PChar('Saldo de estoque insuficiente !'
           + #13 + 'Continuar ?'), 'Saldo insuficiente',
          MB_ICONWARNING+MB_YESNO+MB_DEFBUTTON2) = mrNo then
      begin
        EdQtd.SetFocus;
        Exit;
      end;

    end;
  end;

//  qtd := EdQtd.Text;

  with DM.FDQryCartItens, SQL do
  begin
    Close;
    Clear;
    if itemJaExiste( FMain.cart_id, FMain.pro_id, FMain.apr_id )then
      // Adicionar quantidade
      qry := 'UPDATE carrinho_itens SET qtd = qtd + '
          + EdQtd.Text + ' WHERE cart_id = '
          + FMain.cart_id.ToString + ' AND pro_id = ' + FMain.pro_id.ToString
          + ' AND apr_id = ' + FMain.apr_id.ToString
    else begin
      Inc(item);
      qry := 'INSERT INTO carrinho_itens (cart_id, item, pro_id, apr_id, qtd, '
        + 'preco, prc_com_desco, per_desco, vlr_desco ) VALUES ('
        + FMain.cart_id.ToString + ', ' + item.ToString + ', ' +
        FMain.pro_id.ToString + ', ' + FMain.apr_id.ToString + ', ' + FormatFloat('###,##0.00', qtd) +
        ', ' + FormatFloat('###,##0.00', FMain.preco) +
        ', ' + IntToStr(FMain.ja_tem_desco) + ', 0, 0'
        + ')';
    end;

    DM.DoDatabaseQuery(DM.FDQryCartItens, qry, True);

    FQtd.Close;
  end;

  FormatSettings.DecimalSeparator := ',';
  EdQtd.Clear;

end;

procedure TFQtd.EdQtdEnter(Sender: TObject);
begin
  numQtdTexto := '0,00';
  EdQtd.Clear;
end;

procedure TFQtd.EdQtdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_DELETE, 8]) then
  begin
    numQtdTexto := '0,00';
    EdQtd.Clear;
  end;
//  EdQtd.Text := numQtdTexto;
end;

procedure TFQtd.EdQtdKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', ',', #9]) then
    Key := #0;

{
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_ESCAPE)]) then
    Abort;
  if CharInSet(Key, [#8]) then
  begin
    numQtdTexto := '0,000';
    EdQtd.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    numQtdTexto.Insert(numQtdTexto.Length + 1, Key);
  Key := #0;
  if Length(numQtdTexto) >= 2 then
  begin
    numQtdTexto := numQtdTexto.Remove(Pos(',', numQtdTexto) - 1, 1);
    numQtdTexto.Insert(numQtdTexto.Length - 3, ',');
  end;
  if numQtdTexto = '' then
  begin
    numQtdTexto := '0,000';
    EdQtd.Clear;
  end;
  EdQtd.Text := numQtdTexto;
}
end;

procedure TFQtd.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

procedure TFQtd.FormShow(Sender: TObject);
begin
  numQtdTexto := '';
end;

function TFQtd.itemJaExiste(idCarrinho, idPro, idApre: Integer) : Boolean;
var
  qry : String;
begin
    qry := 'SELECT * FROM carrinho_itens WHERE 1=1 AND cart_id = '
    + FMain.cart_id.ToString + ' AND pro_id = ' + FMain.pro_id.ToString
    + ' AND apr_id = ' + FMain.apr_id.ToString ;
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);
    result := not DM.FDQrySQL.Eof;
end;

end.
