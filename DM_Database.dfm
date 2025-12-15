object DataModule1: TDataModule1
  OldCreateOrder = False
  Height = 398
  Width = 648
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\zaid0\OneD' +
      'rive\Desktop\IT PAT 2025\PAT database.mdb;Persist Security Info=' +
      'False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 280
    Top = 48
  end
  object ADOdeliveries: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'TBLdeliveries'
    Left = 168
    Top = 120
  end
  object ADOvehicles: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'TBLvehicles'
    Left = 280
    Top = 120
  end
  object ADOWORKERS: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'TBLworkers'
    Left = 376
    Top = 120
  end
  object Querydelivery: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 168
    Top = 184
  end
  object Queryvehicle: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 280
    Top = 184
  end
  object Queryworker: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 376
    Top = 184
  end
  object DSdelivery: TDataSource
    DataSet = ADOdeliveries
    Left = 168
    Top = 256
  end
  object DSvehicle: TDataSource
    DataSet = ADOvehicles
    Left = 280
    Top = 256
  end
  object dsworkers: TDataSource
    DataSet = ADOWORKERS
    Left = 384
    Top = 256
  end
end
