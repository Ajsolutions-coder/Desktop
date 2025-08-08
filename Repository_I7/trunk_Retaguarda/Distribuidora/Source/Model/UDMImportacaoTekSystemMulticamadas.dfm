object DMDECOR: TDMDECOR
  OldCreateOrder = False
  Height = 357
  Width = 596
  object fdqryEmpresa: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_crt'
      'from tb_empresa')
    Left = 128
    Top = 56
    object fdqryEmpresaEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEmpresaEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryEmpresaEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryEmpresaEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryEmpresaEMP_CRT: TIntegerField
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
    end
  end
  object dsEmpresa: TDataSource
    DataSet = fdqryEmpresa
    Left = 128
    Top = 120
  end
  object conDECOR: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Database=E:\DADOS\MOVEIS_DECOR\DADOSMC.FDB'
      'Server=127.0.0.1'
      'DriverID=FB')
    LoginPrompt = False
    Transaction = fdtrnsImportacao
    Left = 244
    Top = 56
  end
  object Link: TFDPhysFBDriverLink
    VendorLib = 'C:\Firebird3\fbclient.dll'
    Left = 244
    Top = 120
  end
  object fdtrnsImportacao: TFDTransaction
    Connection = conDECOR
    Left = 356
    Top = 56
  end
end
