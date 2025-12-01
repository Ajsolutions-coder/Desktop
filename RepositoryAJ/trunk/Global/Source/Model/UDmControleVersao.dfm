object DMControleVersao: TDMControleVersao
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
      'order by ctr_id desc'
      '')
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
    OnSpoolPut = fdscrptATUALIZARSpoolPut
    Left = 184
    Top = 32
  end
  object actlstScripts: TActionList
    Left = 304
    Top = 32
    object actVersao11: TAction
      Caption = 'Vers'#227'o 1.0.0.11'
      OnExecute = actVersao11Execute
    end
    object actVersao10: TAction
      Caption = 'Vers'#227'o 1.0.0.10'
      OnExecute = actVersao10Execute
    end
    object actVersao9: TAction
      Caption = 'Vers'#227'o 1.0.0.9'
    end
    object actVersao8: TAction
      Caption = 'Vers'#227'o 1.0.0.8'
      OnExecute = actVersao8Execute
    end
    object actVersao7: TAction
      Caption = 'Vers'#227'o 1.0.0.7'
      OnExecute = actVersao7Execute
    end
    object actVersao6: TAction
      Caption = 'Vers'#227'o 1.0.0.6'
      OnExecute = actVersao6Execute
    end
    object actVersao5: TAction
      Caption = 'Vers'#227'o 1.0.0.5'
      OnExecute = actVersao5Execute
    end
    object actVersao4: TAction
      Caption = 'Vers'#227'o 1.0.0.4'
      OnExecute = actVersao4Execute
    end
    object actVersao3: TAction
      Caption = 'Vers'#227'o 1.0.0.3'
      OnExecute = actVersao3Execute
    end
    object actVersao2: TAction
      Caption = 'Vers'#227'o 1.0.0.2'
      OnExecute = actVersao2Execute
    end
    object actVersao1: TAction
      Caption = 'Vers'#227'o 1.0.0.1'
      OnExecute = actVersao1Execute
    end
  end
  object FDGUIxScriptDialog1: TFDGUIxScriptDialog
    Provider = 'Forms'
    Caption = 'Resumo Atualiza'#231#227'o'
    OnHide = FDGUIxScriptDialog1Hide
    Left = 408
    Top = 40
  end
  object dsConexoes: TDataSource
    DataSet = Conexoes
    Left = 413
    Top = 154
  end
  object Conexoes: TFDQuery
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 'MON$ATTACHMENT_ID'
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleVersao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select * from mon$attachments '
      'where mon$attachment_id <> current_connection')
    Left = 413
    Top = 106
    object fdqryConexoesMONATTACHMENT_ID: TIntegerField
      FieldName = 'MON$ATTACHMENT_ID'
      Origin = 'MON$ATTACHMENT_ID'
    end
    object fdqryConexoesMONSERVER_PID: TIntegerField
      FieldName = 'MON$SERVER_PID'
      Origin = 'MON$SERVER_PID'
    end
    object ConexoesMONSTATE: TSmallintField
      FieldName = 'MON$STATE'
      Origin = 'MON$STATE'
    end
    object fdqryConexoesMONATTACHMENT_NAME: TStringField
      FieldName = 'MON$ATTACHMENT_NAME'
      Origin = 'MON$ATTACHMENT_NAME'
      Size = 255
    end
    object fdqryConexoesMONUSER: TStringField
      FieldName = 'MON$USER'
      Origin = 'MON$USER'
      FixedChar = True
      Size = 31
    end
    object fdqryConexoesMONROLE: TStringField
      FieldName = 'MON$ROLE'
      Origin = 'MON$ROLE'
      FixedChar = True
      Size = 31
    end
    object fdqryConexoesMONREMOTE_PROTOCOL: TStringField
      FieldName = 'MON$REMOTE_PROTOCOL'
      Origin = 'MON$REMOTE_PROTOCOL'
      Size = 10
    end
    object fdqryConexoesMONREMOTE_ADDRESS: TStringField
      FieldName = 'MON$REMOTE_ADDRESS'
      Origin = 'MON$REMOTE_ADDRESS'
      Size = 255
    end
    object fdqryConexoesMONREMOTE_PID: TIntegerField
      FieldName = 'MON$REMOTE_PID'
      Origin = 'MON$REMOTE_PID'
    end
    object ConexoesMONCHARACTER_SET_ID: TSmallintField
      FieldName = 'MON$CHARACTER_SET_ID'
      Origin = 'MON$CHARACTER_SET_ID'
    end
    object fdqryConexoesMONTIMESTAMP: TSQLTimeStampField
      FieldName = 'MON$TIMESTAMP'
      Origin = 'MON$TIMESTAMP'
    end
    object ConexoesMONGARBAGE_COLLECTION: TSmallintField
      FieldName = 'MON$GARBAGE_COLLECTION'
      Origin = 'MON$GARBAGE_COLLECTION'
    end
    object fdqryConexoesMONREMOTE_PROCESS: TStringField
      FieldName = 'MON$REMOTE_PROCESS'
      Origin = 'MON$REMOTE_PROCESS'
      Size = 255
    end
    object fdqryConexoesMONSTAT_ID: TIntegerField
      FieldName = 'MON$STAT_ID'
      Origin = 'MON$STAT_ID'
    end
  end
  object qryExcluirSql: TFDQuery
    Indexes = <
      item
      end>
    Connection = DMBase.fdconBase
    Transaction = fdtrnsControleVersao
    Left = 265
    Top = 109
    object fdqryLISTA_CONTROLE_VERSAOCTR_ID1: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTR_ID'
      Origin = 'CTR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry: TStringField
      DisplayLabel = 'Vers'#227'o Software'
      FieldName = 'CTR_VERSAO'
      Origin = 'CTR_VERSAO'
      Size = 10
    end
    object fdqry1: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTR_STATUS'
      Origin = 'CTR_STATUS'
      Size = 1
    end
    object fdqry2: TBlobField
      DisplayLabel = 'Script'
      FieldName = 'CTR_SCRIPT'
      Origin = 'CTR_SCRIPT'
    end
    object fdqry3: TSQLTimeStampField
      DisplayLabel = 'Data e hora atualiza'#231#227'o'
      FieldName = 'CTR_DT_ATUALIZACAO'
      Origin = 'CTR_DT_ATUALIZACAO'
    end
    object fdqry4: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'CTR_DT_LANCAMENTO'
      Origin = 'CTR_DT_LANCAMENTO'
    end
    object fdqry5: TStringField
      DisplayLabel = 'Acao'
      FieldName = 'CTR_ACAO'
      Origin = 'CTR_ACAO'
    end
    object fdqry6: TBlobField
      DisplayLabel = 'Log'
      FieldName = 'CTR_LOG'
      Origin = 'CTR_LOG'
    end
    object fdqry7: TBlobField
      DisplayLabel = 'Erros'
      FieldName = 'CTR_ERROS'
      Origin = 'CTR_ERROS'
    end
  end
end
