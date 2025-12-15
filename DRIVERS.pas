unit DRIVERS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, StdCtrls, pngimage;

type
  TFRMdrivers = class(TForm)
    Image1: TImage;
    DBGrid1: TDBGrid;
    DRIVERS: TLabel;
    EDTsearch: TEdit;
    BTNsearch: TButton;
    BTNback: TButton;
    Image2: TImage;
    procedure BTNsearchClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMdrivers: TFRMdrivers;

implementation
     uses DM_Database;
{$R *.dfm}

procedure TFRMdrivers.BTNsearchClick(Sender: TObject);
var SSearch:string;
begin
with DM_Database.DataModule1 do
begin
ssearch:=edtsearch.Text;

queryworker.Close;
queryworker.SQL.Clear;
queryworker.SQL.Add('Select * from TBLworkers Where Name like "%'+Ssearch+'"');
queryworker.Open;
end;



end;

end.
