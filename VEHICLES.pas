unit VEHICLES;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, ExtCtrls, pngimage;

type
  TFRMvehicles = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    DBGrid1: TDBGrid;
    EDTsearch: TEdit;
    BTNsearch: TButton;
    BTNback: TButton;
    IMGbackks: TImage;
    procedure BTNsearchClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMvehicles: TFRMvehicles;

implementation
          uses DM_Database;
{$R *.dfm}

procedure TFRMvehicles.BTNsearchClick(Sender: TObject);
var Ssearchs: string;
begin
Ssearchs:=edtsearch.Text;
with Dm_Database.DataModule1 do
begin
queryvehicle.Close;
queryvehicle.SQL.Clear;
queryvehicle.SQL.Add('Select * from TBLvehicles Where VehicleID like "%'+Ssearchs+'"');
queryvehicle.Open;
end;
end;

end.
