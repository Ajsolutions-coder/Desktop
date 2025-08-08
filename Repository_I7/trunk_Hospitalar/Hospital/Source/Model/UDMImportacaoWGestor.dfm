object DMImportacaoWGestor: TDMImportacaoWGestor
  OldCreateOrder = False
  Height = 382
  Width = 863
  object qryEmpresa: TFDQuery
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
    Top = 48
    object qryEmpresaEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryEmpresaEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object qryEmpresaEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object qryEmpresaEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object qryEmpresaEMP_CRT: TIntegerField
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
    end
  end
  object conWgestor: TFDConnection
    Params.Strings = (
      'DriverID=MSAcc')
    LoginPrompt = False
    Left = 392
    Top = 48
  end
  object dtsEmpresa: TDataSource
    DataSet = qryEmpresa
    Left = 128
    Top = 120
  end
  object FDPhysMSAccessDriverLink1: TFDPhysMSAccessDriverLink
    Left = 392
    Top = 120
  end
  object qryEmpresaDestrino: TFDQuery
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
    Left = 240
    Top = 48
    object qryEmpresaDestrinoEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryEmpresaDestrinoEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object qryEmpresaDestrinoEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object qryEmpresaDestrinoEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object qryEmpresaDestrinoEMP_CRT: TIntegerField
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
    end
  end
  object dtsEmpresaDestino: TDataSource
    DataSet = qryEmpresaDestrino
    Left = 240
    Top = 120
  end
  object conDigisat: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    LoginPrompt = False
    Left = 568
    Top = 56
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 568
    Top = 120
  end
  object fdtrnsImportacao: TFDTransaction
    Connection = conDigisat
    Left = 680
    Top = 56
  end
  object conSIA: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Password=root'
      'Database=sia'
      'Server=localhost'
      'DriverID=MySQL')
    LoginPrompt = False
    Transaction = fdtransSIA
    Left = 128
    Top = 224
  end
  object fdtransSIA: TFDTransaction
    Connection = conSIA
    Left = 240
    Top = 224
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'E:\Repositorio\trunk\ParmaDistribuidora\Bin\libmysql.dll'
    Left = 376
    Top = 224
  end
end
