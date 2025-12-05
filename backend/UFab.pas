unit UFab;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,
  Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, UDM, ACBrBase, ACBrEnterTab;

type
  TFFab = class(TForm)
    PageControl3: TPageControl;
    ts1: TTabSheet;
    PageControl1: TPageControl;
    tsLista: TTabSheet;
    Panel1: TPanel;
    sbPesq: TSpeedButton;
    edPesq: TLabeledEdit;
    rgIniOuQqParte: TRadioGroup;
    DBGrid1: TDBGrid;
    tsFicha: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Panel2: TPanel;
    DBNavigator1: TDBNavigator;
    ACBrEnterTab1: TACBrEnterTab;
    procedure sbPesqClick(Sender: TObject);
    procedure DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure tsFichaShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure edPesqKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFab: TFFab;

implementation

{$R *.dfm}

procedure TFFab.DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
begin
  if Button in [nbInsert, nbEdit] then
    tsFicha.Show
end;

procedure TFFab.edPesqKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    sbPesq.Click
end;

procedure TFFab.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsFab;
  DBNavigator1.DataSource := DM.dsFab;
  DBEdit1.DataSource := DM.dsFab;
  DBEdit2.DataSource := DM.dsFab;
end;

procedure TFFab.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    if edPesq.Focused then
      sbPesq.Click;
end;

procedure TFFab.sbPesqClick(Sender: TObject);
var
  ehNumero: Integer;
  qry: String;
begin
    qry := 'SELECT * FROM fabricantes WHERE 1=1 ';

    if not(edPesq.Text = '') then
    begin
      if not TryStrToInt(edPesq.Text, ehNumero) then
      begin
        case rgIniOuQqParte.ItemIndex of
          0:
            qry := qry + ' AND nome LIKE "%' + edPesq.Text + '%"';
          1:
            qry := qry + ' AND nome LIKE "' + edPesq.Text + '%"';
        end;
      end
      else
        qry := qry + ' AND id = ' + edPesq.Text;
    end;
    qry := qry + ' ORDER BY nome';
    DM.DoDatabaseQuery(DM.qrFab, qry);
  edPesq.Clear;
end;

procedure TFFab.tsFichaShow(Sender: TObject);
begin
  DBEdit2.SetFocus
end;

end.
