unit UComum;

interface

Uses Windows, System.Math, System.SysUtils, System.StrUtils, System.Character,
  Vcl.StdCtrls, WinInet, UrlMon, Forms, Classes, Printers, Vcl.Dialogs,
  UPDVPrinter, Registry, Vcl.DBGrids, Data.DB;

function PadL(const AStr: string; ALength: integer;
  AFillChar: char = ' '): string;
function PadR(const AStr: string; ALength: integer;
  AFillChar: char = ' '): string;
function CenterText(const Text: string; const TotalWidth: integer;
  const FillChar: char): string;
function Se(exp, expTrue, expFalse: Variant): Variant;
function textAlign(Text: String; alin, carac: AnsiChar; tam: integer): String;
function safeFloat(sStringFloat: AnsiString): double;
function ConvertToFloat(aNr: String; aDefault: integer): Extended;
function EditVazio(Edit: TEdit): Boolean;
function TrocarSepDec(const s, s1, s2: string): string;
function VerificarExisteConexaoComInternet: Boolean;
function DownloadFile(SourceFile, DestFile: string): Boolean;
function FileCompare(const FileName1, FileName2: string): Boolean;
function ObterDiretorioDoExecutavel: string;
procedure ExecuteAndWait(const aCommando: string);
function ExtrairVersaoAplicacao: smallint;
procedure SelecionarImpressoraEspecifica(const NomeImpressora: string);
function GetPDVPrinter: String;
procedure DimensionarGrid(dbg: TDBGrid; var formulario);
procedure AjustarColunas(DBGrid: TDBGrid; formulario: Tform);

implementation

function GetPDVPrinter: String;
var
  Reg: TRegistry;
begin
  Reg := TRegistry.Create;
  Reg.RootKey := HKEY_LOCAL_MACHINE;
  result := '';

  if Reg.OpenKey('SOFTWARE\SPIG\Lojista', True) then
    result := Reg.ReadString('SOFTWARE\SPIG\Lojista\PDVPrinter');

  Reg.CloseKey;
  Reg.DisposeOf;
end;

procedure SelecionarImpressoraEspecifica(const NomeImpressora: string);
var
  i: integer;
  ImpressoraEncontrada: Boolean;
begin
  ImpressoraEncontrada := False;
  // Itera por todas as impressoras instaladas
  for i := 0 to Printer.Printers.Count - 1 do
  begin
    if Printer.Printers[i] = NomeImpressora then
    begin
      // Define o PrinterIndex para o índice da impressora encontrada
      Printer.PrinterIndex := i;
      ImpressoraEncontrada := True;
      Break; // Sai do loop assim que encontrar a impressora
    end;
  end;

  if not ImpressoraEncontrada then
  begin
    ShowMessage('A impressora "' + NomeImpressora +
      '" não foi encontrada. Será impresso na IMPRESSORA PADRÃO do Windows.');
    // Opcional: reverter para a impressora padrão do sistema
    Printer.PrinterIndex := -1;
  end;
end;

(*
  * function ExtrairVersaoAplicacao: smallint;
*)

function ExtrairVersaoAplicacao: smallint;
var
  nTamanhoInfo, nTamanhoValor, Handle: Cardinal;
  pInfoVersao: Pointer;
  pValorVersao: PVSFixedFileInfo;
