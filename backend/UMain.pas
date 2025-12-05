unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus,
  UFab, UCat, UPro, UPes, UFPagto, Vcl.ComCtrls, ShellApi;

type
  TFMain = class(TForm)
    MainMenu1: TMainMenu;
    abelas1: TMenuItem;
    Categorias1: TMenuItem;
    Categorias2: TMenuItem;
    Fabricantes1: TMenuItem;
    Produtos1: TMenuItem;
    Produtos2: TMenuItem;
    Configuraes1: TMenuItem;
    Sobre1: TMenuItem;
    Pessoas1: TMenuItem;
    FormasdePagamento1: TMenuItem;
    NaturezadaOperao1: TMenuItem;
    Usurios1: TMenuItem;
    Inventrio1: TMenuItem;
    StatusBar1: TStatusBar;
    N1: TMenuItem;
    Sair1: TMenuItem;
    Filiais1: TMenuItem;
    Faltasdeprodutos1: TMenuItem;
    Empresas1: TMenuItem;
    Financeiro1: TMenuItem;
    AReceber1: TMenuItem;
    APagar1: TMenuItem;
    Manuteno1: TMenuItem;
    Backup1: TMenuItem;
    Inventariar1: TMenuItem;
    Listarprodutos1: TMenuItem;
    ImpressoraPDV1: TMenuItem;
    procedure Fabricantes1Click(Sender: TObject);
    procedure Categorias2Click(Sender: TObject);
    procedure Produtos1Click(Sender: TObject);
    procedure Pessoas1Click(Sender: TObject);
    procedure FormasdePagamento1Click(Sender: TObject);
    procedure NaturezadaOperao1Click(Sender: TObject);
    procedure Usurios1Click(Sender: TObject);
    procedure Produtos2Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure Filiais1Click(Sender: TObject);
    procedure Faltasdeprodutos1Click(Sender: TObject);
    procedure Empresas1Click(Sender: TObject);
    procedure Backup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Inventariar1Click(Sender: TObject);
    procedure Listarprodutos1Click(Sender: TObject);
    procedure ImpressoraPDV1Click(Sender: TObject);
  private
    procedure DeleteFiles(NomePasta: String);
    { Private declarations }
  public
    function OpenExecAndWait(FileName, Params: String; Visibility: Integer; WorkDir: PChar = nil; Block: Boolean = False): Integer;
    { Public declarations }
  end;

var
  FMain: TFMain;

implementation

{$R *.dfm}

uses UNat, UUsers, UEnt, UDlgDigitaInventario, UFil, UFaltas, PassWord,
  UEmp, UBackup, UWait, UListaProInv, UPDVPrinter;

function TFMain.OpenExecAndWait(FileName, Params: String; Visibility: Integer; WorkDir: PChar; Block: Boolean): Integer;
var
  zAppName: array [0 .. 512] of Char;
  zCurDir: array [0 .. 255] of Char;
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
  C: Cardinal;
  S: String;
