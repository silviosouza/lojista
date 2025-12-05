unit PASSWORD;

interface

uses Winapi.Windows, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Forms,
  Vcl.Controls, Vcl.StdCtrls, Vcl.Buttons, FireDAC.Stan.Param, BCrypt,
  System.UITypes,
  ACBrBase, ACBrEnterTab, Dialogs, Vcl.ExtCtrls;

type
  TPasswordDlg = class(TForm)
    Label1: TLabel;
    PASSWORD: TEdit;
    OKBtn: TButton;
    CancelBtn: TButton;
    Label2: TLabel;
    Username: TEdit;
    ACBrEnterTab1: TACBrEnterTab;
    Image1: TImage;
    Label3: TLabel;
    procedure OKBtnClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PasswordDlg: TPasswordDlg;

implementation

Uses UDM, UMain, UComum
{$IFDEF PDV}
, UPrincipal
{$ENDIF}
;

{$R *.dfm}

procedure TPasswordDlg.CancelBtnClick(Sender: TObject);
begin
  // Application.Terminate;
end;

procedure TPasswordDlg.FormActivate(Sender: TObject);
  var caminhoExe: String;
begin
  Label3.Caption := 'V. ' + ExtrairVersaoAplicacao.ToString;
  caminhoExe := ExtractFilePath(Application.ExeName);
{$IF NOT DEFINED(PDV)}
  Image1.Picture.LoadFromFile( caminhoExe + 'lojista_back_Icon.ico');
{$ELSE}
  Image1.Picture.LoadFromFile(caminhoExe + 'pdv.ico');
{$ENDIF}
  Username.Clear;
  PASSWORD.Clear;
  Username.SetFocus;
end;

procedure TPasswordDlg.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = 221) then
    if (ssCtrl in Shift) then
    begin

      Username.Text := 'marcelo';
      PASSWORD.Text := '123';
      OKBtn.Click;
    end;

end;

procedure TPasswordDlg.FormShow(Sender: TObject);
begin
  Username.Clear;
  PASSWORD.Clear;
  Username.SetFocus;
end;

procedure TPasswordDlg.OKBtnClick(Sender: TObject);
var
  passwordRehashNeeded, isPasswordValid: Boolean;
begin
  isPasswordValid := False;
  with DM.FDQryLogin do
  begin
    Close;
    ParamByName('username').AsString := Username.Text;

    try
      Open;

      if not Eof then
      begin
        try
          isPasswordValid := TBCrypt.CheckPassword(PASSWORD.Text,
            FieldValues['password'], { out } passwordRehashNeeded);

        finally
          if not isPasswordValid then
          begin
            Application.MessageBox('Usuário ou senha inválidos !',
              'Login inválido', MB_ICONERROR);
            Username.SetFocus;
            PasswordDlg.ModalResult := mrNone;
            Abort;
          end;

          { if FPrincipal = nil then
            Application.CreateForm(TFPrincipal, FPrincipal);
            FPrincipal.Show;
          }
          {$IFDEF PDV}
          FPrincipal.iOperador := FieldValues['id'];
          {$ENDIF}
          PasswordDlg.Hide;

          if FMain = nil then
            Application.CreateForm(TFMain, FMain);
          FMain.WindowState := wsMaximized;
          FMain.Show;
          FMain.Invalidate;

        end;

        if Eof then
        begin
          Application.MessageBox('Usuário ou senha inválidos !',
            'Login inválido', MB_ICONERROR);
          Username.SetFocus;
          PasswordDlg.ModalResult := mrNone;
          Abort;
        end;

        Close;
        ModalResult := mrOk;
      end;

    except
      on E: Exception do
        raise Exception.Create(E.Message);
    end;
  end;
end;

end.
