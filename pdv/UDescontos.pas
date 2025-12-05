unit UDescontos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, ACBrBase, ACBrEnterTab;

type
  TFDescontos = class(TForm)
    Label2: TLabel;
    EdPerDesco: TEdit;
    EdVlrDesco: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Button1: TButton;
    lblTitulo: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    procedure FormActivate(Sender: TObject);
    procedure EdPerDescoKeyPress(Sender: TObject; var Key: Char);
    procedure EdVlrDescoKeyPress(Sender: TObject; var Key: Char);
    procedure EdPerDescoExit(Sender: TObject);
    procedure EdVlrDescoExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    txtPerDesco, txtVlrDesco : String;
  public
    { Public declarations }
  end;

var
  FDescontos: TFDescontos;

implementation

{$R *.dfm}

Uses UCart, UDM;

procedure TFDescontos.Button1Click(Sender: TObject);
var strPerDesco, strValDesco, qry, strId : String;
begin
  if (StrToFloat(EdPerDesco.Text) <= 0) or (StrToFloat(EdVlrDesco.Text) <= 0) then
    Abort;
  strPerDesco := EdPerDesco.Text;
  strValDesco := EdVlrDesco.Text;
  strId := IntToStr(FCart.DBGrid1.DataSource.DataSet.FieldValues['id']);
  qry := 'UPDATE carrinho_itens SET per_desco = "'
    + StringReplace(strPerDesco, ',', '.', [])
    + '", vlr_desco = "' + StringReplace(strValDesco, ',', '.', [])
    + '" WHERE id = ' + strId;
  DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
  Close;
end;

procedure TFDescontos.EdPerDescoExit(Sender: TObject);
begin
  EdVlrDesco.Text := FormatFloat('##0.00',
    DM.FDQryCartItens.FieldValues['subTotal']*StrToFloat(EdPerDesco.Text)/100);
end;

procedure TFDescontos.EdPerDescoKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdPerDesco.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8]) then
  begin
    txtPerDesco := '';
    EdPerDesco.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    txtPerDesco.Insert(txtPerDesco.Length + 1, Key);
  Key := #0;
  if Length(txtPerDesco) >= 2 then
  begin
    txtPerDesco := txtPerDesco.Remove(Pos(',', txtPerDesco) - 1, 1);
    txtPerDesco.Insert(txtPerDesco.Length - 2, ',');
  end;
  EdPerDesco.Text := txtPerDesco;

end;

procedure TFDescontos.EdVlrDescoExit(Sender: TObject);
begin
  EdPerDesco.Text := FormatFloat('##0.00',
    StrToFloat(EdVlrDesco.Text)/DM.FDQryCartItens.FieldValues['subTotal']*100);
end;

procedure TFDescontos.EdVlrDescoKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdVlrDesco.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8]) then
  begin
    txtVlrDesco := '';
    EdVlrDesco.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    txtVlrDesco.Insert(txtVlrDesco.Length + 1, Key);
  Key := #0;
  if Length(txtVlrDesco) >= 2 then
  begin
    txtVlrDesco := txtVLrDesco.Remove(Pos(',', txtVlrDesco) - 1, 1);
    txtVlrDesco.Insert(txtVlrDesco.Length - 2, ',');
  end;
  EdVlrDesco.Text := txtVlrDesco;

end;

procedure TFDescontos.FormActivate(Sender: TObject);
begin
  txtVlrDesco := '';
  txtPerDesco := '';
  EdPerDesco.Text := '0,00';
  EdVlrDesco.Text := '0,00';
//  if FCart.intTipoDesconto = 0 then
//  begin   // Por item
//    lblTitulo.Caption := 'Desconto no item';
//    FCart.bolTemDescItem := (FCart.intTipoDesconto = 0);
//  end
//  else
//    lblTitulo.Caption := 'Desconto no cupom';
  EdPerDesco.SetFocus;
end;

end.
