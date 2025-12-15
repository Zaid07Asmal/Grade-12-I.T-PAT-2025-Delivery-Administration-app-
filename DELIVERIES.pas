unit DELIVERIES;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, ExtCtrls, pngimage;

type
  TFRMdeliveries = class(TForm)
    IMGbaks: TImage;
    DBGrid1: TDBGrid;
    DELIVERIES: TLabel;
    EDTsearch: TEdit;
    EDTcomplete: TEdit;
    BTNsearch: TButton;
    BTNcomplete: TButton;
    BTNbackss: TButton;
    Image1: TImage;
    procedure BTNsearchClick(Sender: TObject);
    procedure BTNcompleteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMdeliveries: TFRMdeliveries;

implementation
   uses DM_Database;
{$R *.dfm}

procedure TFRMdeliveries.BTNcompleteClick(Sender: TObject);
var Scomplete:string;
begin
with Dm_Database.DataModule1 do
begin
scomplete:=edtcomplete.Text;
queryvehicle.Close;
queryvehicle.SQL.Clear;
queryvehicle.SQL.Add('Delete FROM TBLdeliveries where DeliveryID="Scomplete"');
queryvehicle.Open;
end;
end;

procedure TFRMdeliveries.BTNsearchClick(Sender: TObject);
var SSearch:string;
begin
Ssearch:=edtsearch.Text;
with Dm_Database.DataModule1 do
begin
querydelivery.Close;
querydelivery.SQL.Clear;
querydelivery.SQL.Add('Select * from TBLdeliveries Where DeliveryID like "%'+Ssearch+'"');
querydelivery.Open;
end;
end;

end.
