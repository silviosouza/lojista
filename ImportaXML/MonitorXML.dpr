program MonitorXML;

{$APPTYPE CONSOLE}
{$TYPEDADDRESS OFF}
{$R *.res}

uses
  System.SysUtils,
  Windows,
  Vcl.ExtCtrls,
  System.Classes,
//  UDataModule in 'UDataModule.pas' {DataModule1: TDataModule} ,
  ACBrBase, ACBrDFe, ACBrNFe, Vcl.Forms, ACBrNFe.Classes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.ConsoleUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  pcnConversao, iniFiles, {pcnNfeW,} ACBrMail, blcksock, FireDAC.Phys.MySQLWrapper;

type
  TEventHandlers = class
    procedure OnTimerTick(Sender: TObject);
  end;

var
  Timer: TTimer;
  EventHandlers: TEventHandlers;
  Lista: TStringList;
  ACBrNFe1: TACBrNFe;
  Application: TApplication;
  SpigConnection: TFDConnection;
  caminho: String;
  estoqueID: Integer;
  ServerName:String;
  ACBrMail1: TACBrMail;
  qry, Desti: String;

  // Tabelas
  PessoasTable: TFDQuery;
  Doc_entradaTable: TFDQuery;
  Doc_transpTable: TFDQuery;
  EmpresasTable: TFDQuery;
  ConfigTable: TFDQuery;
  ProdutosTable: TFDQuery;
  Pro_entradaTable: TFDQuery;
  RastroTable: TFDQuery;
  MedTable: TFDQuery;
  Pro_estoqueTable: TFDQuery;
  DupTable: TFDQuery;
  FatTable: TFDQuery;
  ProForTable: TFDQuery;

function Se(exp, exp1, exp2 : Variant) : Variant;
begin
  if exp then
    Result := exp1
  else
    Result := exp2;
end;

procedure EnviarEmail(corpo:String);
begin
  Desti := 'silvioalex.souza@gmail.com';

  if not Assigned(ACBrMail1) then
    ACBrMail1 := TACBrMail.Create(Application);

  ACBrMail1.Clear;
  ACBrMail1.IsHTML := True;
  ACBrMail1.Subject := 'Não responder. Erro ao processar XML.';

  ACBrMail1.From := 'silvio@spig.com.br';
  ACBrMail1.FromName := 'Suporte SPIG';
  ACBrMail1.Host := 'smtp.zoho.com'; // troque pelo seu servidor smtp
  ACBrMail1.Username := 'silvio@spig.com.br';
  ACBrMail1.Password := 'fxuchu3p';
  ACBrMail1.Port := '587'; // troque pela porta do seu servidor smtp
  ACBrMail1.SetTLS := False;
  ACBrMail1.SetSSL := False; // Verifique se o seu servidor necessita SSL
  ACBrMail1.DefaultCharset := TMailCharset(27);
  ACBrMail1.IDECharset := TMailCharset(15);
  ACBrMail1.AddAddress( Desti );
//    ACBrMail1.AddCC( Funcao.BuscaCampoString('select par_info_email_cc from tbl_parametros',)
  ACBrMail1.SSLType := TSSLType(0);

//  ACBrMail1.Body.Add('Corpo E-mail teste');
  ACBrMail1.Body.Add(corpo);

  try
    ACBrMail1.Send(False);

  except on E: Exception do
    writeln(E.ClassName, ': ', E.Message);
  end;


end;

procedure DoDatabaseQuery(DataSet: TFDQuery; QueryString: String;
  QryUpd: Boolean = False);
  procedure Execute;
  begin
    with DataSet, SQL do
    begin
      Close;
      Clear;
      Add(QueryString);
      try
        // Perform your database operations here
        if QryUpd then
          ExecSQL
        else
          Open;
      except
        on E: EMysqlNativeException do
        begin
          if E.ErrorCode = 2006 then
          // Error code for "MySQL server has gone away"
          begin
            try
              // Attempt to reconnect
              DataSet.Active := False;
              DataSet.Active := True;
              if QryUpd then
                ExecSQL
              else
                Open;
            except
              on E: Exception do
              begin
                writeln(E.ClassName, ': ', E.Message);
                EnviarEmail('Failed to reconnect: ' + E.Message);
                Exit;
              end;
            end;
          end;
          raise; // Re-raise other exceptions
        end;
      end;
    end;
  end;

