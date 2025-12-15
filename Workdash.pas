unit Workdash;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, pngimage;

type
  Tfrmworkdash = class(TForm)
    Image1: TImage;
    DASHBOARD: TLabel;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    IMGdash: TImage;
    procedure Image2Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmworkdash: Tfrmworkdash;

implementation
 USES DELIVERIES,DRIVERS,VEHICLES,Profile;
{$R *.dfm}

procedure Tfrmworkdash.Image2Click(Sender: TObject);
begin
self.Close;
Deliveries.FRMdeliveries.Show;
end;

procedure Tfrmworkdash.Image3Click(Sender: TObject);
begin
self.Close;
DRIVERS.FRMdrivers.Show;
end;

procedure Tfrmworkdash.Image4Click(Sender: TObject);
begin
SELF.Close;
Profile.FRMprofile.show;
end;

procedure Tfrmworkdash.Image5Click(Sender: TObject);
begin
self.Close;
VEHICLES.FRMvehicles.Show;
end;

end.
