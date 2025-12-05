unit UFPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, ACBrBase, ACBrSocket, ACBrConsultaCPF;

type
  TFPagto = class(TForm)
    DBGrid1: TDBGrid;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPagto: TFPagto;

implementation
Uses UDM, UCart;
{$R *.dfm}

procedure TFPagto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (VK_RETURN = Key) and DBGrid1.Focused then
  begin
    Close;
  end;

end;

end.