begin

  try
    SpigConnection.Connected := True;
    Execute;
  finally
//    SpigConnection.Connected := False; // Always close the connection
  end;
end;

function TemAtributo(Attr, Val: Integer): Boolean;
begin
  Result := Attr and Val = Val;
end;

procedure ListarArquivos(Diretorio: string; Sub: Boolean);
var
  F: TSearchRec;
  Ret: NativeUInt;
  TempNome: string;
begin
  Ret := FindFirst(Diretorio + '\*.xml', faAnyFile, F);
  try
    while Ret = 0 do
    begin
      if TemAtributo(F.Attr, faDirectory) then
      begin
        if (F.Name <> '.') And (F.Name <> '..') then
          if Sub = True then
          begin
            TempNome := Diretorio + '\' + F.Name;
            ListarArquivos(TempNome, True);
          end;
      end
      else
      begin
        if F.Size > 0 then
          Lista.Add(Diretorio + '\' + F.Name);
      end;
      Ret := FindNext(F);
    end;
  finally
    begin
      System.SysUtils.FindClose(F);
    end;
  end;
end;

procedure TEventHandlers.OnTimerTick(Sender: TObject);
var
  I, T, D, R, M, N, EmiID, TraID, DocID, ProID, PreID, FatID: Integer;
  nf: TNFe;
  dest: TDest;
  emit: TEmit;
  endemit: TEnderEmit;
  transp: TTransp;
  transporta: TTransporta;
  vol: TVolCollection;
  prod: TProd;
  det: TDetCollection;
  rastro: TRastroCollection;
  med: TmedCollection;
  cobr: TCobr;
  fat: TFat;
  dup: TDupCollection;
  strcProd: String;
begin
  FormatSettings.DecimalSeparator := '.';

  try

    with ConfigTable, SQL do
    begin
      Close;
      Clear;
      Add('SELECT * FROM config');
      Open;
      if not Eof then
      begin
        caminho := FieldByName('caminho_xml').AsString;
        estoqueID := FieldByName('estoque_id').AsInteger;
      end
      else
      begin
        writeln('Caminho dos arquivos ".XML" não configurado');
        Sleep(5000);
        Application.Terminate();
      end;
    end;

    if Lista.Count = 0 then
      ListarArquivos(caminho, False)
    else
    begin
      ACBrNFe1 := TACBrNFe.Create(Application);
      ACBrNFe1.NotasFiscais.Clear;
      for I := 0 to Lista.Count - 1 do
      begin
        ACBrNFe1.NotasFiscais.LoadFromFile(Lista[I]);
        nf := ACBrNFe1.NotasFiscais.Items[I].NFe;
        dest := nf.dest;

        with EmpresasTable, SQL do
        begin
          Close;
          Clear;
          Add('SELECT * FROM empresas WHERE cnpjcpf = ' + dest.CNPJCPF);
          Open;
          if Eof then
          begin
            RenameFile(Lista[I], Lista[I] + '.invalido');
            writeln('Nota não emitida para este Destinatário! ' + Lista[I]);
            Lista.Delete(I);
            break;
          end;
        end;

        if nf.procNFe.cStat <> 100 then
        begin
          RenameFile(Lista[I], Lista[I] + '.invalido');
          writeln('Nota não Autorizada! ' + Lista[I]);
          Lista.Delete(I);
          break;
        end;

        emit := nf.emit;
        endemit := nf.emit.EnderEmit;
        transp := nf.transp;
        transporta := nf.transp.transporta;
        vol := transp.vol;

        // Pesquisa Emitente

        with PessoasTable, SQL do
        begin
          Close;
          Clear;
          Append('SELECT * FROM pessoas WHERE doc_numero = ' +
            QuotedStr(emit.CNPJCPF) + ';');
//          savetofile('pessoas.sql');
           Open;
          if Eof then
          // Adiciona
          begin
            Close;
            Clear;
            Append('INSERT INTO pessoas (doc_numero, nome, apelido, ');
            Append('fixo, cep, logra, nro, bairro, mun, uf, ie) ');
            Append('VALUES ( ' + QuotedStr(emit.CNPJCPF));
            Append(', ' + QuotedStr(emit.xNome));
            Append(', ' + QuotedStr(emit.xFant));
            Append(', ' + QuotedStr(endemit.fone));
            Append(', ' + endemit.CEP.ToString);
            Append(', ' + QuotedStr(endemit.xLgr));
            Append(', ' + QuotedStr(endemit.nro));
            Append(', ' + QuotedStr(endemit.xBairro));
            Append(', ' + QuotedStr(endemit.xMun));
            Append(', ' + QuotedStr(endemit.UF));
            Append(', ' + QuotedStr(emit.IE) + ')');
            ExecSQL;
            Close;
            Clear;
            Append('SELECT LAST_INSERT_ID() as id');
            Open;
          end;
          EmiID := PessoasTable.FieldByName('id').AsInteger;
        end;
        writeln(emit.CNPJCPF + ' - ' + emit.xNome);

        // Pesquisa Transportador

        if (transporta.CNPJCPF.Length > 0) then
        begin
          with PessoasTable, SQL do
          begin
            Close;
            Clear;
            Append('SELECT * FROM pessoas WHERE doc_numero = ' +
              QuotedStr(transporta.CNPJCPF) + ';');
//            savetofile('transporta.sql');
            Open;
            if Eof then
            // Adiciona
            begin
              Close;
              Clear;
              Append('INSERT INTO pessoas (doc_numero, nome, ');
              Append('logra, mun, uf, ie) ');
              Append('VALUES ( ' + QuotedStr(transporta.CNPJCPF));
              Append(', ' + QuotedStr(transporta.xNome));
              Append(', ' + QuotedStr(transporta.xEnder));
              Append(', ' + QuotedStr(transporta.xMun));
              Append(', ' + QuotedStr(transporta.UF));
              Append(', ' + QuotedStr(transporta.IE) + ')');
              ExecSQL;
              Close;
              Clear;
              Append('SELECT LAST_INSERT_ID() as id');
              Open;
            end;
            TraID := FieldByName('id').AsInteger;
          end;
          writeln(transporta.CNPJCPF + ' - ' + transporta.xNome);
        end; // Fim transportador

        // Pesquisa Nota

        with Doc_entradaTable, SQL do
        begin
          Close;
          Clear;
          Append('SELECT * FROM doc_entrada WHERE numero = ' +
            nf.Ide.nNF.ToString + ' AND pes_id = ' + EmiID.ToString);
          Open;
          if Eof then
          // Adiciona
          begin
            Close;
            Clear;
            Append('INSERT INTO doc_entrada (numero, serie, pes_id, emissao_at, ');
            Append('doc_transp, chave, vbc, vicms, vbcst, vst, vtprod, vfrete, ');
            Append('vseg, vdesc, vipi, vpis, vcofins, voutro, vnf, infCpl, emp_id) ');
            Append('VALUES ( ' + nf.Ide.nNF.ToString);
            Append(', ' + nf.Ide.serie.ToString);
            Append(', ' + EmiID.ToString);
            Append(', ' + QuotedStr(FormatDateTime('yyyy-mm-dd hh:nn:ss',
              nf.Ide.dEmi)));
            Append(', ' + QuotedStr(transporta.CNPJCPF));
            Append(', ' + QuotedStr(nf.procNFe.chNFe));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vBC));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vICMS));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vBCST));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vST));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vProd));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vFrete));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vSeg));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vDesc));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vIPI));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vPIS));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vCOFINS));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vOutro));
            Append(', ' + FloatTOStr(nf.Total.ICMSTot.vNF));
            Append(', "' + nf.InfAdic.infCpl);
            Append('", ' + IntToStr(EmpresasTable.FieldValues['id']));
            Append(')');
            savetofile('insertdoc_entrada.sql');
            ExecSQL;
            Close;
            Clear;
            Append('SELECT LAST_INSERT_ID() as id');
            Open;
          end
          else
          begin
            writeln('Nota já processada !' + Lista[I]);
            DeleteFile(PWideChar(Lista[I]));
            break
          end;
          DocID := FieldByName('id').AsInteger;
        end;

        cobr := nf.cobr;
        dup := cobr.dup;

        if (cobr.fat.nFat.Length > 0) then
        begin
          with FatTable, SQL do
          begin
            Close;
            Clear;
            Append('SELECT * FROM faturas WHERE idDoc = ' + DocID.ToString +
              ' AND nFat = ' + QuotedStr(cobr.fat.nFat));
