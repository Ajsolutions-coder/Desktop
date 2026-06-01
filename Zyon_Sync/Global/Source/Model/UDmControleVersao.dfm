object DMControleVersao: TDMControleVersao
  OldCreateOrder = False
  Height = 349
  Width = 555
  object fdqryLISTA_CONTROLE_VERSAO: TFDQuery
    Indexes = <
      item
      end>
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleVersao
    SQL.Strings = (
      'select '
      '    tb_controle_versao.ctr_id,'
      '    tb_controle_versao.ctr_acao,'
      '    tb_controle_versao.ctr_status,'
      '    tb_controle_versao.ctr_versao,'
      '    tb_controle_versao.ctr_script,'
      '    tb_controle_versao.ctr_log,'
      '    tb_controle_versao.ctr_erros,'
      '    tb_controle_versao.ctr_dt_lancamento,'
      '    tb_controle_versao.ctr_dt_atualizacao'
      'from tb_controle_versao'
      'order by ctr_id desc')
    Left = 72
    Top = 104
    object fdqryLISTA_CONTROLE_VERSAOCTR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTR_ID'
      Origin = 'CTR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o Software'
      FieldName = 'CTR_VERSAO'
      Origin = 'CTR_VERSAO'
      Size = 10
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTR_STATUS'
      Origin = 'CTR_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_SCRIPT: TBlobField
      DisplayLabel = 'Script'
      FieldName = 'CTR_SCRIPT'
      Origin = 'CTR_SCRIPT'
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_DT_ATUALIZACAO: TSQLTimeStampField
      DisplayLabel = 'Data e hora atualiza'#231#227'o'
      FieldName = 'CTR_DT_ATUALIZACAO'
      Origin = 'CTR_DT_ATUALIZACAO'
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'CTR_DT_LANCAMENTO'
      Origin = 'CTR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_ACAO: TStringField
      DisplayLabel = 'Acao'
      FieldName = 'CTR_ACAO'
      Origin = 'CTR_ACAO'
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_LOG: TBlobField
      DisplayLabel = 'Log'
      FieldName = 'CTR_LOG'
      Origin = 'CTR_LOG'
    end
    object fdqryLISTA_CONTROLE_VERSAOCTR_ERROS: TBlobField
      DisplayLabel = 'Erros'
      FieldName = 'CTR_ERROS'
      Origin = 'CTR_ERROS'
    end
  end
  object fdtrnsControleVersao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object dsLISTA_CONTROLE_VERSAO: TDataSource
    DataSet = fdqryLISTA_CONTROLE_VERSAO
    Left = 72
    Top = 152
  end
  object fdscrptATUALIZAR: TFDScript
    SQLScripts = <
      item
      end>
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleVersao
    ScriptOptions.SpoolOutput = smOnAppend
    ScriptDialog = FDGUIxScriptDialog1
    Params = <>
    Macros = <>
    FetchOptions.AssignedValues = [evItems, evAutoClose, evAutoFetchAll]
    FetchOptions.AutoClose = False
    FetchOptions.Items = [fiBlobs, fiDetails]
    ResourceOptions.AssignedValues = [rvMacroCreate, rvMacroExpand, rvDirectExecute, rvPersistent]
    ResourceOptions.MacroCreate = False
    ResourceOptions.DirectExecute = True
    OnHostCommand = fdscrptATUALIZARHostCommand
    OnConsolePut = fdscrptATUALIZARConsolePut
    OnConsoleLockUpdate = fdscrptATUALIZARConsoleLockUpdate
    OnConsoleGet = fdscrptATUALIZARConsoleGet
    OnSpoolPut = fdscrptATUALIZARSpoolPut
    OnGetText = fdscrptATUALIZARGetText
    OnReleaseText = fdscrptATUALIZARReleaseText
    OnError = fdscrptATUALIZARError
    Left = 184
    Top = 32
  end
  object actlstScripts: TActionList
    Left = 304
    Top = 32
    object actScript1: TAction
      Caption = 'Script1'
      OnExecute = actScript1Execute
    end
  end
  object FDGUIxScriptDialog1: TFDGUIxScriptDialog
    Provider = 'Forms'
    Caption = 'Resumo Atualiza'#231#227'o'
    OnHide = FDGUIxScriptDialog1Hide
    Left = 408
    Top = 40
  end
end
