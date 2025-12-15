unit LANDPAGE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, ExtCtrls;

type
  TFRMlandpage = class(TForm)
    IMGbackgrnd: TImage;
    Imgsignin: TImage;
    IMGlogin: TImage;
    procedure IMGloginClick(Sender: TObject);
    procedure ImgsigninClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMlandpage: TFRMlandpage;

implementation
    uses LOGin,SIGNUP;
{$R *.dfm}

procedure TFRMlandpage.IMGloginClick(Sender: TObject);
begin
//self.Close;
SIGNUP.FRMsignin.Show;
end;

procedure TFRMlandpage.ImgsigninClick(Sender: TObject);
begin

LOGin.FRMsignup.Show;
 //self.Close;
end;

end.
