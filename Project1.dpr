program Project1;

uses
  Forms,
  LANDPAGE in 'LANDPAGE.pas' {FRMlandpage},
  SIGNUP in 'SIGNUP.pas' {FRMsignin},
  LOGin in 'LOGin.pas' {FRMsignup},
  ADMINhp in 'ADMINhp.pas' {FRMadhp},
  ADDNEW in 'ADDNEW.pas' {FRMaddnew},
  DAtabaseview in 'DAtabaseview.pas' {FRMdatabses},
  Profile in 'Profile.pas' {FRMprofile},
  Workdash in 'Workdash.pas' {frmworkdash},
  DRIVERS in 'DRIVERS.pas' {FRMdrivers},
  DELIVERIES in 'DELIVERIES.pas' {FRMdeliveries},
  VEHICLES in 'VEHICLES.pas' {FRMvehicles},
  DM_Database in 'DM_Database.pas' {DataModule1: TDataModule},
  Tperson in 'Tperson.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFRMlandpage, FRMlandpage);
  Application.CreateForm(TFRMsignin, FRMsignin);
  Application.CreateForm(TFRMsignup, FRMsignup);
  Application.CreateForm(TFRMadhp, FRMadhp);
  Application.CreateForm(TFRMaddnew, FRMaddnew);
  Application.CreateForm(TFRMdatabses, FRMdatabses);
  Application.CreateForm(TFRMprofile, FRMprofile);
  Application.CreateForm(Tfrmworkdash, frmworkdash);
  Application.CreateForm(TFRMdrivers, FRMdrivers);
  Application.CreateForm(TFRMdeliveries, FRMdeliveries);
  Application.CreateForm(TFRMvehicles, FRMvehicles);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.Run;
end.
