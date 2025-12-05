unit UDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList, Vcl.Controls, Vcl.Forms,
  WinApi.Windows, Vcl.Dialogs, iniFiles, FireDAC.Phys.MySQLWrapper, UComum;

type
  TDM = class(TDataModule)
    SpigConnection: TFDConnection;
    FDQryLogin: TFDQuery;
    FDQryBuscaPro: TFDQuery;
    dsBuscaPro: TDataSource;
    FDQryBuscaProid: TFDAutoIncField;
    FDQryBuscaProean: TStringField;
    FDQryBuscaProcprod: TStringField;
    FDQryBuscaPronome: TStringField;
    FDQryBuscaProdescricao: TStringField;
    FDQryBuscaProun: TStringField;
    FDQryBuscaProqtd_emb: TFMTBCDField;
    FDQryBuscaProncm: TStringField;
    FDQryBuscaProcest: TStringField;
    FDQryBuscaProimg: TStringField;
    FDQryBuscaProsit: TStringField;
    FDQryBuscaPromlv: TBCDField;
    FDQryBuscaPromla: TBCDField;
    FDQryBuscaProcustoa: TBCDField;
    FDQryBuscaProcustov: TBCDField;
    FDQryBuscaProprecov: TBCDField;
    FDQryBuscaProprecoa: TBCDField;
    FDQryBuscaProshowpv: TBooleanField;
    FDQryBuscaProshowpa: TBooleanField;
    FDQryBuscaProid_1: TIntegerField;
    FDQryBuscaPropro_id: TIntegerField;
    FDQryBuscaProdescricao_1: TStringField;
    FDQryBuscaProper_desc: TBCDField;
    FDQryBuscaProqtd_un: TIntegerField;
    qrProEntrada: TFDQuery;
    FDQryCartItens: TFDQuery;
    updProEntrada: TFDUpdateSQL;
    FDQryBuscaProprcMAC: TStringField;
    dsCartItens: TDataSource;
    FDQryCartItenssubTotal: TCurrencyField;
    FDQryCartItensid: TFDAutoIncField;
    FDQryCartItensitem: TIntegerField;
    FDQryCartItenscart_id: TIntegerField;
    FDQryCartItenspro_id: TIntegerField;
    FDQryCartItensapr_id: TIntegerField;
    FDQryCartItensqtd: TFMTBCDField;
    FDQryCartItenspreco: TBCDField;
    ImageList1: TImageList;
    FDQryCartItensean: TStringField;
    FDQryCartItensnome: TStringField;
    FDQryCartItensun: TStringField;
    FDQryCartItensdescricao_1: TStringField;
    FDQryCartItenscprod: TStringField;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDQrySQL: TFDQuery;
    FDQryConsumidor: TFDQuery;
    dsPessoas: TDataSource;
    FDQryFPagto: TFDQuery;
    dsFPagto: TDataSource;
    dsProEntrada: TDataSource;
    FDQryFin: TFDQuery;
    dsFin: TDataSource;
    FDQryCaixa: TFDQuery;
    FDQryOpe: TFDQuery;
    dsCaixa: TDataSource;
    dsOpe: TDataSource;
    qrDocEnt: TFDQuery;
    dsDocEnt: TDataSource;
    FDMTMovXPag: TFDMemTable;
    dsMTMovXPag: TDataSource;
    FDMTMovXPagmov_id: TIntegerField;
    FDMTMovXPagpag_id: TIntegerField;
    FDMTMovXPagpag_descricao: TStringField;
    FDMTMovXPagpag_valor: TCurrencyField;
    FDQryCartItensprc_com_desco: TLongWordField;
    FDQryCartItensper_desco: TBCDField;
    FDQryCartItensvlr_desco: TBCDField;
    FDQryCartItensper_desc: TBCDField;
    FDQryCaixaid: TFDAutoIncField;
    FDQryCaixaope_id: TIntegerField;
    FDQryCaixacreatedAt: TDateField;
    FDQryCaixafundo_valor: TBCDField;
    FDQryCaixaclosedAt: TSQLTimeStampField;
    FDQryCaixahora: TTimeField;
    FDQryCaixaMain: TFDQuery;
    dsCaixaMain: TDataSource;
    dsLancaCaixa: TDataSource;
    FDQryLancaCaixa: TFDQuery;
    FDQryCupons: TFDQuery;
    dsCupons: TDataSource;
    FDQryCupomItens: TFDQuery;
    dsCupomItens: TDataSource;
    FDQryCabMov: TFDQuery;
    dsCabMov: TDataSource;
    FDQryProMov: TFDQuery;
    dsProMov: TDataSource;
    FDQryBuscaProfab_id: TIntegerField;
    FDQryBuscaPromarca: TStringField;
    FDQryCabMovid: TFDAutoIncField;
    FDQryCabMovmov_at: TDateTimeField;
    FDQryCabMovnat_mov: TStringField;
    FDQryCabMovusername: TStringField;
    FDQryCabMovforma_pag: TStringField;
    FDQryProMovean: TStringField;
    FDQryProMovcprod: TStringField;
    FDQryProMovproduto: TStringField;
    FDQryProMovmarca: TStringField;
    FDQryProMovpro_qtd: TBCDField;
    FDQryProMovpro_preco: TBCDField;
    FDQryProMovpro_vlr_desc: TBCDField;
    FDQryProMovsubtotal: TFMTBCDField;
    FDQryProMovbotao: TStringField;
    FDQryProMovpro_id: TIntegerField;
    FDQryProMovid: TFDAutoIncField;
    FDQryProMovun: TStringField;
    FDQryProMovstatus: TIntegerField;
    qrPro: TFDQuery;
    dsPro: TDataSource;
    qrFab: TFDQuery;
    dsFab: TDataSource;
    qrCat: TFDQuery;
    dsCat: TDataSource;
    updPro: TFDUpdateSQL;
    updFab: TFDUpdateSQL;
    updCat: TFDUpdateSQL;
    qrApres: TFDQuery;
    dsApres: TDataSource;
    updApres: TFDUpdateSQL;
    qrProEntradaid: TIntegerField;
    qrProEntradaidDoc: TIntegerField;
    qrProEntradacProd: TStringField;
    qrProEntradacEAN: TStringField;
    qrProEntradaxProd: TStringField;
    qrProEntradancm: TStringField;
    qrProEntradacest: TStringField;
    qrProEntradacfop: TIntegerField;
    qrProEntradauCom: TStringField;
    qrProEntradauTrib: TStringField;
    qrProEntradaqCom: TBCDField;
    qrProEntradaqTrib: TBCDField;
    qrProEntradavProd: TBCDField;
    qrProEntradavUnCom: TBCDField;
    qrProEntradacEANTrib: TStringField;
    qrProEntradavUnTrib: TBCDField;
    qrProEntradaindTot: TIntegerField;
    qrProEntradaxPed: TStringField;
    qrProEntradapcred_icms: TBCDField;
    qrProEntradavcred_icms: TBCDField;
    qrProEntradapicmsst: TBCDField;
    qrProEntradavicmsst: TBCDField;
    qrProEntradapfrete: TBCDField;
    qrProEntradavfrete: TBCDField;
    qrProEntradapipi: TBCDField;
    qrProEntradavipi: TBCDField;
    qrProEntradacusto_adic: TBCDField;
    qrProEntradaid_1: TIntegerField;
    qrProEntradaentrada_at: TDateTimeField;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    updUsers: TFDUpdateSQL;
    qryUsersid: TFDAutoIncField;
    qryUsersusername: TStringField;
    qryUserspassword: TStringField;
    qryUsersemail: TStringField;
    qryUsersprofile_id: TLongWordField;
    qrDup: TFDQuery;
    dsDup: TDataSource;
    FDQryCabMovpessoa: TStringField;
    qrFil: TFDQuery;
    dsFil: TDataSource;
    updFil: TFDUpdateSQL;
    dsProEst: TDataSource;
    qrProEst: TFDQuery;
    qrEmp: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    dsEmp: TDataSource;
    updEmp: TFDUpdateSQL;
    qrEmpnome: TStringField;
    qrEmpcnpjcpf: TStringField;
    qrProid: TFDAutoIncField;
    qrProean: TStringField;
    qrPronome: TStringField;
    qrProun: TStringField;
    qrProqtd_emb: TFMTBCDField;
    qrProsit: TStringField;
    qrProcreatedAt: TDateField;
    qrProcustov: TBCDField;
    qrProprecov: TBCDField;
    qrProMarca: TStringField;
    qrProCategoria: TStringField;
    qrPromlv: TBCDField;
    qrProcat_id: TIntegerField;
    qrProfab_id: TIntegerField;
    qrProcest: TStringField;
    qrProncm: TStringField;
    qrProdescricao: TStringField;
    qrProcprod: TStringField;
    qrLstFab: TFDQuery;
    dsLstFab: TDataSource;
    dsLstCat: TDataSource;
    qrLstCat: TFDQuery;
    qrLstRefFor: TFDQuery;
    dsLstRefFor: TDataSource;
    qrLstRefForcProd: TStringField;
    qrLstRefFornome: TStringField;
    qrProEntradabtnPreco: TStringField;
    qryPro: TFDQuery;
    qryProid: TFDAutoIncField;
    qryProean: TStringField;
    qryProcprod: TStringField;
    qryPronome: TStringField;
    qryProdescricao: TStringField;
    qryProun: TStringField;
    qryProqtd_emb: TFMTBCDField;
    qryProncm: TStringField;
    qryProcest: TStringField;
    img: TStringField;
    qryProsit: TStringField;
    qryPromlv: TBCDField;
    qryPromla: TBCDField;
    qryProcustoa: TBCDField;
    qryProcustov: TBCDField;
    qryProprecov: TBCDField;
    qryProprecoa: TBCDField;
    qryProshowpv: TBooleanField;
    qryProshowpa: TBooleanField;
    qryProfab_id: TIntegerField;
    qryProcat_id: TIntegerField;
    qryProcreatedAt: TDateField;
    qryPronome_1: TStringField;
    qryPropro_saldo: TBCDField;
    procedure FDQryCartItensCalcFields(DataSet: TDataSet);
    procedure FDQryCartItensBeforeDelete(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qryUsersAfterPost(DataSet: TDataSet);
    procedure SpigConnectionAfterConnect(Sender: TObject);
    procedure qrCatAfterPost(DataSet: TDataSet);
    procedure qrFabAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure DoDatabaseQuery(DataSet: TFDQuery; QueryString: String;
      QryUpd: Boolean = False);
  end;

var
  arqIni: TIniFile;
  DM: TDM;

implementation

Uses UMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  SpigConnection.Connected := False;
  arqIni := TIniFile.Create(ExtractFilePath(Application.ExeName) +
    'FDConnectionDefs.ini');
  SpigConnection.ConnectionDefName := 'Spig';
  SpigConnection.DriverName := arqIni.ReadString('Spig', 'DriverID', 'MySQL');
  SpigConnection.Params.Clear;
  SpigConnection.Params.Database := arqIni.ReadString('Spig',
    'Database', 'spig');
  SpigConnection.Params.Password := arqIni.ReadString('Spig', 'Password',
    'fxuchu3p.');
  SpigConnection.Params.UserName := arqIni.ReadString('Spig',
    'User_Name', 'root');
  SpigConnection.Params.DriverID := arqIni.ReadString('Spig',
    'DriverID', 'MySQL');
  SpigConnection.Params.Add('Server=' + arqIni.ReadString('Spig', 'Server',
    'spig.ddns.net'));
  SpigConnection.Params.Add('Port=' + arqIni.ReadString('Spig', 'Port',
    '3306'));
  SpigConnection.Connected := True;
  // FMain.StatusBar1.SimpleText := arqIni.ReadString('Spig','Server','spig.ddns.net')+' / '+SpigConnection.Params.UserName;
  arqIni.Free;
end;

procedure TDM.FDQryCartItensBeforeDelete(DataSet: TDataSet);
begin
  if Application.MessageBox(PChar('Remover item' + DataSet.FieldByName('nome')
    .Text + ' ?'), 'Remover item', MB_ICONWARNING + MB_YESNO) = mrNo then
  begin
    Abort
  end;
end;

procedure TDM.FDQryCartItensCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('subTotal').Value := DataSet.FieldByName('qtd').Value *
    DataSet.FieldByName('preco').Value - DataSet.FieldByName('vlr_desco').Value
end;

procedure TDM.qrCatAfterPost(DataSet: TDataSet);
begin
  qrCat.ApplyUpdates();
  qrCat.CommitUpdates;
end;

procedure TDM.qrFabAfterPost(DataSet: TDataSet);
begin
  qrFab.ApplyUpdates;
  qrFab.CommitUpdates;
end;

procedure TDM.qryUsersAfterPost(DataSet: TDataSet);
begin
  qryUsers.ApplyUpdates;
  qryUsers.CommitUpdates;
end;

procedure TDM.SpigConnectionAfterConnect(Sender: TObject);
begin
  if Assigned(FMain) then
    FMain.StatusBar1.SimpleText := 'DB: ' +
      Copy(arqIni.ReadString('Spig', 'Server', 'spig.ddns.net'), 1,
      Pos('.', arqIni.ReadString('Spig', 'Server', 'spig.ddns.net')) - 1) +
      ' | Versão: ' + IntToStr(ExtrairVersaoAplicacao);
end;

procedure TDM.DoDatabaseQuery(DataSet: TFDQuery; QueryString: String;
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
                ShowMessage('Failed to reconnect: ' + E.Message);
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
    // SpigConnection.Connected := False; // Always close the connection
  end;
end;

end.
