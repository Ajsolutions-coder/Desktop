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
    object actScript158b: TAction
      Caption = 'actScript158b'
      OnExecute = actScript158bExecute
    end
    object actScript158a: TAction
      Caption = 'actScript158a'
      OnExecute = actScript158aExecute
    end
    object actScript158: TAction
      Caption = 'actScript158'
      OnExecute = actScript158Execute
    end
    object actScript157c: TAction
      Caption = 'actScript157c'
      OnExecute = actScript157cExecute
    end
    object actScript157b: TAction
      Caption = 'actScript157b'
      OnExecute = actScript157bExecute
    end
    object actScript157a: TAction
      Caption = 'actScript157a'
      OnExecute = actScript157aExecute
    end
    object actScript157: TAction
      Caption = 'actScript157'
      OnExecute = actScript157Execute
    end
    object actScript156c: TAction
      Caption = 'actScript156c'
      OnExecute = actScript156cExecute
    end
    object actScript156b: TAction
      Caption = 'actScript156b'
      OnExecute = actScript156bExecute
    end
    object actScript156a: TAction
      Caption = 'actScript156a'
      OnExecute = actScript156aExecute
    end
    object actScript156: TAction
      Caption = 'actScript156'
      OnExecute = actScript156Execute
    end
    object actScript155b: TAction
      Caption = 'actScript155b'
      OnExecute = actScript155bExecute
    end
    object actScript155a: TAction
      Caption = 'actScript155a'
      OnExecute = actScript155aExecute
    end
    object actScript155: TAction
      Caption = 'actScript155'
      OnExecute = actScript155Execute
    end
    object actScript154: TAction
      Caption = 'actScript154'
      OnExecute = actScript154Execute
    end
    object actScript153: TAction
      Caption = 'actScript153'
      OnExecute = actScript153Execute
    end
    object actScript152b: TAction
      Caption = 'actScript152b'
      OnExecute = actScript152bExecute
    end
    object actScript152a: TAction
      Caption = 'actScript152a'
      OnExecute = actScript152aExecute
    end
    object actScript152: TAction
      Caption = 'actScript152'
      OnExecute = actScript152Execute
    end
    object actScript151a: TAction
      Caption = 'actScript151a'
      OnExecute = actScript151aExecute
    end
    object actScript151: TAction
      Caption = 'actScript151'
      OnExecute = actScript151Execute
    end
    object actScript149c: TAction
      Caption = 'actScript149c'
      OnExecute = actScript149cExecute
    end
    object actScript149b: TAction
      Caption = 'actScript149b'
      OnExecute = actScript149bExecute
    end
    object actScript149a: TAction
      Caption = 'actScript149a'
      OnExecute = actScript149aExecute
    end
    object actScript149: TAction
      Caption = 'actScript149'
      OnExecute = actScript149Execute
    end
    object actScript147d: TAction
      Caption = 'actScript147d'
      OnExecute = actScript147dExecute
    end
    object actScript147c: TAction
      Caption = 'actScript147c'
      OnExecute = actScript147cExecute
    end
    object actScript147b: TAction
      Caption = 'actScript147b'
      OnExecute = actScript147bExecute
    end
    object actScript147a: TAction
      Caption = 'actScript147a'
      OnExecute = actScript147aExecute
    end
    object actScript147: TAction
      Caption = 'actScript147'
      OnExecute = actScript147Execute
    end
    object actScript146: TAction
      Caption = 'actScript146'
      OnExecute = actScript146Execute
    end
    object actScript145g: TAction
      Caption = 'actScript145g'
      OnExecute = actScript145gExecute
    end
    object actScript145f: TAction
      Caption = 'actScript145f'
      OnExecute = actScript145fExecute
    end
    object actScript145e: TAction
      Caption = 'actScript145e'
      OnExecute = actScript145eExecute
    end
    object actScript145d: TAction
      Caption = 'actScript145d'
      OnExecute = actScript145dExecute
    end
    object actScript145c: TAction
      Caption = 'actScript145c'
      OnExecute = actScript145cExecute
    end
    object actScript145b: TAction
      Caption = 'actScript145b'
      OnExecute = actScript145bExecute
    end
    object actScript145a: TAction
      Caption = 'actScript145a'
      OnExecute = actScript145aExecute
    end
    object actScript145: TAction
      Caption = 'actScript145'
      OnExecute = actScript145Execute
    end
    object actScript144e: TAction
      Caption = 'actScript144e'
      OnExecute = actScript144eExecute
    end
    object actScript144d: TAction
      Caption = 'actScript144d'
      OnExecute = actScript144dExecute
    end
    object actScript144c: TAction
      Caption = 'actScript144c'
      OnExecute = actScript144cExecute
    end
    object actScript144b: TAction
      Caption = 'actScript144b'
      OnExecute = actScript144bExecute
    end
    object actScript144a: TAction
      Caption = 'actScript144'
      OnExecute = actScript144aExecute
    end
    object actScript144: TAction
      Caption = 'actScript144'
      OnExecute = actScript144Execute
    end
    object actScript143: TAction
      Caption = 'actScript13'
      OnExecute = actScript143Execute
    end
    object actScript142e: TAction
      Caption = 'actScript142e'
      OnExecute = actScript142eExecute
    end
    object actScript142d: TAction
      Caption = 'actScript142d'
      OnExecute = actScript142dExecute
    end
    object actScript142b: TAction
      Caption = 'actScript142b'
      OnExecute = actScript142bExecute
    end
    object actScript142a: TAction
      Caption = 'actScript142a'
      OnExecute = actScript142aExecute
    end
    object actScript142: TAction
      Caption = 'actScript142'
      OnExecute = actScript142Execute
    end
    object actScript141c: TAction
      Caption = 'actScript141c'
      OnExecute = actScript141cExecute
    end
    object actScript141b: TAction
      Caption = 'actScript141b'
      OnExecute = actScript141bExecute
    end
    object actScript141: TAction
      Caption = 'actScript141'
      OnExecute = actScript141Execute
    end
    object actScript140b: TAction
      Caption = 'actScript140b'
      OnExecute = actScript140bExecute
    end
    object actScript140a: TAction
      Caption = 'actScript140a'
      OnExecute = actScript140aExecute
    end
    object actScript140: TAction
      Caption = 'actScript140'
      OnExecute = actScript140Execute
    end
    object actScript139d: TAction
      Caption = 'actScript139d'
      OnExecute = actScript139dExecute
    end
    object actScript139c: TAction
      Caption = 'actScript139c'
      OnExecute = actScript139cExecute
    end
    object actScript139b: TAction
      Caption = 'actScript139b'
      OnExecute = actScript139bExecute
    end
    object actScript139a: TAction
      Caption = 'actScript139a'
      OnExecute = actScript139aExecute
    end
    object actScript139: TAction
      Caption = 'actScript139'
      OnExecute = actScript139Execute
    end
    object actScript138h: TAction
      Caption = 'actScript138h'
      OnExecute = actScript138hExecute
    end
    object actScript138g: TAction
      Caption = 'actScript138g'
      OnExecute = actScript138gExecute
    end
    object actScript138f: TAction
      Caption = 'actScript138f'
      OnExecute = actScript138fExecute
    end
    object actScript138e: TAction
      Caption = 'actScript138e'
      OnExecute = actScript138eExecute
    end
    object actScript138d: TAction
      Caption = 'actScript138d'
      OnExecute = actScript138dExecute
    end
    object actScript138c: TAction
      Caption = 'actScript138c'
      OnExecute = actScript138cExecute
    end
    object actScript138b: TAction
      Caption = 'actScript138b'
      OnExecute = actScript138bExecute
    end
    object actScript138: TAction
      Caption = 'actScript138'
      OnExecute = actScript138Execute
    end
    object actScript137c: TAction
      Caption = 'actScript137c'
      OnExecute = actScript137cExecute
    end
    object actScript137b: TAction
      Caption = 'actScript137b'
      OnExecute = actScript137bExecute
    end
    object actScript137a: TAction
      Caption = 'actScript137a'
      OnExecute = actScript137aExecute
    end
    object actScript137: TAction
      Caption = 'actScript137'
      OnExecute = actScript137Execute
    end
    object actScript136b: TAction
      Caption = 'actScript136b'
      OnExecute = actScript136bExecute
    end
    object actScript136a: TAction
      Caption = 'actScript136a'
      OnExecute = actScript136aExecute
    end
    object actScript136: TAction
      Caption = 'actScript136'
      OnExecute = actScript136Execute
    end
    object actScript135: TAction
      Caption = 'Script1'
      OnExecute = actScript135Execute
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
    object fdqryConexoesMONSTATE: TSmallintField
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
    object fdqryConexoesMONCHARACTER_SET_ID: TSmallintField
      FieldName = 'MON$CHARACTER_SET_ID'
      Origin = 'MON$CHARACTER_SET_ID'
    end
    object fdqryConexoesMONTIMESTAMP: TSQLTimeStampField
      FieldName = 'MON$TIMESTAMP'
      Origin = 'MON$TIMESTAMP'
    end
    object fdqryConexoesMONGARBAGE_COLLECTION: TSmallintField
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