//              savetofile('fatura.sql');
            Open;
            if Eof then
            // Adiciona
            begin
              Close;
              Clear;
              Append('INSERT INTO faturas (idDoc, nFat, vOrig, vDesc, vLiq) ');
              Append('VALUES ( ' + DocID.ToString);
              Append(', ' + QuotedStr(cobr.fat.nFat));
              Append(', ' + CurrToStr(cobr.fat.vOrig));
              Append(', ' + CurrToStr(cobr.fat.vDesc));
              Append(', ' + CurrToStr(cobr.fat.vLiq));
              Append(')');
              ExecSQL;
              Close;
              Clear;
              Append('SELECT LAST_INSERT_ID() as id');
              Open;
            end;
            FatID := FieldByName('id').AsInteger;
          end;

          if dup.Count > 0 then
          begin
            for N := 0 to dup.Count - 1 do
            begin

              with DupTable, SQL do
              begin
                Close;
                Clear;
                Append('SELECT * FROM dup WHERE idDoc = ' + DocID.ToString +
                  ' AND idFat = ' + QuotedStr(cobr.fat.nFat) + ' AND nDup = ' +
                  QuotedStr(cobr.dup.Items[N].nDup));
//                  savetofile('selectdup.sql');
                Open;
                if Eof then
                // Adiciona
                begin
                  Close;
                  Clear;
                  Append('INSERT INTO dup (idDoc, idFat, nDup, dVenc, vDup) ');
                  Append('VALUES ( ' + DocID.ToString);
                  Append(', ' + FatID.ToString);
                  Append(', ' + dup.Items[N].nDup);
                  Add(',' + QuotedStr(FormatDateTime('yyyy-mm-dd hh:nn:ss',
                    dup.Items[N].dVenc)));
                  Append(', ' + CurrToStr(dup.Items[N].vDup));
                  Append(')');
                  ExecSQL;
                end;
              end;
            end;
          end;    // Fim Dup
        end;      // Fim Cobr

        // Adiciona Volumes se houverem
        if transp.vol.Count > 0 then
        begin
          for T := 0 to transp.vol.Count - 1 do
          begin
            with Doc_transpTable, SQL do
            begin
              Close;
              Clear;
              Append('SELECT * FROM doc_transp WHERE doc_numero = ' +
                nf.Ide.nNF.ToString + ' AND pes_id = ' + TraID.ToString);
              Open;
              if Eof then
              // Adiciona
              begin
                Close;
                Clear;
                Append('INSERT INTO doc_transp (doc_numero, pes_id, qVol, ');
                Append('espvol, marca, pesol, pesob, nvol )');
                Append('VALUES ( ' + nf.Ide.nNF.ToString);
                Append(', ' + TraID.ToString);
                Append(', ' + vol.Items[T].qVol.ToString);
                Append(', ' + QuotedStr(vol.Items[T].esp));
                Append(', ' + QuotedStr(vol.Items[T].marca));
                Append(', ' + FloatTOStr(vol.Items[T].pesoL));
                Append(', ' + FloatTOStr(vol.Items[T].pesoB));
                Append(', ' + QuotedStr(vol.Items[T].nVol));
                Append(')');
                try
                  ExecSQL;
                except
                  on E: Exception do
                    raise Exception.Create(E.Message);
                end;
              end;
            end;
          end;
        end;

        det := nf.det;

        // Pesquisa Produto

        for D := 0 to det.Count - 1 do
        begin
          prod := det.Items[D].prod;
          rastro := nf.det.Items[D].prod.rastro;
          med := nf.det.Items[D].prod.med;

          with ProdutosTable, SQL do
          begin
            Close;
            Clear;

            Append('SELECT * FROM produtos p LEFT JOIN pro_for pf ' +
              'ON pf.pro_id = p.id WHERE pf.cprod = ' + QuotedStr(prod.cProd) +
              ' OR p.nome = ' + QuotedStr(prod.xProd));

            (*
            Append('SELECT * FROM produtos WHERE (cprod = ' +
              QuotedStr(prod.cProd) + ' OR ean = ' + QuotedStr(prod.cEAN) +
              ') AND nome = ' + QuotedStr(prod.xProd));
            *)

            Open;
            if Eof then
            // Adiciona
            begin
              Close;
              Clear;
              Append('INSERT INTO produtos (ean, nome, un, ncm, cest, createdAt) ');
              Append('VALUES ( ' + QuotedStr(prod.cEAN));
              Append(', ' + QuotedStr(prod.xProd));
              Append(', ' + QuotedStr(prod.uCom));
              Append(', ' + QuotedStr(prod.NCM));
              Append(', ' + QuotedStr(prod.CEST));
