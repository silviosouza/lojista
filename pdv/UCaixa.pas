unit UCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Data.DB,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  Vcl.ComCtrls, System.StrUtils, ACBrBase, ACBrEnterTab;

type
  TFCaixa = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    Label3: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label4: TLabel;
    Edit1: TEdit;
    ACBrEnterTab1: TACBrEnterTab;
    Button1: TButton;
    DBEdit1: TDBEdit;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit1Enter(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure DBEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCaixa: TFCaixa;
  numTexto: String;

implementation

Uses UDM, PassWord, UPrincipal, UMain;
{$R *.dfm}

procedure TFCaixa.Button1Click(Sender: TObject);
var
  qry:String;
begin
  if DBLookupComboBox1.Text = '' then
  begin
    Application.MessageBox('Selecione o operador !', 'Abrir caixa',
      MB_ICONWARNING);
    DBLookupComboBox1.SetFocus;
    Abort;
  end;

  if PasswordDlg = nil then
    Application.CreateForm(TPasswordDlg, PasswordDlg);

  if PasswordDlg.ShowModal = mrOk then
  begin
    // ShowMessage(IntToStr(PasswordDlg.ModalResult));

    qry:= 'INSERT INTO caixa (ope_id, createdAt, vlr_fundo, createdHr) ';
    qry := qry + 'VALUES ('
      + IntToStr(DM.FDQryOpe.FieldValues['id'])
      + ', ' + QuotedStr(FormatDateTime('yyyy-mm-dd',DateTimePicker1.Date))
      + ', ' + QuotedStr(StringReplace(Edit1.Text,',','.',[]))
      + ', ' + QuotedStr(TimeToStr(DateTimePicker1.Time))
      +')';
    DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
    Close;
  end;
  FMain.Enabled := True;
  FMain.StatusBar1.Panels[1].Text := 'CAIXA ABERTO';
  FMain.StatusBar1.Panels[2].Text := 'OPERADOR: ' + DM.FDQryOpe.FieldValues['username'];
end;

procedure TFCaixa.DBEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, [',','.']) then
    Abort;
  if (Length(DBEdit1.Text) = 0) or (Key = #8) then
    numTexto := '';
  numTexto.Insert(numTexto.Length + 1, Key);
  Key := #0;
  if Length(numTexto) >= 2 then
  begin
    numTexto := numTexto.Remove(Pos(',', numTexto) - 1, 1);
    numTexto.Insert(numTexto.Length - 2, ',');
  end;
  DBEdit1.Clear;
  DBEdit1.Text := numTexto;
end;

procedure TFCaixa.Edit1Enter(Sender: TObject);
begin
  numTexto := '';
end;

procedure TFCaixa.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if CharInSet(Key, [',','.']) then
    Abort;
  if (Key = #8) then
    Key := #0;
  if (Length(Edit1.Text) = 0) then
    numTexto := '';
  numTexto.Insert(numTexto.Length + 1, Key);
  Key := #0;
  if Length(numTexto) >= 2 then
  begin
    numTexto := numTexto.Remove(Pos(',', numTexto) - 1, 1);
    numTexto.Insert(numTexto.Length - 2, ',');
  end;
  Edit1.Clear;
  Edit1.Text := numTexto;
end;

procedure TFCaixa.FormActivate(Sender: TObject);
begin
  with DM, FDQryOpe do
  begin
    Close;
    ParamByName('id').AsInteger := FPrincipal.iOperador;
    Open();
  end;

  if DM.FDQryCaixa.RecordCount > 0 then
  begin
    Edit1.Text := FormatFloat('#,##0.00',
      DM.FDQryCaixa.FieldValues['vlr_fundo']);
    Label1.Caption := 'Caixa aberto';
    Label1.Font.Color := clGreen;
    DBLookupComboBox1.Enabled := False;
    Edit1.Enabled := False;
    DateTimePicker1.DateTime := DM.FDQryCaixa.FieldValues['createdAt'];
  end
  else
  begin
    DBLookupComboBox1.Enabled := True;
    Edit1.Enabled := True;
    Edit1.Text := '0,00';
    Label1.Caption := 'Abrir Caixa';
    Label1.Font.Color := clWindowText;
    DateTimePicker1.DateTime := Now;
  end;

end;

procedure TFCaixa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

procedure TFCaixa.FormShow(Sender: TObject);
var qry:String;
begin
  qry := 'SELECT cxa.id, cxa.createdAt, cxa.createdHr, cxa.vlr_fundo, '
    + ' cxa.ope_id, usr.username '
    + ' WHERE closedAt is null AND cxa.ope_id = ' + FPrincipal.iOperador.ToString
    + ' ORDER BY createdAt DESC ';

  if not DM.FDQryCaixa.Active then
    DM.DoDatabaseQuery(DM.FDQryCaixa, qry);

  Button1.Enabled := (DM.FDQryCaixa.RecordCount = 0);
end;

end.
