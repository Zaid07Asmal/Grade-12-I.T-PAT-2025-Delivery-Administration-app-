unit SIGNUP;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, pngimage,DM_Database;

type
  TFRMsignin = class(TForm)
    Image1: TImage;
    BTNsignin: TButton;
    BTNback: TButton;
    EDTpassword: TEdit;
    EDTname: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Image2: TImage;
    procedure BTNbackClick(Sender: TObject);
    procedure BTNsigninClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMsignin: TFRMsignin;

implementation
   uses landpage,ADMINhp,Workdash;
{$R *.dfm}

procedure TFRMsignin.BTNbackClick(Sender: TObject);
begin
self.Close;
landpage.FRMlandpage.Show;
end;

procedure TFRMsignin.BTNsigninClick(Sender: TObject);
var  Sname,Spassword:string;
begin

Sname:=edtname.Text;
Spassword:=edtpassword.Text;

if (Sname='') and (Spassword='') then
begin
  showmessage('Fill in all info');
end;


with Dm_database.DataModule1 do
begin
if (Adoworkers.locate('Username',Sname,[])) and (Adoworkers.locate('Password',Spassword,[])) then
begin
  self.close;
  Workdash.frmworkdash.Show;

  edtname.clear;
  edtpassword.clear;
end;

end;






if (EDTname.Text='ADMIN123') and (EDTpassword.Text='AD321') then
begin
  self.Close;
  ADMINhp.FRMadhp.Show;
end;
end;

end.
