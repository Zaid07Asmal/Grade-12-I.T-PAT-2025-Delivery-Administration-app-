unit LOGin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, pngimage;

type
  TFRMsignup = class(TForm)
    Image1: TImage;
    BTNSIGNUPS: TButton;
    BTNbacks: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EDTname: TEdit;
    EDTuser: TEdit;
    EDTjob: TEdit;
    EDTpass: TEdit;
    Label5: TLabel;
    EDTemail: TEdit;
    Label6: TLabel;
    Image2: TImage;
    procedure BTNbacksClick(Sender: TObject);
    procedure BTNSIGNUPSClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMsignup: TFRMsignup;

implementation
       uses Landpage;
{$R *.dfm}

procedure TFRMsignup.BTNbacksClick(Sender: TObject);
begin
self.Close;
Landpage.FRMlandpage.Show;
end;

procedure TFRMsignup.BTNSIGNUPSClick(Sender: TObject);
var Sname,Spassword,Sjob,Susername,Semail:string;
myfile:textfile;
begin
Sname:=edtname.Text;
Spassword:=edtpass.Text;
Sjob:=EDTjob.Text;
Susername:=Edtuser.Text;
Semail:=Edtemail.Text;

assignfile(myfile,'ACCOUNTS.txt');
append(myfile);
writeln(myfile,Sname+#9+Spassword+#9+Susername+#9+Sjob+#9+Semail);
closefile(myfile);
end;

end.