begin
  S := FileName + ' ' + Params;
  StrPCopy(zAppName, S);
  StrPCopy(zCurDir, WorkDir);
  FillChar(StartupInfo, SizeOf(StartupInfo), #0);
  StartupInfo.cb := SizeOf(StartupInfo);
  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartupInfo.wShowWindow := Visibility;
  Result := 0;
  if not CreateProcess(nil, zAppName, nil, nil, False, CREATE_NEW_CONSOLE or NORMAL_PRIORITY_CLASS, nil, WorkDir, StartupInfo, ProcessInfo) then
    Result := -1
  else
  begin
    while WaitforSingleObject(ProcessInfo.hProcess, 10) = WAIT_TIMEOUT do
      if Block then
        Sleep(100)
      else
        Application.ProcessMessages;
    GetExitCodeProcess(ProcessInfo.hProcess, C);
  end;
end;

procedure TFMain.Backup1Click(Sender: TObject);
var
  nomeArquivo, strComando, strDestino: String;
  xArquivoBat: TStringList;
begin
  xArquivoBat := TStringList.Create;
  strDestino := ExtractFilePath(Application.ExeName);
  strComando := 'mysqldump.exe --compress -u lojista -h lojista.mysql.uhserver.com --password=fxuchu3p. --databases lojista > "'+
    PChar(strDestino)+'lojista_'+FormatDateTime('yyyy-mm-dd_hh-nn-ss',Now)+'.sql"';
  nomeArquivo := strDestino+'lojista_' + FormatDateTime('YYYY-MM-DD_HH-NN', Now);
  xArquivoBat.Add(strComando);
  xArquivoBat.SaveToFile(nomeArquivo + '.bat');
//  OpenExecAndWait(nomeArquivo + '.bat', '', SW_NORMAL);
  Application.CreateForm(TFWait, FWait);
  FWait.Show;
  if OpenExecAndWait(nomeArquivo + '.bat', '', SW_HIDE) < 0 then
    Application.MessageBox('Erro ao processar backup !','Backup', MB_ICONERROR)
  else
  begin
    Application.MessageBox('Backup processado !','Backup', MB_ICONINFORMATION);
    DeleteFiles(strDestino);
  end;
  FreeAndNil(xArquivoBat);
  FWait.Destroy;
end;

procedure TFMain.DeleteFiles(NomePasta: String);
var
  SR: TSearchRec;
  J: Integer;
begin
  try
    J := FindFirst(NomePasta + '*.bat', faAnyFile, SR);
    while J = 0 do
    begin
      if (SR.Attr and faDirectory) <> faDirectory then
      begin
        DeleteFile(NomePasta + SR.Name);
      end;
      J := FindNext(SR);
    end;
  except
    on E: Exception do
    begin
    end;
  end;
end;

procedure TFMain.Categorias2Click(Sender: TObject);
begin
  if FCat = nil then
    Application.CreateForm(TFCat, FCat);
  FCat.Show;
end;

procedure TFMain.Empresas1Click(Sender: TObject);
begin
  if FEmp = nil then
    TFEmp.Create(Application).Show;
end;

procedure TFMain.Fabricantes1Click(Sender: TObject);
begin
  if FFab = nil then
    Application.CreateForm(TFFab, FFab);
  FFab.Show;
end;

procedure TFMain.Faltasdeprodutos1Click(Sender: TObject);
begin
  TFFaltas.Create(Application).Show;
end;

procedure TFMain.Filiais1Click(Sender: TObject);
begin
  if FFil = nil then
    Application.CreateForm(TFFil, FFil);
  FFil.Show;

end;

procedure TFMain.FormasdePagamento1Click(Sender: TObject);
begin
  if FFPgt = nil then
    Application.CreateForm(TFFPgt, FFPgt);
  FFPgt.Show;
end;

procedure TFMain.FormShow(Sender: TObject);
begin
  if PasswordDlg = nil then
    Application.CreateForm(TPasswordDlg, PasswordDlg);
  if PasswordDlg.ShowModal = 2 then
    Application.Terminate;
end;

procedure TFMain.ImpressoraPDV1Click(Sender: TObject);
begin
  if not Assigned(FPDVPrinter) then
    Application.CreateForm(TFPDVPrinter, FPDVPrinter);
  FPDVPrinter.Show;
end;

procedure TFMain.Inventariar1Click(Sender: TObject);
begin
  if FDlgDigitaInventario = nil then
    Application.CreateForm(TFDlgDigitaInventario, FDlgDigitaInventario);
  FDlgDigitaInventario.Show;

end;

procedure TFMain.Listarprodutos1Click(Sender: TObject);
begin
  if FListaProInv = nil then
    Application.CreateForm(TFListaProInv, FListaProInv);
  FListaProInv.Show;
end;

procedure TFMain.NaturezadaOperao1Click(Sender: TObject);
begin
  if FNat = nil then
    Application.CreateForm(TFNat, FNat);
  FNat.Show;
end;

procedure TFMain.Pessoas1Click(Sender: TObject);
begin
  if FPes = nil then
    Application.CreateForm(TFPes, FPes);
  FPes.Show;
end;

procedure TFMain.Produtos1Click(Sender: TObject);
begin
  if FPro = nil then
    Application.CreateForm(TFPro, FPro);
  FPro.Show;
end;

procedure TFMain.Produtos2Click(Sender: TObject);
begin
  if FEnt = nil then
    Application.CreateForm(TFEnt, FEnt);
  FEnt.Show;
end;

procedure TFMain.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFMain.Usurios1Click(Sender: TObject);
begin
  if FUsers = nil then
    Application.CreateForm(TFUsers, FUsers);
  FUsers.Show;
end;

end.
