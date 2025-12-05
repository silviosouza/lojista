unit UListaProInv;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, RLReport;

type
  TFListaProInv = class(TForm)
    RLReport1: TRLReport;
    RLBand1: TRLBand;
    RLBand2: TRLBand;
    RLBand3: TRLBand;
    RLBand4: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    ComboBox1: TComboBox;
    RLDraw1: TRLDraw;
    RLBand5: TRLBand;
    RLSystemInfo1: TRLSystemInfo;
    RLSystemInfo2: TRLSystemInfo;
    RLLabel1: TRLLabel;
    RLLabel7: TRLLabel;
    RLBand6: TRLBand;
    RLSystemInfo3: TRLSystemInfo;
    RLLabel8: TRLLabel;
    RLSystemInfo4: TRLSystemInfo;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ComboBox1DrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure ComboBox1Select(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FListaProInv: TFListaProInv;

implementation

Uses UDM, UComum;

{$R *.dfm}

procedure TFListaProInv.ComboBox1Select(Sender: TObject);
var
  pos1, i : Integer; strVal, Item, qry : String;
begin
  Item   := ComboBox1.Items[ComboBox1.ItemIndex];
  pos1   := Pos(';', Item );
  strVal := Copy(Item, 1, pos1 - 1);
  if TryStrToInt(strVal, i) then
  begin
    qry := 'select p.*, f.*, pe.* from produtos p ' +
    'left join fabricantes f on f.id = p.fab_id ' +
    'inner join pro_estoque pe on pe.pro_id = p.id  ' +
    'WHERE 1=1 ' + Se(i <> 0, ' and p.fab_id = ' + strVal, '') +
    ' ORDER BY p.nome ';
    DM.DoDatabaseQuery(DM.qryPro, qry);
    DM.dsPro.DataSet := DM.qryPro;
    qry := 'select emp_nome from config ';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry);
    RLReport1.Title := DM.FDQrySQL.FieldByName('emp_nome').AsString;
    RLLabel1.Caption := DM.FDQrySQL.FieldByName('emp_nome').AsString;
    RLReport1.Preview;
  end;
end;

procedure TFListaProInv.FormCreate(Sender: TObject);
begin
  Combobox1.Style := csOwnerDrawFixed;
end;

procedure TFListaProInv.FormShow(Sender: TObject);
begin
  with DM.qrFab do
  begin
    Open;
    ComboBox1.Items.Add('0;TODOS OS PRODUTOS;');
    while not Eof do
    begin
      with ComboBox1.Items do
      begin
        Add(IntToStr(FieldValues['id'])+';'+FieldValues['nome']+';');
      end;
      Next;
    end;
  end;


end;

Procedure TFListaProInv.ComboBox1DrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  strVal, strAll: string;
  pos1, pos2: Integer;
  rc: TRect;
  arrWidth: array [0..3] of Integer;
begin
  Combobox1.Canvas.Brush.Style := bsSolid;
  Combobox1.Canvas.FillRect(Rect);
  // A coluna deve ser separada por ';'
  strAll := Combobox1.Items[Index];

  arrWidth[0] := 0;
  arrWidth[1] := 100;  // Largura da coluna 1
  arrWidth[2] := 200;  // Largura da coluna 2
  arrWidth[3] := 300;  // Largura da coluna 3

  // Desenhando a primeira coluna
  rc.Left   := Rect.Left + arrWidth[0] + 2;
  rc.Right  := Rect.Left + arrWidth[1] - 2;
  rc.Top    := Rect.Top;
  rc.Bottom := Rect.Bottom;

  // Obtendo texto da primeira coluna
  pos1   := Pos(';', strAll);
  strVal := Copy(strAll, 1, pos1 - 1);

  // Desenhando Texto
  Combobox1.Canvas.TextRect(rc, rc.Left, rc.Top, strVal);

  // Desenhando separador entre colunas
  Combobox1.Canvas.MoveTo(rc.Right, rc.Top);
  Combobox1.Canvas.LineTo(rc.Right, rc.Bottom);

  // Desenhando segunda coluna
  rc.Left  := Rect.Left + arrWidth[1] + 2;
  rc.Right := Rect.Left + arrWidth[2] - 2;

  // Obtendo texto da segunda coluna
  strAll := Copy(strAll, pos1 + 1, Length(strAll) - pos1);
  pos1   := Pos(';', strAll);
  strVal := Copy(strAll, 1, pos1 - 1);

  // Desenhando texto
  Combobox1.Canvas.TextRect(rc, rc.Left, rc.Top, strVal);


  // Desenhando separador de colunas
  Combobox1.Canvas.MoveTo(rc.Right, rc.Top);
  Combobox1.Canvas.LineTo(rc.Right, rc.Bottom);

  // Desenhando terceira coluna
  rc.Left  := Rect.Left + arrWidth[2] + 2;
  rc.Right := Rect.Left + arrWidth[3] - 2;

  // Obtendo texto da terceira coluna
  strAll := Copy(strAll, pos1 + 1, Length(strAll) - pos1);
  pos1   := Pos(';', strAll);
  strVal := Copy(strAll, 1, pos1 - 1);

  // Desenhando texto
  Combobox1.Canvas.TextRect(rc, rc.Left, rc.Top, strVal);

  // Desenhando separador entre colunas
  Combobox1.Canvas.MoveTo(rc.Right, rc.Top);
  Combobox1.Canvas.LineTo(rc.Right, rc.Bottom);

  strAll := Copy(strAll, pos1 + 1, Length(strAll) - pos1);
end;


end.
