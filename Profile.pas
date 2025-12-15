unit Profile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, pngimage,Adminhp;

type
  TFRMprofile = class(TForm)
    IMGback: TImage;
    IMGborder: TImage;
    BTNback: TButton;
    Image1: TImage;
    Image2: TImage;
    procedure BTNbackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMprofile: TFRMprofile;

implementation

{$R *.dfm}

procedure TFRMprofile.BTNbackClick(Sender: TObject);
begin
Adminhp.FRMadhp.Show;
self.close;
end;

end.
