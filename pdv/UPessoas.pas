unit UPessoas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TFPessoas = class(TForm)
    EdPesq: TLabeledEdit;
    Button1: TButton;
    DBGrid1: TDBGrid;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPessoas: TFPessoas;

implementation
Uses UDM, UCart;
{$R *.dfm}

procedure TFPessoas.Button1Click(Sender: TObject);
begin
  with DM.FDQryConsumidor do
  begin
    Close;
    ParamByName('busca').AsString := EdPesq.Text;
    Open;
  end;
end;

end.
