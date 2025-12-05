unit UAtualizacao;

interface

Uses Forms, StdCtrls, UComum, IniFiles, SysUtils, Windows, Controls,
  System.IOUtils, ExtCtrls, Classes, Dialogs;

procedure Atualizacao(app: String);

implementation

var MSG: TLabel; MSG1, Arquivo: string; nNumeroVersaoLocal,
    nNumeroVersaoFTP: smallint; bAtuSucess: Boolean;
    SR: TSearchRec; F: TForm; Borda: TShape;

procedure Atualizacao(app: String);

    (***
    *  function ObterAtualizacaoJSON: smallint;
    *)

    function ObterAtualizacaoINI: smallint;
    var
      sNumeroVersao, fileName: string;
      iniFile: TIniFile;
    const
      SourceFile = 'https://lojistabucket.s3.us-east-1.amazonaws.com/lojista.ver';
      DestFile = 'lojista.ini';
      TempFile = 'c:\windows\temp\lojista.tmp';
    begin

      try
        fileName := ObterDiretorioDoExecutavel + DestFile;
        iniFile := TIniFile.Create(fileName);

        if FileExists(TempFile) then
          DeleteFile(PWideChar(TempFile));

        if FileExists(ObterDiretorioDoExecutavel + DestFile) then
          DeleteFile(PWideChar(ObterDiretorioDoExecutavel + DestFile));

        result := 0;

        MSG.Caption := MSG1 + #13 + #10 + 'Obtendo arquivos...';
        Application.ProcessMessages;



        // baixa o arquivo "Atualizacao.json" para o computador
        //if not Funcao.DownloadFile(SourceFile, DestFile) then
        DownloadFile(SourceFile, TempFile);

