object DataModule1: TDataModule1
  OldCreateOrder = False
  Height = 352
  Width = 497
  object SpigConnection: TFDConnection
    Params.Strings = (
      'Server=spig.mysql.uhserver.com'
      'User_Name=spig_root'
      'ConnectionDef=Spig')
    LoginPrompt = False
    Left = 33
    Top = 8
  end
  object PessoasTable: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM spig.pessoas')
    Left = 33
    Top = 56
  end
  object Doc_entradaTable: TFDQuery
    Connection = SpigConnection
    SQL.Strings = (
      'SELECT * FROM spig.doc_entrada')
    Left = 277
    Top = 54
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'libmySQL50.dll'
    Left = 232
    Top = 160
  end
end