//              Append(', ' + EmiID.ToString);
              Append(', ' + QuotedStr(FormatDateTime('yyyy-mm-dd',Now())));
              Append(')');
              // savetofile('sql.sql');
              ExecSQL;
              Close;
              Clear;
              Append('SELECT LAST_INSERT_ID() as id');
              Open;
            end;
            ProID := FieldByName('id').AsInteger;
          end;
          writeln(prod.cEAN + ' - ' + prod.xProd);

          strcProd := Se(prod.cProd = '', '_F' + ProID.ToString, prod.cProd);
          qry := 'INSERT INTO pro_for (pro_id, cProd) VALUES (' + ProID.ToString
                + ', ' + QuotedStr(strcProd) + ');';

          DoDatabaseQuery(ProForTable, qry, True);

          with Pro_entradaTable, SQL do
          begin
            Close;
            Clear;
            Append('SELECT * FROM pro_entrada WHERE (cProd = ' +
              QuotedStr(prod.cProd) + ' OR cEAN = ' + QuotedStr(prod.cEAN) +
              ') AND xProd = ' + QuotedStr(prod.xProd));
            Open;
            if Eof then
            // Adiciona
            begin
              Close;
              Clear;
              Append('INSERT INTO pro_entrada (idDoc, cProd, cEAN, xProd, ncm, cest, ');
              Append('cfop, uCom, uTrib, qCom, qTrib, vProd, vUnCom, cEANTrib, ');
              Append('vUnTrib, xPed) ');
