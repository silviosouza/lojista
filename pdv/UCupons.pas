unit UCupons;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TFCupons = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Itens: TTabSheet;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    lePesq: TLabeledEdit;
    btnPesq: TButton;
    Panel2: TPanel;
    DBGrid2: TDBGrid;
    procedure btnPesqClick(Sender: TObject);
    procedure ItensShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCupons: TFCupons;

implementation

{$R *.dfm}

uses UDM;

procedure TFCupons.btnPesqClick(Sender: TObject);
var texto : TStringList;
begin
  texto := TStringList.Create;
  with DM, FDQryCupons, SQL do
  begin
    Close;
    Clear;
    texto.Add('SELECT * FROM carrinho WHERE 1=1 ');

    if lePesq.Text = '' then
      texto.Add(' ORDER BY createdAt DESC');

    if Length(lePesq.Text) > 0 then
    begin
      if CharInSet(lePesq.text[1], ['0'..'9']) then
        texto.Add(' AND id = ' + lePesq.Text);
//      if CharInSet(lePesq.text[1], ['a'..'z', 'A'..'Z']) then
//        Add(' AND  = ' + lePesq.Text);
    end;
    Text := texto.Text;
//    ShowMessage(texto.Text);
    Open;
    DBGrid1.SetFocus;
  end;
end;

procedure TFCupons.ItensShow(Sender: TObject);
begin
  with DM, FDQryCupomItens, SQl do
  begin
    Close;
    Clear;
    Add('SELECT * FROM carrinho_itens ci '
      + 'INNER JOIN produtos p ON p.id = ci.pro_id '
      + 'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id '
      + 'WHERE ci.cart_id = ' + IntToStr(DM.FDQryCupons.FieldValues['id'])
      + ' ORDER BY ci.item ');
    Open;
    DBGrid2.SetFocus;
  end;
end;

end.
