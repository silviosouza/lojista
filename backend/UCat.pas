unit UCat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, ACBrBase, ACBrEnterTab;

type
  TFCat = class(TFFab)
    procedure sbPesqClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCat: TFCat;

implementation

{$R *.dfm}

procedure TFCat.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsCat;
  DBNavigator1.DataSource := DM.dsCat;
  DBEdit1.DataSource := DM.dsCat;
  DBEdit2.DataSource := DM.dsCat;
end;

procedure TFCat.sbPesqClick(Sender: TObject);
begin
  // inherited;
  DM.qrCat.Close;
  DM.qrCat.Open;
end;

end.