//              Append('vUnTrib, indTot, xPed) ');
              Append('VALUES ( ' + DocID.ToString);
              Append(', ' + QuotedStr(prod.cProd));
              Append(', ' + QuotedStr(prod.cEAN));
              Append(', ' + QuotedStr(prod.xProd));
              Append(', ' + QuotedStr(prod.NCM));
              Append(', ' + QuotedStr(prod.CEST));
              Append(', ' + QuotedStr(prod.CFOP));
              Append(', ' + QuotedStr(prod.uCom));
              Append(', ' + QuotedStr(prod.uTrib));
              Append(', ' + FloatTOStr(prod.qCom));
              Append(', ' + FloatTOStr(prod.qTrib));
              Append(', ' + FloatTOStr(prod.vProd));
              Append(', ' + FloatTOStr(prod.vUnCom));
              Append(', ' + QuotedStr(prod.cEANTrib));
              Append(', ' + FloatTOStr(prod.vUnTrib));
//              Append(', ' + indTotToStr(prod.IndTot));
              Append(', ' + QuotedStr(prod.xPed));
              Append(')');
//              savetofile('sql.sql');
              ExecSQL;
              Close;
              Clear;
              Append('SELECT LAST_INSERT_ID() as id');
              Open;
            end;
            PreID := FieldByName('id').AsInteger;
          end;
          writeln(PreID);

          if rastro.Count > 0 then
          begin
            for R := 0 to rastro.Count - 1 do
            begin
              with RastroTable, SQL do
              begin
                Close;
                Clear;
                Add('SELECT * FROM rastro WHERE idDoc = ' + DocID.ToString +
                  ' AND cProd =' + QuotedStr(prod.cProd) + ' AND nLote=' +
                  QuotedStr(rastro.Items[R].nLote));
