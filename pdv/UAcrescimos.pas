unit UAcrescimos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, ACBrBase, ACBrEnterTab;

type
  TFAcrescimos = class(TForm)
    Label2: TLabel;
    EdPerAcres: TEdit;
    EdVlrAcres: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Button1: TButton;
    lblTitulo: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    procedure FormActivate(Sender: TObject);
    procedure EdPerAcresKeyPress(Sender: TObject; var Key: Char);
    procedure EdVlrAcresKeyPress(Sender: TObject; var Key: Char);
    procedure EdPerAcresExit(Sender: TObject);
    procedure EdVlrAcresExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    txtPerAcres, txtVlrAcres : String;
  public
    { Public declarations }
  end;

var
  FAcrescimos: TFAcrescimos;

implementation

{$R *.dfm}

Uses UCart, UDM;

procedure TFAcrescimos.Button1Click(Sender: TObject);
var strPerAcres, strValAcres, qry, strId : String;
begin
  if (StrToFloat(EdPerAcres.Text) <= 0) or (StrToFloat(EdVlrAcres.Text) <= 0) then
    Abort;
  strPerAcres := EdPerAcres.Text;
  strValAcres := EdVlrAcres.Text;
  strId := IntToStr(FCart.DBGrid1.DataSource.DataSet.FieldValues['id']);
  qry := 'UPDATE carrinho_itens SET acrescimo = "'
      + StringReplace(strValAcres, ',', '.', []) + '" WHERE id = ' + strId;
  DM.DoDatabaseQuery(DM.FDQrySQL,qry,True);
//  DM.FDQryCartItens.RefreshRecord();
  Close;
end;

procedure TFAcrescimos.EdPerAcresExit(Sender: TObject);
begin
  EdVlrAcres.Text := FormatFloat('##0.00',
    DM.FDQryCartItens.FieldValues['subTotal']*StrToFloat(EdPerAcres.Text)/100);
end;

procedure TFAcrescimos.EdPerAcresKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdPerAcres.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8]) then
  begin
    txtPerAcres := '';
    EdPerAcres.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    txtPerAcres.Insert(txtPerAcres.Length + 1, Key);
  Key := #0;
  if Length(txtPerAcres) >= 2 then
  begin
    txtPerAcres := txtPerAcres.Remove(Pos(',', txtPerAcres) - 1, 1);
    txtPerAcres.Insert(txtPerAcres.Length - 2, ',');
  end;
  EdPerAcres.Text := txtPerAcres;

end;

procedure TFAcrescimos.EdVlrAcresExit(Sender: TObject);
begin
  EdPerAcres.Text := FormatFloat('##0.00',
    StrToFloat(EdVlrAcres.Text)/DM.FDQryCartItens.FieldValues['subTotal']*100);
end;

procedure TFAcrescimos.EdVlrAcresKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', #8, Char(VK_DELETE), Char(VK_ESCAPE)]) then
    Abort;
  if (Length(EdVlrAcres.Text) = 0) or CharInSet(Key, [Char(VK_DELETE), #8]) then
  begin
    txtVlrAcres := '';
    EdVlrAcres.Clear;
  end;
  if CharInSet(Key, ['0' .. '9']) then
    txtVlrAcres.Insert(txtVlrAcres.Length + 1, Key);
  Key := #0;
  if Length(txtVlrAcres) >= 2 then
  begin
    txtVlrAcres := txtVLrAcres.Remove(Pos(',', txtVlrAcres) - 1, 1);
    txtVlrAcres.Insert(txtVlrAcres.Length - 2, ',');
  end;
  EdVlrAcres.Text := txtVlrAcres;

end;

procedure TFAcrescimos.FormActivate(Sender: TObject);
begin
  txtVlrAcres := '';
  txtPerAcres := '';
  EdPerAcres.Text := '0,00';
  EdVlrAcres.Text := '0,00';
  EdPerAcres.SetFocus;
end;

end.
