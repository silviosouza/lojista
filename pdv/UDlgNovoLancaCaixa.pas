unit UDlgNovoLancaCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  TFDlgNovoLancaCaixa = class(TForm)
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    rgTipoLanc: TRadioGroup;
    BitBtn2: TBitBtn;
    EdHist: TEdit;
    EdVal: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure Limpa;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FDlgNovoLancaCaixa: TFDlgNovoLancaCaixa;

implementation

Uses UDm, UComum;

{$R *.dfm}

procedure TFDlgNovoLancaCaixa.BitBtn1Click(Sender: TObject);
var msg:String; btnMsg: Integer;
begin
  msg := 'Lançamento adicionado com sucesso !';
  btnMsg := MB_ICONINFORMATION;
  if (rgTipoLanc.ItemIndex = -1) then
  begin
    Application.MessageBox('Selecione o tipo de lançamento.', PChar(FDlgNovoLancaCaixa.Caption), MB_OK);
    rgTipoLanc.SetFocus;
    Exit;
  end;
  if (EdHist.Text = '') then
  begin
    Application.MessageBox('Histórico não pode ficar em branco.', PChar(FDlgNovoLancaCaixa.Caption), MB_OK);
    EdHist.SetFocus;
    Exit;
  end;
  if (EdVal.Text = '') then
  begin
    Application.MessageBox('Valor não pode ficar em branco', PChar(FDlgNovoLancaCaixa.Caption), MB_OK);
    EdVal.SetFocus;
    Exit;
  end;
  with DM, FDQryLancaCaixa do
  begin
    try
      Insert;
      FieldByName('mcx_historico').AsString := EdHist.Text;
      FieldByName('cxa_id').AsInteger := FDQryCaixaMain.FieldByName('id').AsInteger;
      FieldByName('mcx_valor').AsFloat := (StrToFloat(EdVal.Text) * Se(rgTipoLanc.ItemIndex = 1, -1, 1));
      FieldByName('mcx_pago').AsInteger := FieldByName('mcx_valor').AsInteger;
      FieldByName('lct_tipo').AsString := rgTipoLanc.Items[rgTipoLanc.ItemIndex][1];
      Post;
      ApplyUpdates;
    Except
      On E:Exception do
      begin
        CancelUpdates;
        msg := 'Ocorreu um problema ao adicionar o lançamento !';
        btnMsg := MB_ICONERROR;
      end;
    end;
  end;
  Application.MessageBox(PChar(msg), PChar(Caption), btnMsg);
  Close;
end;

procedure TFDlgNovoLancaCaixa.BitBtn2Click(Sender: TObject);
begin
  Limpa;
end;

procedure TFDlgNovoLancaCaixa.FormShow(Sender: TObject);
begin
  Limpa;
end;

procedure TFDlgNovoLancaCaixa.Limpa;
begin
  EdHist.Clear;
  EdVal.Clear;
  rgTipoLanc.SetFocus;
end;

end.
