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
      
        '    cast(tb_controle_versao.ctr_dt_lancamento as timestamp) as c' +
        'tr_dt_lancamento,'
      
        '    cast(tb_controle_versao.ctr_dt_atualizacao as timestamp) as ' +
        'ctr_dt_atualizacao'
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
    object fdqryLISTA_CONTROLE_VERSAOCTR_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'CTR_DT_LANCAMENTO'
      Origin = 'CTR_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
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
    object actResetar: TAction
      Caption = 'Resetar'
      OnExecute = actResetarExecute
    end
    object act260509_1: TAction
      Caption = 'Vers'#227'o 260509_1'
      OnExecute = act260509_1Execute
    end
    object act260511_1: TAction
      Caption = 'Vers'#227'o 260511_1'
      OnExecute = act260511_1Execute
    end
    object act260512_1: TAction
      Caption = 'Vers'#227'o 260512_1'
      OnExecute = act260512_1Execute
    end
    object act260513_1: TAction
      Caption = 'Vers'#227'o 260513_1'
      OnExecute = act260513_1Execute
    end
    object act260514_1: TAction
      Caption = 'Vers'#227'o 260514_1'
      OnExecute = act260514_1Execute
    end
    object act260515_1: TAction
      Caption = 'Vers'#227'o 260515_1'
      OnExecute = act260515_1Execute
    end
    object act260519_1: TAction
      Caption = 'Vers'#227'o 260519_1'
      OnExecute = act260519_1Execute
    end
    object act260521_1: TAction
      Caption = 'Vers'#227'o 260521_1'
      OnExecute = act260521_1Execute
    end
    object act260522_1: TAction
      Caption = 'Vers'#227'o 260521_1'
      OnExecute = act260522_1Execute
    end
    object act260524_1: TAction
      Caption = 'Vers'#227'o 260524_1'
      OnExecute = act260524_1Execute
    end
    object act260528_1: TAction
      Caption = 'Vers'#227'o 260528_1'
      OnExecute = act260528_1Execute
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
      'SELECT'
      '    MON$ATTACHMENT_ID,'
      
        '    MON$ATTACHMENT_NAME                       AS NOME_BANCO_DADO' +
        'S,'
      
        '    upper(MON$USER)                           AS USUARIO_FIREBIR' +
        'D,'
      
        '    MON$REMOTE_PROTOCOL                       AS PROTOCOLO_CONEX' +
        'AO,'
      
        '    CAST(MON$TIMESTAMP AS TIMESTAMP)          AS DATA_HORA_CONEX' +
        'AO,'
      
        '    MON$REMOTE_PROCESS                        AS PROCESSO_REMOTO' +
        ','
      '    upper(MON$REMOTE_HOST)                    AS HOST_REMOTO,'
      
        '    upper(MON$REMOTE_OS_USER)                 AS USUARIO_SO_REMO' +
        'TO'
      'FROM MON$ATTACHMENTS'
      'WHERE MON$ATTACHMENT_ID <> CURRENT_CONNECTION;'
      '')
    Left = 413
    Top = 106
    object fdqryConexoesMONATTACHMENT_ID: TIntegerField
      FieldName = 'MON$ATTACHMENT_ID'
      Origin = 'MON$ATTACHMENT_ID'
    end
    object fdqryConexoesNOME_BANCO_DADOS: TStringField
      DisplayLabel = 'Banco de Dados'
      FieldName = 'NOME_BANCO_DADOS'
      Origin = 'MON$ATTACHMENT_NAME'
      Size = 255
    end
    object fdqryConexoesUSUARIO_FIREBIRD: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Firebird'
      FieldName = 'USUARIO_FIREBIRD'
      Origin = 'USUARIO_FIREBIRD'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 63
    end
    object fdqryConexoesPROTOCOLO_CONEXAO: TStringField
      DisplayLabel = 'Protocolo'
      FieldName = 'PROTOCOLO_CONEXAO'
      Origin = 'MON$REMOTE_PROTOCOL'
      Size = 10
    end
    object fdqryConexoesDATA_HORA_CONEXAO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Hora Conex'#227'o'
      FieldName = 'DATA_HORA_CONEXAO'
      Origin = 'DATA_HORA_CONEXAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryConexoesPROCESSO_REMOTO: TStringField
      DisplayLabel = 'Processo Remoto'
      FieldName = 'PROCESSO_REMOTO'
      Origin = 'MON$REMOTE_PROCESS'
      Size = 255
    end
    object fdqryConexoesHOST_REMOTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Host Remoto'
      FieldName = 'HOST_REMOTO'
      Origin = 'HOST_REMOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryConexoesUSUARIO_SO_REMOTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Logado'
      FieldName = 'USUARIO_SO_REMOTO'
      Origin = 'USUARIO_SO_REMOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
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
