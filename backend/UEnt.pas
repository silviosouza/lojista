unit UEnt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab, Data.DB, Vcl.DBCtrls,
  Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.ComCtrls, ACBrBase, ACBrEnterTab, UComum;

type
  TFEnt = class(TFFab)
    tsPro: TTabSheet;
    DBNavigator2: TDBNavigator;
    DBGrid2: TDBGrid;
    tsDup: TTabSheet;
    DBNavigator3: TDBNavigator;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    DBGrid3: TDBGrid;
    rgCampoDeBusca: TRadioGroup;
    procedure sbPesqClick(Sender: TObject);
    procedure tsProShow(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tsListaShow(Sender: TObject);
    procedure tsDupShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgCampoDeBuscaClick(Sender: TObject);
    procedure rgIniOuQqParteClick(Sender: TObject);
  private
    procedure ButtonClick(Sender: TObject);
    procedure qrDocEntAfterOpen(DataSet: TDataSet);
    procedure qrProEntradaAfterOpen(DataSet: TDataSet);
    procedure qrDupAfterOpen(DataSet: TDataSet);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FEnt: TFEnt;

implementation

{$R *.dfm}

Uses UPrecificar, UPes;

procedure TFEnt.DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  Button: TSpeedButton;
  ButtonWidth: Integer;
  ButtonHeight: Integer;
  ButtonLeft: Integer;
  ButtonTop: Integer;
begin
  // Ajustar para que o botão não apareça na linha de cabeçalho
  if gdFixed in State then
    Exit;

  // Definir tamanho e posição do botão
  ButtonWidth := 20;
  ButtonHeight := Rect.Bottom - Rect.Top;
  ButtonLeft := Rect.Right - ButtonWidth - 2; // 2 pixels de margem
  ButtonTop := Rect.Top + ((Rect.Bottom - Rect.Top - ButtonHeight) div 2);

  // Criar o TSpeedButton
  if Column.FieldName = 'btnPreco' then // Substitua 'NomeCampoComBotao' pelo nome do campo desejado
  begin
    Button := TSpeedButton.Create(Self);
    try
      Button.Parent := DBGrid2;
      Button.Width := ButtonWidth;
      Button.Height := ButtonHeight;
      Button.Left := ButtonLeft;
      Button.Top := ButtonTop;
      Button.Caption := '...'; // Ou defina uma imagem com Button.Glyph
      Button.OnClick := ButtonClick; // Associa o evento de clique
      Button.Tag := DataCol; // Armazena a coluna no Tag para uso no evento de clique
      Button.Hint := 'Clique para mais detalhes'; // Opcional: adiciona um tooltip
      Button.ShowHint := True;

      // Desenha o botão e o torna visível
      Button.Visible := True;

      // Ajusta o retângulo para que o botão não interfira no desenho da célula
//      Rect(Rect.Left, Rect.Top, ButtonLeft - 2, Rect.Bottom); // Remove o espaço onde o botão foi desenhado
    finally
      // Certifique-se de liberar o botão quando ele não for mais necessário (ex: na troca de linha)
    end;
  end;

end;

procedure TFEnt.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if FPrecificar = nil then
      TFPrecificar.Create(Application).ShowModal;
  end;
end;

procedure TFEnt.ButtonClick(Sender: TObject);
var
  Row: Integer;
  Button: TSpeedButton;
begin
  Button := Sender as TSpeedButton;
  Row := DBGrid2.DataSource.DataSet.RecNo; // Ou use DBGrid1.Row
  if FPrecificar = nil then
    Application.CreateForm(TFPrecificar,FPrecificar);
  FPrecificar.Show;
//  ShowMessage(Format('Botão clicado na linha %d, coluna %d', [Row, Button.Tag]));
  // Aqui você pode adicionar a lógica desejada para o botão clicado,
  // usando o Row e o Button.Tag para identificar a linha e a coluna.
end;

procedure TFEnt.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsDocEnt;
  DBNavigator1.DataSource := DM.dsDocEnt;
  DBEdit1.DataSource := DM.dsDocEnt;
  DBEdit2.DataSource := DM.dsDocEnt;
  DBEdit3.DataSource := DM.dsDocEnt;
  DBEdit4.DataSource := DM.dsDocEnt;
  DBEdit5.DataSource := DM.dsDocEnt;
  DBEdit6.DataSource := DM.dsDocEnt;
  DBGrid2.DataSource := DM.dsProEntrada;
  DBGrid3.DataSource := DM.dsDup;
  DBNavigator2.DataSource := DM.dsProEntrada;
  DBNavigator3.DataSource := DM.dsDup;
  DM.qrDocEnt.AfterOpen := qrDocEntAfterOpen;
  DM.qrProEntrada.AfterOpen := qrProEntradaAfterOpen;
  DM.qrDup.AfterOpen := qrDupAfterOpen;
end;

procedure TFEnt.FormShow(Sender: TObject);
begin
  // inherited;
  PageControl3.ActivePage := ts1;
  PageControl1.ActivePage := tsLista;
end;

procedure TFEnt.PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  AllowChange := False;
end;

procedure TFEnt.rgCampoDeBuscaClick(Sender: TObject);
begin
  EdPesq.SetFocus;
end;

procedure TFEnt.rgIniOuQqParteClick(Sender: TObject);
begin
  EdPesq.SetFocus;
end;

procedure TFEnt.sbPesqClick(Sender: TObject);
var
  qry: String;
begin
  // inherited;
  qry := 'SELECT pe.nome, de.* FROM doc_entrada de' +
      ' INNER JOIN pessoas pe ON pe.id = de.pes_id WHERE 1 = 1 ';
  if EdPesq.Text <> '' then
  begin
    case rgCampoDeBusca.ItemIndex of
      0: begin                                                    // Fornecedor
        if EdPesq.Text[1] in ['0'..'9'] then
          qry := qry + 'AND pe.id = ' + EdPesq.Text
        else
          qry := qry + 'AND pe.nome like "%' + EdPesq.Text + '%"';
      end;

      1: qry := qry + 'AND de.numero = ' + EdPesq.Text;           // # NF

      2: qry := qry + 'AND de.doc_transp = ' + EdPesq.Text;       // # CNPJ Transportador

      3: qry := qry + 'AND de.chave = ' + EdPesq.Text;            // # Chave NF-e

    end;

  end;

  qry := qry + ' ORDER BY entrada_at DESC ';

  DM.DoDatabaseQuery(DM.qrDocEnt, qry);

  EdPesq.Clear;
  EdPesq.SetFocus;
end;

procedure TFEnt.tsDupShow(Sender: TObject);
begin
  // inherited;
  if DM.qrDocEnt.RecordCount > 0 then
  begin
    with DM, qrDup do
    begin
      Close;
      ParamByName('idDoc').AsInteger := DM.qrDocEnt.FieldValues['id'];
      Open;
    end;
  end;
end;

procedure TFEnt.tsListaShow(Sender: TObject);
begin
  // inherited;
  edPesq.SetFocus;
end;

procedure TFEnt.tsProShow(Sender: TObject);
var
  qry : String;
begin
  // inherited;
  DBGrid2.Width := tsPro.Width - 10;
  if DM.qrDocEnt.RecordCount > 0 then
  begin
      qry := 'SELECT pe.*, de.id, de.entrada_at FROM pro_entrada pe ' +
        'INNER JOIN doc_entrada de ON de.id = pe.idDoc ' +
        'WHERE de.id = ' + IntToStr(DM.qrDocEnt.FieldValues['id']) +
        ' ORDER BY pe.cprod, de.entrada_at DESC ';
//      ParamByName('idDoc').AsInteger := DM.qrDocEnt.FieldValues['id'];
      DM.DoDatabaseQuery(DM.qrProEntrada, qry);
//      DM.DoDatabaseQuery(DM.FDQrySQL, qry);

  end;
end;

procedure TFEnt.qrDocEntAfterOpen(DataSet: TDataSet);
begin
  DataSet.DisableControls;
  AjustarColunas(DBGrid1, FEnt);
  DataSet.EnableControls;
  DataSet.First;
end;

procedure TFEnt.qrProEntradaAfterOpen(DataSet: TDataSet);
begin
  DBGrid2.DataSource.DataSet.DisableControls;
  AjustarColunas(DBGrid2, FEnt);
  DBGrid2.DataSource.DataSet.EnableControls;
  DBGrid2.DataSource.DataSet.First;
end;

procedure TFEnt.qrDupAfterOpen(DataSet: TDataSet);
begin
  DBGrid3.DataSource.DataSet.DisableControls;
  AjustarColunas(DBGrid3, FEnt);
  DBGrid3.DataSource.DataSet.EnableControls;
  DBGrid3.DataSource.DataSet.First;
end;

end.
