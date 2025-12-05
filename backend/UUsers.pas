unit UUsers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDM, UFab,
  Data.DB, Vcl.DBCtrls, Vcl.Mask, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls, ACBrBase, ACBrEnterTab, BCrypt;

type
  TFUsers = class(TFFab)
    DBEdit3: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edSenha: TEdit;
    edConfirme: TEdit;
    procedure sbPesqClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
  private
    procedure qryUsersInsertEdit(DataSet: TDataSet);
    procedure qryUsersBeforePost(DataSet: TDataSet);
    procedure dsUsersStateChange(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FUsers: TFUsers;

implementation

{$R *.dfm}

procedure TFUsers.DBEdit4Exit(Sender: TObject);
begin
  // inherited;

end;

procedure TFUsers.dsUsersStateChange(Sender: TObject);
begin
  edSenha.Enabled := (DM.qryUsers.State in [dsEdit, dsInsert]);
  edConfirme.Enabled := (DM.qryUsers.State in [dsEdit, dsInsert]);
end;

procedure TFUsers.qryUsersInsertEdit(DataSet: TDataSet);
begin
  tsFicha.Show;
  edSenha.Clear;
  edConfirme.Clear;
  edSenha.SetFocus;
end;

procedure TFUsers.qryUsersBeforePost(DataSet: TDataSet);
begin

  DM.qryUsersprofile_id.Value := 1;

  if (edSenha.Modified or edConfirme.Modified) then
  begin
    if (Length(edSenha.Text) = 0) or (Length(edConfirme.Text) = 0) then
    begin
      Application.MessageBox('Digite a Senha !', 'Senha', MB_ICONWARNING);
      edSenha.SetFocus;
      Abort;
    end;

    if (edSenha.Text <> edConfirme.Text) then
    begin
      Application.MessageBox('Senha inválida !', 'Senha', MB_ICONWARNING);
      edSenha.SetFocus;
      Abort;
    end;

    DM.qryUserspassword.Value := TBCrypt.HashPassword(edSenha.Text);

  end;
end;

procedure TFUsers.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := DM.dsUsers;
  DBNavigator1.DataSource := DM.dsUsers;
  DBEdit1.DataSource := DM.dsUsers;
  DBEdit2.DataSource := DM.dsUsers;
  DBEdit3.DataSource := DM.dsUsers;
  // DBEdit4.DataSource := DM.dsUsers;
  DM.qryUsers.AfterInsert := qryUsersInsertEdit;
  DM.qryUsers.AfterEdit := qryUsersInsertEdit;
  DM.qryUsers.BeforePost := qryUsersBeforePost;
  DM.dsUsers.OnStateChange := dsUsersStateChange;
end;

procedure TFUsers.sbPesqClick(Sender: TObject);
begin
  // inherited;
  with DM.qryUsers do
  begin
    if Active then
      Refresh
    else
      Open;
  end;
end;

end.
