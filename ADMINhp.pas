unit ADMINhp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ExtCtrls, StdCtrls, pngimage, jpeg;

type
  TFRMadhp = class(TForm)
    HOMEPAGE: TLabel;
    IMGprof: TImage;
    IMGworker: TImage;
    IMGvehicles: TImage;
    IMGdataabse: TImage;
    Image5: TImage;
    IMGbacksss: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure IMGdataabseClick(Sender: TObject);
    procedure IMGprofClick(Sender: TObject);
    procedure IMGworkerClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMadhp: TFRMadhp;

implementation
       USES ADDNEW,Databaseview,Profile;
{$R *.dfm}

procedure TFRMadhp.IMGdataabseClick(Sender: TObject);
begin
  Databaseview.FRMdatabses.SHOW;
  self.Close;
end;

procedure TFRMadhp.IMGprofClick(Sender: TObject);
begin
self.Close;
profile.FRMprofile.Show;

end;

procedure TFRMadhp.IMGworkerClick(Sender: TObject);
begin
Addnew.FRMaddnew.Show;
self.Close;
end;

end.