begin
  nTamanhoInfo := GetFileVersionInfoSize(PChar(Application.ExeName), Handle);
  GetMem(pInfoVersao, nTamanhoInfo);
  try
    GetFileVersionInfo(PChar(Application.ExeName), 0, nTamanhoInfo,
      pInfoVersao);
    VerQueryValue(pInfoVersao, '\', Pointer(pValorVersao), nTamanhoValor);

    result := StrToIntDef(StringReplace(Format('%d.%d.%d.%d',
      [HiWord(pValorVersao^.dwFileVersionMS),
      LoWord(pValorVersao^.dwFileVersionMS),
      HiWord(pValorVersao^.dwFileVersionLS),
      LoWord(pValorVersao^.dwFileVersionLS)]), '.', EmptyStr,
      [rfReplaceAll]), 0);
  finally
    FreeMem(pInfoVersao, nTamanhoInfo);
  end;
end;

procedure ExecuteAndWait(const aCommando: string);
var
  tmpStartupInfo: TStartupInfo;
  tmpProcessInformation: TProcessInformation;
  tmpProgram: string;
begin
  tmpProgram := trim(aCommando);
  FillChar(tmpStartupInfo, SizeOf(tmpStartupInfo), 0);
  with tmpStartupInfo do
  begin
    cb := SizeOf(TStartupInfo);
    wShowWindow := SW_HIDE;
  end;

  if CreateProcess(nil, PChar(tmpProgram), nil, nil, True, CREATE_NO_WINDOW,
    nil, nil, tmpStartupInfo, tmpProcessInformation) then
  begin
    // loop every 10 ms
    while WaitForSingleObject(tmpProcessInformation.hProcess, 10) > 0 do
    begin
      Application.ProcessMessages;
    end;
    CloseHandle(tmpProcessInformation.hProcess);
    CloseHandle(tmpProcessInformation.hThread);
  end
  else
  begin
    RaiseLastOSError;
  end;
end;

(*
  * function ExtrairVersaoAplicacao: smallint;
*)

function FileCompare(const FileName1, FileName2: string): Boolean;
var
  f: TextFile;
  SL: TStringList;
  s: string;
begin
  SL := TStringList.Create;
  result := True;
  try
    SL.LoadFromFile(FileName2);
    AssignFile(f, FileName1);
    Reset(f);
    while not Eof(f) do
    begin
      Readln(f, s);
      if SL.IndexOf(s) < 0 then
      begin
        result := False;
      end;
    end;
    CloseFile(f);
  finally
    SL.Free;
  end;
end;

(*
  * function ObterDiretorioDoExecutavel: string;
*)

function ObterDiretorioDoExecutavel: string;
begin
  result := ExtractFilePath(Application.ExeName);
end;

function DownloadFile(SourceFile, DestFile: string): Boolean;
begin
  try
    result := UrlDownloadToFile(nil, PChar(SourceFile), PChar(DestFile),
      0, nil) = 0;
  except
    result := False;
  end;
end;

function VerificarExisteConexaoComInternet: Boolean;
var
  nFlags: Cardinal;
begin
  result := InternetGetConnectedState(@nFlags, 0);
end;

// Pad Right with char

function PadR(const AStr: string; ALength: integer;
  AFillChar: char = ' '): string;

var
  sResult: string;

begin

  sResult := trim(AStr);

  if ALength <= length(sResult) then

    sResult := copy(sResult, 1, ALength)

  else

    sResult := sResult + StringOfChar(AFillChar, ALength - length(sResult));

  result := sResult;

end;



// Pad Left with char{ Right justify a string

function PadL(const AStr: string; ALength: integer;
  AFillChar: char = ' '): string;

var
  sResult: string;

begin

  sResult := trim(AStr);

  if ALength <= length(sResult) then

    sResult := copy(sResult, 1, ALength)

  else

    sResult := StringOfChar(AFillChar, ALength - length(sResult)) + sResult;

  result := sResult;

end;

function CenterText(const Text: string; const TotalWidth: integer;
  const FillChar: char): string;
var
  PadLength: integer;
  LeftPad: integer;
begin
  PadLength := TotalWidth - length(Text);
  if PadLength < 0 then
    result := Text
    // Se o texto for maior que a largura total, retorne-o sem formatação
  else
  begin
    LeftPad := PadLength div 2;
    result := PadL(Text, length(Text) + LeftPad, FillChar);
    result := PadR(result, TotalWidth, FillChar);
  end;
end;

function TrocarSepDec(const s, s1, s2: string): string;
begin
  result := StringReplace(s, s1, s2, [rfReplaceAll]);
end;

function EditVazio(Edit: TEdit): Boolean;
begin
  result := (length(Edit.Text) <= 0);
end;

function Se(exp, expTrue, expFalse: Variant): Variant;
begin
  if exp then
    result := expTrue
  else
    result := expFalse;
end;

function textAlign(Text: String; alin, carac: AnsiChar; tam: integer): String;
var
  nTam, nTextMetade, nTamMetade: integer;
  sResult: String;
begin
  nTamMetade := Floor(tam / 2);
  nTextMetade := Floor(length(Text) / 2);
  nTam := nTamMetade - nTextMetade;
  sResult := Se(alin = 'E', Text + StringOfChar(carac, Floor(nTam * 2)),
    Se(alin = 'C', StringOfChar(carac, nTam) + Text + StringOfChar(carac, nTam),
    StringOfChar(carac, Floor(nTam * 2)) + Text));
  result := sResult;
end;

function safeFloat(sStringFloat: AnsiString): double;
var
  dReturn: double;

begin
  sStringFloat := StringReplace(sStringFloat, '%', '',
    [rfIgnoreCase, rfReplaceAll]);
  sStringFloat := StringReplace(sStringFloat, '$', '',
    [rfIgnoreCase, rfReplaceAll]);
  sStringFloat := StringReplace(sStringFloat, ' ', '',
    [rfIgnoreCase, rfReplaceAll]);
  sStringFloat := StringReplace(sStringFloat, ',', '',
    [rfIgnoreCase, rfReplaceAll]);
  try
    dReturn := strToFloat(sStringFloat);
  except
    dReturn := 0;
  end;
  result := dReturn;

end;

function ConvertToFloat(aNr: String; aDefault: integer): Extended;
var
  s3R: char;
  sNr, sWhole, sCent: String;
  eRC: Extended;
begin
  sNr := ReplaceStr(aNr, ' ', '');

  if (Pos('.', sNr) > 0) or (Pos(',', sNr) > 0) then
  begin
    // Get 3rd character from right
    s3R := LeftStr(RightStr(sNr, 3), 1)[1];
    if s3R <> FormatSettings.DecimalSeparator then
    begin
      if not IsNumber(s3R) then
      begin
        s3R := FormatSettings.DecimalSeparator;
        sWhole := LeftStr(sNr, length(sNr) - 3);
        sCent := RightStr(sNr, 2);
        sNr := sWhole + FormatSettings.DecimalSeparator + sCent;
      end
      else
        // there are no decimals... add ',00'
        sNr := sNr + FormatSettings.DecimalSeparator + '00';
    end;
    // DecimalSeparator is present; get rid of other symbols
    if (FormatSettings.DecimalSeparator = '.') and (Pos(',', sNr) > 0) then
      sNr := ReplaceStr(sNr, ',', '');
    if (FormatSettings.DecimalSeparator = ',') and (Pos('.', sNr) > 0) then
      sNr := ReplaceStr(sNr, '.', '');
  end;

  eRC := strToFloat(sNr);
end;

procedure DimensionarGrid(dbg: TDBGrid; var formulario);
type
  TArray = Array of integer;
  procedure AjustarColumns(Swidth, TSize: integer; Asize: TArray);
  var
    idx: integer;
  begin
    if TSize = 0 then
    begin
      TSize := dbg.Columns.Count;
      for idx := 0 to dbg.Columns.Count - 1 do
        dbg.Columns[idx].Width := (dbg.Width - dbg.Canvas.TextWidth('AAAAAA')
          ) div TSize
    end
    else
      for idx := 0 to dbg.Columns.Count - 1 do
        dbg.Columns[idx].Width := dbg.Columns[idx].Width +
          (Swidth * Asize[idx] div TSize);
  end;

var
  idx, Twidth, TSize, Swidth: integer;
  AWidth: TArray;
  Asize: TArray;
  NomeColuna: String;
begin
  SetLength(AWidth, dbg.Columns.Count);
  SetLength(Asize, dbg.Columns.Count);
  Twidth := 0;
  TSize := 0;
  for idx := 0 to dbg.Columns.Count - 1 do
  begin
    NomeColuna := dbg.Columns[idx].Title.Caption;
    dbg.Columns[idx].Width := dbg.Canvas.TextWidth
      (dbg.Columns[idx].Title.Caption + 'A');
    AWidth[idx] := dbg.Columns[idx].Width;
    Twidth := Twidth + AWidth[idx];
    Asize[idx] := dbg.Columns[idx].Field.Size;
    TSize := TSize + Asize[idx];
  end;
  if dgColLines in dbg.Options then
    Twidth := Twidth + dbg.Columns.Count;

  // adiciona a largura da coluna indicada do cursor
  if dgIndicator in dbg.Options then
    Twidth := Twidth + IndicatorWidth;

  Swidth := dbg.ClientWidth - Twidth;
  AjustarColumns(Swidth, TSize, Asize);
  dbg.Width := dbg.Width + dbg.Canvas.TextWidth('AAAAAA');
  dbg.Left := (Tform(formulario).Width - dbg.Width) div 2 -
    (dbg.Canvas.TextWidth('AA') div 2);
end;

procedure AjustarColunas(DBGrid: TDBGrid; formulario: Tform);
var
  ColumnCount, RowCount: integer;
  DataSetTemp: TDataSet;
  DataSourceTemp: TDataSource;
  contCol, contRow: integer;
  AValue: integer;
  MStrValue, AStrValue: string;
begin
  with formulario do
  begin
    // captura colunas do dbgrid
    ColumnCount := DBGrid.Columns.Count;
    // verifica se existem colunas
    if (ColumnCount = 0) then
      Exit;
    // verifica se o TDataSet do DataSource referenciado no DBGrid está ativo (haha)
    if not DBGrid.DataSource.DataSet.Active then
      Exit;

    // captura em variáveis temporárias o dataset e datasource, e também a quantidade de linhas que sua query retornou no record count
    DataSetTemp := DBGrid.DataSource.DataSet;
    DataSourceTemp := DBGrid.DataSource;
    // esta instrução foi feita para evitar que o usuário veja o processo de redimensionamento do dbgrid.
//    DBGrid.DataSource := nil;
    RowCount := DataSetTemp.RecordCount;

    // varre todas as colunas do dbgrid
    for contCol := 0 to ColumnCount - 1 do
    begin
      AValue := 0;
      AStrValue := '';

      DataSetTemp.First;
      // Seta o primeiro valor como o TÍTULO da coluna para evitar que os campos fiquem "invisíveis", quando não houver campo preenchido.
      MStrValue := DBGrid.Columns[contCol].Title.Caption;
      while not DataSetTemp.Eof do
      begin
        // captura valor e o length do campo atual
        AValue := length(DataSetTemp.FieldByName(DBGrid.Columns[contCol]
          .FieldName).AsString);
        AStrValue := DataSetTemp.FieldByName
          (DBGrid.Columns[contCol].FieldName).AsString;
        DataSetTemp.Next;

        // verifica se a próxima variável é maior que a anterior
        // e mantém a maior.
        if length(MStrValue) < AValue then
          MStrValue := AStrValue;
      end;

      // seta a largura atual com o tamanho do campo maior capturado
      // anteriormente (Observe que há uma conversão de texto para Width,
      // isto é para capturar o valor real da largura do texto.)
      DBGrid.Columns[contCol].Width := Canvas.TextWidth(MStrValue) + 15;
    end;

    // DataSource novamente referenciado, para evitar Acess Violation.
    DBGrid.DataSource := DataSourceTemp;
  end;
end;

end.
