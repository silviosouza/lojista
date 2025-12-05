unit UBackup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Def, FireDAC.VCLUI.Wait,
  FireDAC.Phys.IBWrapper, FireDAC.Stan.Intf, FireDAC.Phys, FireDAC.Phys.IBBase,
  Vcl.Buttons, Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Phys.MySQLDef,
  FireDAC.Phys.MySQL, ShellApi;

type
  TFBackup = class(TForm)
    LabeledEdit1: TLabeledEdit;
    SpeedButton1: TSpeedButton;
    SaveDialog1: TSaveDialog;
    FDIBBackup1: TFDIBBackup;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBackup: TFBackup;

implementation

Uses UDm;

{$R *.dfm}

procedure TFBackup.SpeedButton1Click(Sender: TObject);
var
  strParametros, strComando: String; cRet: Cardinal;
begin
  strComando := 'mysqldump.exe';
  strParametros := ' --compress -u lojista -h lojista.mysql.uhserver.com --password=fxuchu3p. --databases lojista > "lojista_'+FormatDateTime('yyyy-mm-dd_hh-nn-ss',Now)+'.sql"';
  cRet := ShellExecute(handle,'open',PChar(strComando), PChar(strParametros),'',SW_SHOWNORMAL);
  if cRet <= 32 then
    ShowMessage(IntToStr(cRet));
end;

end.