//        ShowMessage('aguardando olhares a pasta WINDOWS\TEMP') ;

        // deleta o arquivo "lojista.ini" do computador, caso exista,
        // evitando erro de arquivo já existente
        if FileExists(TempFile) and
          FileExists(ObterDiretorioDoExecutavel + DestFile) then
          if not FileCompare(TempFile, DestFile) then
          begin
            { Diferentes }
            DeleteFile(PWideChar(ObterDiretorioDoExecutavel + DestFile));
            RenameFile(TempFile,
              ObterDiretorioDoExecutavel + DestFile);
          end;

        if FileExists(TempFile) then
        begin
          MoveFile(PWideChar(TempFile), PWideChar(ObterDiretorioDoExecutavel + DestFile));

          // lê o número da versão
          sNumeroVersao := iniFile.ReadString(app, 'versao', sNumeroVersao);
        end;

        MSG.Caption := MSG1 + #13 + #10 + 'Obtendo dados da versão...';
        Application.ProcessMessages;


        // retira os pontos (exemplo: de "1.0.1" para "101")
        sNumeroVersao := StringReplace(sNumeroVersao, '.', EmptyStr, [rfReplaceAll]);

        // converte o número da versão para número
        result := StrToIntDef(sNumeroVersao, 0);

      finally
        iniFile.Destroy;
      end;
    end;

    (**
    * procedure BaixarAtualizacao;
    *)

    procedure BaixarAtualizacao;
    //var
    //  strCommand: string;
    const
      SourceFile = 'https://lojistabucket.s3.us-east-1.amazonaws.com/lojista.7z';
      DestFile = 'lojista.7z';
      caminhoLojista = 'c:\lojista\';
    begin

      // deleta o arquivo "lojista.7z", caso exista,
      // evitando erro de arquivo já existente
      if FileExists(caminhoLojista + 'lojista.7z') then
        DeleteFile(PWideChar(caminhoLojista + 'lojista.7z'));


      // baixa o arquivo "lojista.7z" para o computador
      if not DownloadFile(SourceFile,caminhoLojista + DestFile) then
      begin
        bAtuSucess := False;
        //      raise Exception.Create('Erro ao baixar a atualização: ' + E.Message);
        Application.MessageBox(PWideChar('Erro ao baixar a atualização: ' + SourceFile), 'Problema no processo de atualização.', MB_ICONERROR);
        // interrompe a atualização
        Exit;
      end;

    end;


    (**
    * procedure DescompactarAtualizacao;
    *)

    procedure DescompactarAtualizacao;
    var
      sCaption, sNomeArquivoAtualizacao: string; //Tempo: Extended;
    const
      caminhoLojista = 'c:\lojista\';
    begin
      { Verifica a existência dos arquivos necessários. }
      if not FileExists(caminhoLojista + '7z.exe') or
        not FileExists(caminhoLojista + '7z.dll') then
      begin
        Application.MessageBox(PChar('A Atualização não pode ser realizada. ' +
          'Faltando arquivos necesários.' +
          #13 + #10 + 'Favor comunicar ao Suporte!'),
          'Atualização.', MB_ICONWARNING);
        bAtuSucess := False;
        Exit;
      end;

//      showmessage('renomeando "' + caminhoLojista + app + '\' + app + '.exe"...');

      // deleta o backup anterior, ou melhor, da versão anterior,
      // evitando erro de arquivo já existente
      if FileExists(caminhoLojista + app + '\' + app + '_Backup.bkp') then
        DeleteFile(PWideChar(caminhoLojista + app + '\' + app + '_Backup.bkp'));

      // Renomeia o executável atual (desatualizado) para "app_Backup.bkp"
      RenameFile(caminhoLojista + app + '\' + app + '.exe',
        caminhoLojista + app + '\' + app + '_Backup.bkp');

//      showmessage('para"' + caminhoLojista + app + '\' + app + '_Backup.bkp".');

      // armazena o nome do arquivo de atualização em uma variável
      sNomeArquivoAtualizacao := 'lojista.7z';

      // executa a linha de comando do 7-Zip para descompactar o arquivo baixado
    {  ShellExecute(0, nil, '7z',  PChar(' x -aoa' +
        sNomeArquivoAtualizacao + ' -o' + ObterDiretorioDoExecutavel), '', SW_SHOW);}
      ChDir('C:');
      ChDir(caminhoLojista);

      if FileExists(sNomeArquivoAtualizacao) then
        ExecuteAndWait('7z x -aoa ' + sNomeArquivoAtualizacao + ' -o' + caminhoLojista);
    //  Inicio := TimeGetTime;

      sCaption := MSG.Caption;

      if not FileExists(caminhoLojista + app + '\' + app + '.exe') then
      begin
        bAtuSucess := False;
        Application.MessageBox(PChar('A Atualização não pode ser realizada. ' +
          'Falha ao descompactar arquivos.' +
          #13 + #10 + 'Favor comunicar ao Suporte!'),
          'Revertendo...', MB_ICONWARNING);
        // Renomeia o executável "app_Backup.bkp" para app.exe.
        RenameFile(caminhoLojista + app + '\' + app+'_Backup.bkp',
          caminhoLojista + app + '\'  + app + '.exe');
      end else bAtuSucess := True;

    end;


begin
  F := TForm.Create(Application);
  F.BorderStyle := bsNone;
  F.BorderWidth := 1;
  F.Position := poDesigned;
  F.Width := 300;
  F.Height := 72;

  Borda := TShape.Create(Application);
  Borda.Parent := F;
  Borda.Align := alClient;
//  Borda.Brush.Color := clRosyBrown;

  MSG1 := 'AGUARDE...';

  MSG := TLabel.Create(application);
  MSG.Parent := F;
  MSG.Transparent := True;
  MSG.AutoSize := False;
  MSG.Width := 294;
  MSG.Height := 66;
  MSG.Caption := MSG1;
  MSG.Alignment := taCenter;
  MSG.Layout := tlCenter;
//  MSG.Font.Color := corAtualFont;
//  MSG.Font.Style := [fsBold];

  F.Show;
  F.Update;

  MSG.Caption := MSG1 + #13 + #10 + 'Verificando conexão com a internet...';
  Application.ProcessMessages;

  if VerificarExisteConexaoComInternet then
  begin

    MSG.Caption := MSG1 + #13 + #10 + 'Conectado ao Servidor de atualizações.' + #13 + #10 + 'Verificando se há atualização disponível...';
    Application.ProcessMessages;

    nNumeroVersaoFTP := ObterAtualizacaoINI;

    nNumeroVersaoLocal := ExtrairVersaoAplicacao;

    if nNumeroVersaoLocal < nNumeroVersaoFTP then
    begin
      if Application.MessageBox(PChar(
        'Há uma nova versão do '+app+' disponível.' +
        #13 + #10 + 'Prossegue com a atualização? (Recomendado)'),
        'Atualização de versão',
        MB_ICONQUESTION + MB_YESNO) = mrYes then
      begin

        MSG.Caption := MSG1 + #13 + #10 + 'Baixando atualização...';
        Application.ProcessMessages;

        BaixarAtualizacao;

        MSG.Caption := MSG1 + #13 + #10 + 'Descompactando atualização...';
        Application.ProcessMessages;

        DescompactarAtualizacao;

        MSG.Caption := MSG1 + #13 + #10 + 'Renomeando e apagando exe''s ...';
        Application.ProcessMessages;

        { Apaga todos os .exe }
        RenameFile(ObterDiretorioDoExecutavel + app +'.exe',
          ObterDiretorioDoExecutavel + '___temp1.file');

//        showmessage('tecle algo pra conmtinuar');

        if FindFirst(ObterDiretorioDoExecutavel + '*'+app+'*.exe*', faAnyFile, SR) = 0 then
        begin
          repeat
            if (SR.Attr and faDirectory) <> faDirectory then
            begin
              Arquivo := ObterDiretorioDoExecutavel + SR.Name;
              windows.DeleteFile(PChar(Arquivo));
            end;
          until FindNext(SR) <> 0;
        end;

        RenameFile(ObterDiretorioDoExecutavel + '___temp1.file',
          ObterDiretorioDoExecutavel + app + '.exe');

//        showmessage('tecle algo pra conmtinuar');

        MSG.Caption := MSG1 + #13 + #10 + 'Renomeando e apagando exe''s Feitos.';
        Application.ProcessMessages;

        if bAtuSucess then
        begin
          if Assigned(MSG) then
            MSG.Free;
          if Assigned(Borda) then
            Borda.Free;
          if Assigned(F) then
            F.Free;
          Application.MessageBox('Atualização concluída com sucesso! ' + #13 + 'Agora execute a aplicação.', 'Atualização Lojista', MB_ICONINFORMATION);
  //                  ShellExecute(Handle, nil, PChar('Sigad.exe'), '', nil, SW_SHOWNORMAL);
          Application.Terminate;
        end;
      end;
    end
    else
    begin
    {
      MSG1 := MSG1 + #13 + #10 + 'Não foi encontrada nenhuma atualização disponível!';
      Application.MessageBox(PChar(MSG1), 'Atualização Lojista', MB_ICONINFORMATION);
      Application.ProcessMessages;
      }
    end;

  end;


  if Assigned(MSG) then
    MSG.Caption := MSG1;
  Application.ProcessMessages;

  if Assigned(MSG) then
    MSG.Free;
  if Assigned(Borda) then
    Borda.Free;
  if Assigned(F) then
    F.Free;

end;

end.
