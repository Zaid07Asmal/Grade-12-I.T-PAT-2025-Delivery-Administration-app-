unit DM_Database;

interface

uses
  SysUtils, Classes, DB, ADODB;

type
  TDataModule1 = class(TDataModule)
    ADOConnection1: TADOConnection;
    ADOdeliveries: TADOTable;
    ADOvehicles: TADOTable;
    ADOWORKERS: TADOTable;
    Querydelivery: TADOQuery;
    Queryvehicle: TADOQuery;
    Queryworker: TADOQuery;
    DSdelivery: TDataSource;
    DSvehicle: TDataSource;
    dsworkers: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule1: TDataModule1;

implementation

{$R *.dfm}

end.
