unit ADDNEW;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Grids, DBGrids, pngimage,math, Tperson,DM_Database;

type
  TFRMaddnew = class(TForm)
    DBGridworkers: TDBGrid;
    Image1: TImage;
    EDTname: TEdit;
    EDTpass: TEdit;
    EDTuser: TEdit;
    EDTjob: TEdit;
    edtid: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    BTNback: TButton;
    BTNadd: TButton;
    BTNgenid: TButton;
    Label6: TLabel;
    EDTemail: TEdit;
    IMGback: TImage;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure BTNaddClick(Sender: TObject);
    procedure BTNgenidClick(Sender: TObject);
  private
    { Private declarations }
  public
  var Sname,Susername,Sjob,Spass,Semail:string;  { Public declarations }
  Sid:string;
  end;

var
  FRMaddnew: TFRMaddnew;
                OBJworker:Tworker;
implementation

{$R *.dfm}

procedure TFRMaddnew.BTNaddClick(Sender: TObject);
begin
with DM_database.DataModule1 do
begin
Adoworkers.First;
Adoworkers.Append;
Adoworkers['DriverID']:= OBJworker.Getid;
Adoworkers['Name']:= OBJworker.Getname;
Adoworkers['Username']:= OBJworker.Getusername;
Adoworkers['Job']:= OBJworker.Getjob;
Adoworkers['Email']:=OBJworker.Getemail;
Adoworkers['Password']:= OBJworker.Getpassword;
Adoworkers.Post;
end;
end;

procedure TFRMaddnew.BTNgenidClick(Sender: TObject);
begin
SID:=Inttostr(Randomrange(1000,9999))+'$';
end;

procedure TFRMaddnew.Button1Click(Sender: TObject);

begin
Sname:= EDTname.Text;
Susername:=EDTuser.Text;
Sjob:=EDTjob.Text;

Spass:=edtpass.Text;
Semail:=edtemail.Text;

OBJworker:=Tworker.Create(Sname, Susername, Sjob, Spass, Semail, Sid);
showmessage('Worker Created');


end;

end.
