unit UOrc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Comp.Client, Vcl.DBCtrls;

type
  TFOrc = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    condPag: TTabSheet;
    Itens: TTabSheet;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    lePesq: TLabeledEdit;
    btnPesq: TButton;
    Panel2: TPanel;
    DBGrid2: TDBGrid;
    rgTipoSaida: TRadioGroup;
    DBNavigator1: TDBNavigator;
    DBGrid3: TDBGrid;
    procedure btnPesqClick(Sender: TObject);
    procedure ItensShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure GetItens;
    procedure GetFPag;
    procedure DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure lePesqKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure condPagShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FOrc: TFOrc;

implementation

{$R *.dfm}

uses UDM;

procedure TFOrc.btnPesqClick(Sender: TObject);
var
  qry, where: String;
begin
  with DM do
  begin

    qry := '';
    where := '';
    // tabela := TFDQuery.Create(Self);
    // dsNome := nil;

    case rgTipoSaida.ItemIndex of
      0:
        begin
          FOrc.DBGrid1.DataSource := dsCabMov;
          DBNavigator1.DataSource := dsCabMov;
          qry := 'SELECT cm.id, cm.mov_at, nm.nome as nat_mov, u.username, ' +
            'p.nome as pessoa FROM cab_mov cm ' +
            'INNER JOIN nat_mov nm ON nm.id = cm.nat_mov ' +
            'INNER JOIN users u ON u.id = cm.user_id ' +
            'LEFT JOIN pessoas p ON p.id = cm.pes_id ' +
            'WHERE 1=1 AND cm.nat_mov = 2 ';

          if Length(lePesq.Text) > 0 then
          begin
            if CharInSet(lePesq.Text[1], ['0' .. '9']) then
              where := ' AND cm.id = ' + lePesq.Text;
          end;

          if where <> '' then
            qry := qry + where;
          if lePesq.Text = '' then
            qry := qry + ' ORDER BY mov_at DESC';
          DoDatabaseQuery(FDQryCabMov, qry);
        end;
      1:
        begin
          FOrc.DBGrid1.DataSource := dsCupons;
          DBNavigator1.DataSource := dsCupons;
          qry := 'SELECT * FROM carrinho WHERE 1=1 ';

          if Length(lePesq.Text) > 0 then
          begin
            if CharInSet(lePesq.Text[1], ['0' .. '9']) then
              where := ' AND id = ' + lePesq.Text;
          end;

          if where <> '' then
            qry := qry + where;
          if lePesq.Text = '' then
            qry := qry + ' ORDER BY createdAt DESC';
          DoDatabaseQuery(FDQryCupons, qry);
        end;

      2:
        begin
          FOrc.DBGrid1.DataSource := dsCabMov;
          DBNavigator1.DataSource := dsCabMov;
          qry := 'SELECT cm.id, cm.mov_at, nm.nome as nat_mov, u.username, ' +
            'p.nome as pessoa FROM cab_mov cm ' +
            'INNER JOIN nat_mov nm ON nm.id = cm.nat_mov ' +
            'INNER JOIN users u ON u.id = cm.user_id ' +
            'INNER JOIN pessoas p ON p.id = cm.pes_id ' +
            'WHERE 1=1 AND cm.nat_mov = 7 ';

          if Length(lePesq.Text) > 0 then
          begin
            if CharInSet(lePesq.Text[1], ['0' .. '9']) then
              where := ' AND cm.id = ' + lePesq.Text;
          end;

          if where <> '' then
            qry := qry + where;
          if lePesq.Text = '' then
            qry := qry + ' ORDER BY mov_at DESC';
          DoDatabaseQuery(FDQryCabMov, qry);
        end;
      3:
        begin
          FOrc.DBGrid1.DataSource := dsCabMov;
          DBNavigator1.DataSource := dsCabMov;
          qry := 'SELECT cm.id, cm.mov_at, nm.nome as nat_mov, u.username, ' +
            'p.nome as pessoa FROM cab_mov cm ' +
            'INNER JOIN nat_mov nm ON nm.id = cm.nat_mov ' +
            'INNER JOIN users u ON u.id = cm.user_id ' +
            'INNER JOIN pessoas p ON p.id = cm.pes_id ' +
            'INNER JOIN pag_mov_cxa pmc ON pmc.mov_id = cm.id ' +
            'WHERE 1=1 AND pmc.pag_id = 5';

          if Length(lePesq.Text) > 0 then
          begin
            if CharInSet(lePesq.Text[1], ['0' .. '9']) then
              where := ' AND cm.id = ' + lePesq.Text;
          end;

          if where <> '' then
            qry := qry + where;
          if lePesq.Text = '' then
            qry := qry + ' ORDER BY mov_at DESC';
          DoDatabaseQuery(FDQryCabMov, qry);
        end;
    end;

    DBGrid1.SetFocus;
  end;
end;

procedure TFOrc.condPagShow(Sender: TObject);
begin
  GetFPag
end;

procedure TFOrc.DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
begin
  GetItens;
  GetFPag;
