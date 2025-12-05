unit UDigValorPag;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, ACBrBase,
  ACBrEnterTab, Vcl.ExtCtrls;

type
  TFDigValorPag = class(TForm)
    Label1: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    ListBox1: TListBox;
    Panel1: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Label5: TLabel;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit1Exit(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure AtivaDesativa(Action: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    idxPag: Integer;
    vlrMax: Real;
  end;

var
  FDigValorPag: TFDigValorPag;

implementation

Uses UFinalizar, UComum;

{$R *.dfm}

procedure TFDigValorPag.AtivaDesativa(Action: Integer);
begin
//  Panel1.Visible := Se(Action = 0, True, False);
  Label2.Enabled := Se(Action = 0, True, False);
  Label4.Visible := Se(Action = 0, True, False);
  Label5.Visible := Se(Action = 0, True, False);
  Edit1.Enabled := Se(Action = 0, True, False);
//  Edit3.Enabled := Se(Action = 0, True, False);
end;

procedure TFDigValorPag.BitBtn1Click(Sender: TObject);
begin
  ModalResult := mrClose;
end;

procedure TFDigValorPag.Edit1Exit(Sender: TObject);
begin
  if vlrMax < StrToFloat(Edit1.Text) then
    Abort;
end;

procedure TFDigValorPag.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', ',', Chr(VK_DELETE), #8]) then
    Abort;
end;

procedure TFDigValorPag.Edit2Exit(Sender: TObject);
var varSaldoPagar, varValorPago, varTroco:Real;
begin
  if ListBox1.ItemIndex+1 <> 1 then // Não é dinheiro
  begin
    if StrToFloat(Edit1.Text) < StrToFloat(Edit2.Text) then
      Abort;
  end
  else if ListBox1.ItemIndex+1 = 1 then
  begin
    { É dinheiro }
    if StrToFloat(Edit1.Text) > StrToFloat(Edit2.Text) then
      Abort;
    if StrToFloat(Edit1.Text) < StrToFloat(Edit2.Text) then
    begin
      { Troco }
      Edit3.Text := FloatToStr(StrToFloat(Edit2.Text) - StrToFloat(Edit1.Text));
    end;
  end;

  Edit1.Text := Se(Edit1.Text = '', '0,00', Edit1.Text);
  Edit2.Text := Se(Edit2.Text = '', '0,00', Edit2.Text);
  Edit3.Text := Se(Edit3.Text = '', '0,00', Edit3.Text);

  if (Edit2.Text <> '0,00') then
  begin
    with FFinalizar do
    begin
      varSaldoPagar := StrToFloat(Edit2.Text);
      varTroco := StrToFloat(Edit3.Text);
      vlrSaldoPagar := vlrSaldoPagar - (varSaldoPagar - varTroco);
      FFinalizar.EdSaldoPagar.Text := FloatToStr(vlrSaldoPagar);
      FFinalizar.vlrPago := vlrPago + StrToFloat(Edit2.Text) - StrToFloat(Edit3.Text);
      EdValPago.Text := FloatToStr(vlrPago);
      EdValTroco.Text := Edit3.Text;
      Edit1.Text := FloatToStr(vlrSaldoPagar);
      Edit2.Text := '0,00';
      Edit3.Text := '0,00';
    end;
  end;

  AtivaDesativa(1);
end;

procedure TFDigValorPag.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0' .. '9', ',', Chr(VK_DELETE), #8]) then
    Abort;
end;

procedure TFDigValorPag.FormActivate(Sender: TObject);
var
  I: Integer;
begin
//    for I := 0 to FFinalizar.PagtoList.Count - 1 do
//    begin
//      ListBox1.Items.AddPair(FFinalizar.PagtoList[I].ID.ToString, FFinalizar.PagtoList[I].Nome);
//  end;
  if idxPag = 1 then
  begin
    Label2.Enabled := (idxPag = 1);
    Edit1.Enabled := (idxPag = 1);
    Edit1.SetFocus;
  end;

end;

procedure TFDigValorPag.FormKeyPress(Sender: TObject; var Key: Char);
var
  keyStr:String;
  keyInt:Integer;
begin

  if not Edit1.Focused and not Edit2.Focused then

    if Key in ['1'..'6', #13, #9] then
//    if CharInSet(Key, ['1'..'6', #13, #9]) then
    begin
      keyStr := Key;
      if not TryStrToInt(keyStr, keyInt) then
      begin
        Key := #0;
        Abort;
      end;
      keyInt := keyStr.ToInteger;
      Listbox1.ItemIndex := keyInt-1;

      case keyInt of
        1: begin
          { Dinheiro }
              AtivaDesativa(0);
              Edit1.SetFocus;
              Label5.Caption := ListBox1.Items[keyInt-1];
             end;
        2: begin
          { CC }
              AtivaDesativa(0);
              Edit1.SetFocus;
              Label5.Caption := ListBox1.Items[keyInt-1];
             end;
      end;
    end;

end;

end.
