unit Tperson;

interface
   uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, ExtCtrls;

type
Tworker  = class(TObject)
  private
    { Private declarations }
Fname:string;
Fusername:string;
Fjob:string;
Fpass:string;
Femail:string;
Fid:string;
  public
    { Public declarations }
    Constructor Create(Sname,Susername,Sjob,Spass,Semail,Sid:string);
    Function Getname:string;
    Function Getusername:string;
    Function Getpassword:string;
    Function Getemail:string;
    Function Getid:string;
    Function Tostring:string;
    Function Getjob:string;
  end;
implementation

{ Tworker }

constructor Tworker.Create(Sname, Susername, Sjob, Spass, Semail, Sid: string);
begin
Fname:=Sname;
Fusername:=Susername;
Fjob:=Sjob;
Fpass:=Spass;
Femail:=Semail;
Fid:=Sid;
end;

function Tworker.Getemail: string;
begin
Result:= Femail;
end;

function Tworker.Getid: string;
begin
Result:=Fid;
end;

function Tworker.Getjob: string;
begin
result:=Fjob;
end;

function Tworker.Getname: string;
begin
Result:=Fname;
end;

function Tworker.Getpassword: string;
begin
Result:=Fpass;
end;

function Tworker.Getusername: string;
begin
Result:= Fusername;
end;

function Tworker.Tostring: string;
begin
Result:= 'NAME: '+Fname+#13+'USERNAME: '+Fusername+#13+'JOB: '+Fjob+#13+'EMAIL: '+Femail+#13+'PASSWORD: '+Fpass+#13+'ID: '+Fid;
end;

end.