end;

procedure TFOrc.FormCreate(Sender: TObject);
begin
  PageControl1.ActivePage := TabSheet1;
end;

procedure TFOrc.ItensShow(Sender: TObject);
begin
  GetItens;
  DBGrid2.SetFocus;
end;

procedure TFOrc.lePesqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_RETURN = Key then
  begin
    BtnPesq.Click;
    lePesq.Clear;
  end;
end;

procedure TFOrc.GetItens;
var
  qry, where: String;
begin
  with DM do
  begin

    qry := '';
    where := '';

    if rgTipoSaida.ItemIndex in [0,2,3] then
    begin
      FOrc.DBGrid2.DataSource := dsProMov;
      qry := 'SELECT pm.id, pm.pro_id, p.ean, p.cprod, p.nome produto, '
      +' f.nome marca, pm.pro_qtd, pm.pro_preco, pm.pro_vlr_desc, '
      +' pm.pro_qtd * pm.pro_preco - pm.pro_vlr_desc as subtotal, '
      +' p.un, pm.status, pm.item, pm.apr_id FROM pro_mov pm '
      +' INNER JOIN produtos p ON p.id = pm.pro_id '
      +' INNER JOIN fabricantes f ON f.id = p.fab_id '
      +' WHERE 1=1 AND pm.mov_id = ' + DM.FDQryCabMovID.AsString
      +' ORDER BY pm.id';
      DoDatabaseQuery(FDQryProMov, qry);
    end
    else if rgTipoSaida.ItemIndex = 1 then
    begin
      FOrc.DBGrid2.DataSource := dsCupomItens;
      qry := 'SELECT * FROM carrinho_itens ci ' +
        'INNER JOIN produtos p ON p.id = ci.pro_id ' +
        'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id WHERE 1=1 ' +
        ' AND ci.cart_id = ' + FDQryCupons.FieldByName('id').AsString +
        ' ORDER BY ci.item';
      DoDatabaseQuery(FDQryCupomItens, qry);
    end;


    {
    case rgTipoSaida.ItemIndex of
      0:
        begin
          FOrc.DBGrid2.DataSource := dsProMov;
          qry := 'SELECT pm.id, pm.pro_id, p.ean, p.cprod, p.nome produto, '
          +' f.nome marca, pm.pro_qtd, pm.pro_preco, pm.pro_vlr_desc, '
          +' pm.pro_qtd * pm.pro_preco - pm.pro_vlr_desc as subtotal, '
          +' p.un, pm.status, pm.item, pm.apr_id FROM pro_mov pm '
          +' INNER JOIN produtos p ON p.id = pm.pro_id '
          +' INNER JOIN fabricantes f ON f.id = p.fab_id '
          +' WHERE 1=1 AND pm.mov_id = ' + DM.FDQryCabMovID.AsString
          +' ORDER BY pm.id';
          DoDatabaseQuery(FDQryProMov, qry);
        end;
      1:
        begin
          FOrc.DBGrid2.DataSource := dsCupomItens;
          qry := 'SELECT * FROM carrinho_itens ci ' +
            'INNER JOIN produtos p ON p.id = ci.pro_id ' +
            'LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id WHERE 1=1 ' +
            ' AND ci.cart_id = ' + FDQryCupons.FieldByName('id').AsString +
            ' ORDER BY ci.item';
          DoDatabaseQuery(FDQryCupomItens, qry);
        end;
      2:
        begin
          FOrc.DBGrid2.DataSource := dsProMov;
          qry := 'SELECT pm.id, pm.pro_id, p.ean, p.cprod, p.nome produto, '
          +' f.nome marca, pm.pro_qtd, pm.pro_preco, pm.pro_vlr_desc, '
          +' pm.pro_qtd * pm.pro_preco - pm.pro_vlr_desc as subtotal, '
          +' p.un, pm.status, pm.item, pm.apr_id FROM pro_mov pm '
          +' INNER JOIN produtos p ON p.id = pm.pro_id '
          +' INNER JOIN fabricantes f ON f.id = p.fab_id '
          +' WHERE 1=1 AND pm.mov_id = ' + DM.FDQryCabMovID.AsString
          +' ORDER BY pm.id';
          DoDatabaseQuery(FDQryProMov, qry);
        end;
    end;
    }
  end;
end;

procedure TFOrc.GetFPag;
var
  qry, where: String;
begin
  with DM do
  begin

    qry := '';
    where := '';

    FOrc.DBGrid3.DataSource := nil;

    if rgTipoSaida.ItemIndex in [0,3] then
        begin
          FOrc.DBGrid3.DataSource := dsPagMovCxa;
          qry :=  'SELECT * FROM pag_mov_cxa pmc '
            + 'INNER JOIN pag_forma pf ON pf.id = pmc.pag_id '
            + 'WHERE pmc.mov_id = ' + DM.FDQryCabMovID.AsString
          +' ORDER BY pmc.id';
          DoDatabaseQuery(qryPagMovCxa, qry);
        end;
    end;

end;

end.