//                savetofile('sql.sql');
                Open;
                if Eof then
                // Adiciona
                begin
                  Close;
                  Clear;
                  Add('INSERT INTO rastro (idDoc, cProd, nLote, qLote, dFab, dVal) ');
                  Add('VALUES (' + DocID.ToString);
                  Add(',' + QuotedStr(prod.cProd));
                  Add(',' + QuotedStr(rastro.Items[R].nLote));
                  Add(',' + CurrToStr(rastro.Items[R].qLote));
                  Add(',' + QuotedStr(FormatDateTime('yyyy-mm-dd hh:nn:ss',
                    rastro.Items[R].dFab)));
                  Add(',' + QuotedStr(FormatDateTime('yyyy-mm-dd hh:nn:ss',
                    rastro.Items[R].dVal)));
                  Append(')');
//                  savetofile('sql.sql');
                  ExecSQL;
                end
                { else
                  begin
                  Close;
                  Clear;
                  Add('UPDATE rastro SET qLote = qLote + ' + CurrToStr(rastro.Items[R].qLote);
                  Add(' WHERE idDoc = ' + DocID.ToString + ' AND cProd =' +
                  QuotedStr(prod.cProd) + ' AND nLote=' +
                  QuotedStr(rastro.Items[R].nLote));
                  savetofile('sql.sql');
                  ExecSQL;
                  end; }
              end;
            end;

          end; // Fim rastro

          if med.Count > 0 then
          begin
            for M := 0 to med.Count - 1 do
            begin
              with MedTable, SQL do
              begin
                Close;
                Clear;
                Add('SELECT * FROM med WHERE idDoc = ' + DocID.ToString +
                  ' AND cProd =' + QuotedStr(prod.cProd) + ' AND cProdANVISA=' +
                  QuotedStr(med.Items[M].cProdANVISA));
//                savetofile('sql.sql');
                Open;
                if Eof then
                // Adiciona
                begin
                  Close;
                  Clear;
                  Add('INSERT INTO med (idDoc, cProd, cProdANVISA, vpmc) ');
                  Add('VALUES (' + DocID.ToString);
                  Add(',' + QuotedStr(prod.cProd));
                  Add(',' + QuotedStr(med.Items[M].cProdANVISA));
                  Add(',' + CurrToStr(med.Items[M].vPMC));
                  Append(')');
//                  savetofile('sql.sql');
                  ExecSQL;
                end
              end;
            end;

          end; // Fim med

          // Entrada no estoque informado na configuração
          with Pro_estoqueTable, SQL do
          begin
            Close;
            Clear;
            Add('SELECT * FROM pro_estoque WHERE pro_id = ' + ProID.ToString +
              ' AND estoque_id =' + estoqueID.ToString);
//            savetofile('sql.sql');
            Open;
            if Eof then
            // Adiciona
            begin
              Close;
              Clear;
              Add('INSERT INTO pro_estoque(pro_id, estoque_id, pro_saldo) ');
              Add('VALUES (' + ProID.ToString);
              Add(',' + estoqueID.ToString);
              Add(',' + CurrToStr(prod.qCom));
              Append(')');
//              savetofile('sql.sql');
              ExecSQL;
            end
            else // Soma
            begin
              Close;
              Clear;
              Add('UPDATE pro_estoque SET pro_saldo = pro_saldo + ' +
                CurrToStr(prod.qCom) + ' WHERE pro_id = ' + ProID.ToString +
                ' AND estoque_id = ' + estoqueID.ToString);
//              savetofile('sql.sql');
              ExecSQL;
            end;
          end;

        end;
        // Ao concluir o processamento total do XML
        DeleteFile(PWideChar(Lista[I]));
      end;
      Lista.Clear;
      FormatSettings.DecimalSeparator := ',';
      writeln('XML Processado!');

    end;

  except
    on E: Exception do
    begin
      writeln(E.ClassName, ': ', E.Message);
      EnviarEmail(E.ClassName + ': ' + E.Message);
      Application.Terminate;
    end;
  end;
end;

procedure MsgPump;

var
  Unicode: Boolean;
  Msg: TMsg;
  arqIni: TIniFile;
  exePath:String;

begin

  exePath := ExtractFilePath(Application.ExeName);
  arqIni := TIniFile.Create(exePath+'FDConnectionDefs.ini');
  Lista := TStringList.Create();
  SpigConnection := TFDConnection.Create(Application);
  SpigConnection.ConnectionDefName := 'Spig';
  SpigConnection.DriverName := arqIni.ReadString('Spig','DriverID','MySQL');
  SpigConnection.Params.Clear;
  SpigConnection.Params.Database := arqIni.ReadString('Spig','Database','spig');
  SpigConnection.Params.Password := arqIni.ReadString('Spig','Password','fxuchu3p');
  SpigConnection.Params.UserName := arqIni.ReadString('Spig','User_Name','root');
  SpigConnection.Params.DriverID := arqIni.ReadString('Spig','DriverID','MySQL');
  SpigConnection.Params.Add('Server='+arqIni.ReadString('Spig','Server','spig.ddns.net'));
  SpigConnection.Params.Add('Port=' + arqIni.ReadString('Spig','Port','3306'));
  arqIni.Free;

  ServerName := SpigConnection.Params.Values['Server'];
  writeln(ServerName);

  PessoasTable := TFDQuery.Create(Application);
  PessoasTable.Connection := SpigConnection;

  Doc_entradaTable := TFDQuery.Create(Application);
  Doc_entradaTable.Connection := SpigConnection;

  Doc_transpTable := TFDQuery.Create(Application);
  Doc_transpTable.Connection := SpigConnection;

  EmpresasTable := TFDQuery.Create(Application);
  EmpresasTable.Connection := SpigConnection;

  ConfigTable := TFDQuery.Create(Application);
  ConfigTable.Connection := SpigConnection;

  ProdutosTable := TFDQuery.Create(Application);
  ProdutosTable.Connection := SpigConnection;

  Pro_entradaTable := TFDQuery.Create(Application);
  Pro_entradaTable.Connection := SpigConnection;

  RastroTable := TFDQuery.Create(Application);
  RastroTable.Connection := SpigConnection;

  MedTable := TFDQuery.Create(Application);
  MedTable.Connection := SpigConnection;

  Pro_estoqueTable := TFDQuery.Create(Application);
  Pro_estoqueTable.Connection := SpigConnection;

  DupTable := TFDQuery.Create(Application);
  DupTable.Connection := SpigConnection;

  FatTable := TFDQuery.Create(Application);
  FatTable.Connection := SpigConnection;

  ProForTable := TFDQuery.Create(Application);
  ProForTable.Connection := SpigConnection;

  SpigConnection.Connected := True;

  while GetMessage(Msg, 0, 0, 0) do
  begin
    Unicode := (Msg.hwnd = 0) or IsWindowUnicode(Msg.hwnd);
    TranslateMessage(Msg);
    if Unicode then
      DispatchMessageW(Msg)
    else
      DispatchMessageA(Msg);
  end;
end;


begin
  try
    { TODO -oUser -cConsole Main : Insert code here }
    EventHandlers := TEventHandlers.Create();
    Timer := TTimer.Create(nil);
    Timer.Enabled := False;
    Timer.Interval := 2000;
    Timer.OnTimer := EventHandlers.OnTimerTick;
    Timer.Enabled := True;

    writeln('Monitor Iniciado! (Ctrl + C para Parar).');

    MsgPump;

  except
    on E: Exception do
      writeln(E.ClassName, ': ', E.Message);
  end;

end.
