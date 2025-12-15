unit DAtabaseview;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DBCtrls, Grids, DBGrids, pngimage;

type
  TFRMdatabses = class(TForm)
    BTNback: TButton;
    IMGbackback: TImage;
    PNLback: TPanel;
    DBgriddata: TDBGrid;
    DATABASE: TRadioGroup;
    SHOW: TButton;
    BTNworkasc: TButton;
    BTNworkdesc: TButton;
    BTNdelivincomp: TButton;
    BTNdelivcomp: TButton;
    BTNlatestserv: TButton;
    BTNavgprice: TButton;
    EDTsearch: TEdit;
    BTNsearch: TButton;
    procedure BTNbackClick(Sender: TObject);
    procedure SHOWClick(Sender: TObject);
    procedure BTNsearchClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMdatabses: TFRMdatabses;

implementation
    uses DM_Database,ADMINhp;
{$R *.dfm}

procedure TFRMdatabses.BTNbackClick(Sender: TObject);
begin
self.Close;
ADMINhp.FRMadhp.Show;
end;

procedure TFRMdatabses.BTNsearchClick(Sender: TObject);
var ssearch:string;
begin
with dm_database.DataModule1 do
begin
ssearch:=edtsearch.Text;
if DATABASE.Items[DATABASE.ItemIndex]='WORKERS' then
  BEGIN
queryworker.Close;
queryworker.SQL.Clear;
queryworker.SQL.Add('Select * from TBLworkers Where Name like "%'+Ssearch+'"');
queryworker.Open;
  END;


if DATABASE.Items[DATABASE.ItemIndex]='DELIVERIES' then
  BEGIN
querydelivery.Close;
querydelivery.SQL.Clear;
querydelivery.SQL.Add('Select * from TBLdeliveries Where DeliveryID like "%'+Ssearch+'"');
querydelivery.Open;
  END;



  if DATABASE.Items[DATABASE.ItemIndex]='VEHICLES' then
  BEGIN
queryvehicle.Close;
queryvehicle.SQL.Clear;
queryvehicle.SQL.Add('Select * from TBLvehicles Where VehicleID like "%'+Ssearch+'"');
queryvehicle.Open;
  END;


end;
end;

procedure TFRMdatabses.SHOWClick(Sender: TObject);
begin
with dm_database.DataModule1 do
begin
  if DATABASE.Items[DATABASE.ItemIndex]='WORKERS' then
  BEGIN
    DBgriddata.DataSource:=Datamodule1.dsworkers;
  END;

begin
  if DATABASE.Items[DATABASE.ItemIndex]='DELIVERIES' then
  BEGIN
    DBgriddata.DataSource:=Datamodule1.DSdelivery;
  END;
end;

begin
  if DATABASE.Items[DATABASE.ItemIndex]='VEHICLES' then
  BEGIN
    DBgriddata.DataSource:=Datamodule1.DSvehicle;
  END;
end;
end;
end;

end.
