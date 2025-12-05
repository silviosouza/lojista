unit UDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList, Vcl.Controls, Vcl.Forms,
  WinApi.Windows, Vcl.Dialogs, iniFiles,
  FireDAC.Phys.MySQLWrapper, DataSet.Serialize, Datasnap.DBClient, Vcl.StdCtrls;

type
  TDM = class(TDataModule)
    SpigConnection: TFDConnection;
    FDQryLogin: TFDQuery;
    FDQryBuscaPro: TFDQuery;
    dsBuscaPro: TDataSource;
    FDQryBuscaProid: TFDAutoIncField;
    FDQryBuscaProean: TStringField;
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
    FDQryCart: TFDQuery;
    FDQryCartItens: TFDQuery;
    FDUpdCart: TFDUpdateSQL;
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
    dsCart: TDataSource;
    FDQryFin: TFDQuery;
    dsFin: TDataSource;
    FDQryCaixa: TFDQuery;
    FDQryOpe: TFDQuery;
    dsCaixa: TDataSource;
    dsOpe: TDataSource;
    qryPagMovCxa: TFDQuery;
    dsPagMovCxa: TDataSource;
    FDMTMovXPag: TFDMemTable;
    dsMTMovXPag: TDataSource;
    FDMTMovXPagmov_id: TIntegerField;
    FDMTMovXPagpag_id: TIntegerField;
    FDMTMovXPagpag_descricao: TStringField;
    FDMTMovXPagpag_valor: TCurrencyField;
    FDQryCartItensper_desco: TBCDField;
    FDQryCartItensvlr_desco: TBCDField;
    FDQryCartItensper_desc: TBCDField;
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
    FDMTMovXPagtroco: TCurrencyField;
    FDQryCartItensprc_com_desco: TBooleanField;
    FDQryProMovitem: TIntegerField;
    qrConfig: TFDQuery;
    FDQryCartItensqtd_un: TIntegerField;
    qrNatMov: TFDQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    FMTBCDField1: TFMTBCDField;
    StringField5: TStringField;
    IntegerField1: TIntegerField;
    FDAutoIncField1: TFDAutoIncField;
    StringField6: TStringField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    DataSource1: TDataSource;
    updLancaCaixa: TFDUpdateSQL;
    DataSource2: TDataSource;
    cdsProdutos: TFDMemTable;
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
    FDQryCabMovpessoa: TStringField;
    FDQryCupomItensid: TFDAutoIncField;
    FDQryCupomItensitem: TIntegerField;
    FDQryCupomItenscart_id: TIntegerField;
    FDQryCupomItenspro_id: TIntegerField;
    FDQryCupomItensapr_id: TIntegerField;
    FDQryCupomItensqtd: TFMTBCDField;
    FDQryCupomItenspreco: TBCDField;
    FDQryCupomItensper_desco: TBCDField;
    FDQryCupomItensvlr_desco: TBCDField;
    FDQryCupomItensprc_com_desco: TBooleanField;
    FDQryCupomItensid_1: TIntegerField;
    FDQryCupomItensean: TStringField;
    FDQryCupomItenscprod: TStringField;
    FDQryCupomItensnome: TStringField;
    FDQryCupomItensdescricao: TStringField;
    FDQryCupomItensun: TStringField;
    FDQryCupomItensqtd_emb: TFMTBCDField;
    FDQryCupomItensncm: TStringField;
    FDQryCupomItenscest: TStringField;
    FDQryCupomItensimg: TStringField;
    FDQryCupomItenssit: TStringField;
    FDQryCupomItensmlv: TBCDField;
    FDQryCupomItensmla: TBCDField;
    FDQryCupomItenscustoa: TBCDField;
    FDQryCupomItenscustov: TBCDField;
    FDQryCupomItensprecov: TBCDField;
    FDQryCupomItensprecoa: TBCDField;
    FDQryCupomItensshowpv: TBooleanField;
    FDQryCupomItensshowpa: TBooleanField;
    FDQryCupomItensfab_id: TIntegerField;
    FDQryCupomItenscat_id: TIntegerField;
    FDQryCupomItenscreatedAt: TDateField;
    FDQryCupomItensid_2: TIntegerField;
    FDQryCupomItenspro_id_1: TIntegerField;
    FDQryCupomItensdescricao_1: TStringField;
    FDQryCupomItensper_desc: TBCDField;
    FDQryCupomItensqtd_un: TIntegerField;
    FDQryProMovapr_id: TIntegerField;
    FDQryCartItensacrescimo: TBCDField;
    FDMTMovXPagcred: TStringField;
    qrFil: TFDQuery;
    FDQryCaixaid: TFDAutoIncField;
    FDQryCaixaope_id: TIntegerField;
    FDQryCaixacreatedAt: TDateField;
    FDQryCaixacreatedHr: TTimeField;
    FDQryCaixavlr_fundo: TBCDField;
    FDQryCaixausername: TStringField;
    qryFab: TFDQuery;
    dsFab: TDataSource;
    dsPro: TDataSource;
    qryPronome_1: TStringField;
    qryPropro_saldo: TBCDField;
    procedure FDQryCartItensCalcFields(DataSet: TDataSet);
    procedure FDQryCartItensBeforeDelete(DataSet: TDataSet);
    procedure FDQryCartItensAfterDelete(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure FDQryCaixaBeforePost(DataSet: TDataSet);
    procedure FDMTMovXPagAfterEdit(DataSet: TDataSet);
    procedure dsMTMovXPagStateChange(Sender: TObject);
    procedure FDMTMovXPagAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure SpigConnectionAfterConnect(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    arqIni: TIniFile;
    procedure DoDatabaseQuery(DataSet: TFDQuery; QueryString: String;
      QryUpd: Boolean = False);
  end;

var
  DM: TDM;

implementation

Uses UQtd, UCaixa, UPrincipal, UComum;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  arqIni := TIniFile.Create(ExtractFilePath(Application.ExeName) +
    'FDConnectionDefs.ini');
  SpigConnection.ConnectionDefName := 'Spig';
  SpigConnection.DriverName := arqIni.ReadString('Spig', 'DriverID', 'MySQL');
  SpigConnection.Params.Clear;
  SpigConnection.Params.Database := arqIni.ReadString('Spig',
    'Database', 'spig');
  SpigConnection.Params.Password := arqIni.ReadString('Spig', 'Password',
    'fxuchu3p');
  SpigConnection.Params.UserName := arqIni.ReadString('Spig',
    'User_Name', 'root');
  SpigConnection.Params.DriverID := arqIni.ReadString('Spig',
    'DriverID', 'MySQL');
  SpigConnection.Params.Add('Server=' + arqIni.ReadString('Spig', 'Server',
    'spig.ddns.net'));
  SpigConnection.Params.Add('Port=' + arqIni.ReadString('Spig', 'Port',
    '3306'));
  SpigConnection.Connected := True;
  arqIni.Free;

end;

procedure TDM.FDMTMovXPagAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
//  showmessage('AfterApplyUpdates');

end;

procedure TDM.FDMTMovXPagAfterEdit(DataSet: TDataSet);
begin
//  showmessage('After Edit');
end;

procedure TDM.FDQryCaixaBeforePost(DataSet: TDataSet);
begin
  if not(FCaixa = nil) then
  begin
    if FDQryCaixa.State in [dsInsert, dsEdit] then

  end;

end;

procedure TDM.FDQryCartItensAfterDelete(DataSet: TDataSet);
var
  item: Integer;
begin
  item := 0;
  with DataSet do
  begin
    DisableControls;
    First;
    while not Eof do
    begin
      Edit;
      Inc(item);
      FieldByName('item').Value := item;
      Post;
      Next;
    end;
    FQtd.item := item;
    EnableControls;
  end;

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
    DataSet.FieldByName('preco').Value + DataSet.FieldByName('acrescimo').Value
    - DataSet.FieldByName('vlr_desco').Value
end;

procedure TDM.SpigConnectionAfterConnect(Sender: TObject);
begin
  if Assigned(FPrincipal) then
    FPrincipal.StatusBar1.SimpleText := 'DB: ' +
      Copy( arqIni.ReadString('Spig','Server','spig.ddns.net'), 1,
      Pos('.',arqIni.ReadString('Spig','Server','spig.ddns.net'))-1) +
      ' | Versão: ' + IntToStr(ExtrairVersaoAplicacao);;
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
//    SpigConnection.Connected := False; // Always close the connection
  end;
end;
procedure TDM.dsMTMovXPagStateChange(Sender: TObject);
begin
//  showmessage('OnStateChange');

end;

end.
