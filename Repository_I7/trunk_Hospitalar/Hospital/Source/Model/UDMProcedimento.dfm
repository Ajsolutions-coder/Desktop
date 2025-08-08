object DMProcedimento: TDMProcedimento
  OldCreateOrder = False
  Height = 477
  Width = 713
  object fdqryLISTA_PROCEDIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProcedimento
    SQL.Strings = (
      'select '
      '    tb_procedimento.pro_empresa,'
      '    tb_procedimento.pro_co_procedimento,'
      '    tb_procedimento.pro_status,'
      '    tb_procedimento.pro_no_procedimento,'
      '    tb_procedimento.pro_dt_competencia,'
      '    tb_procedimento.pro_vl_sh'
      'from tb_procedimento'
      ' where'
      '   (tb_procedimento.pro_empresa =:pro_empresa)'
      ' order by tb_procedimento.pro_no_procedimento')
    Left = 76
    Top = 104
    ParamData = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PROCEDIMENTOPRO_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRO_STATUS'
      Origin = 'PRO_STATUS'
      Size = 1
    end
    object fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField
      DisplayLabel = 'C'#243'idgo Procedimento'
      FieldName = 'PRO_CO_PROCEDIMENTO'
      Origin = 'PRO_CO_PROCEDIMENTO'
      Size = 10
    end
    object fdqryLISTA_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField
      DisplayLabel = 'Nome Procedimento'
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      Size = 250
    end
    object fdqryLISTA_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField
      DisplayLabel = 'Dt. Compet'#234'ncia'
      FieldName = 'PRO_DT_COMPETENCIA'
      Origin = 'PRO_DT_COMPETENCIA'
      Size = 6
    end
    object fdqryLISTA_PROCEDIMENTOPRO_VL_SH: TCurrencyField
      DisplayLabel = 'Valor SH'
      FieldName = 'PRO_VL_SH'
      Origin = 'PRO_VL_SH'
    end
  end
  object fdqryTB_PROCEDIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProcedimento
    SQL.Strings = (
      'select '
      '    tb_procedimento.pro_empresa,'
      '    tb_procedimento.pro_co_procedimento,'
      '    tb_procedimento.pro_no_procedimento,'
      '    tb_procedimento.pro_tp_complexibilidade,'
      '    tb_procedimento.pro_tp_sexo,'
      '    tb_procedimento.pro_qt_maxima_execucao,'
      '    tb_procedimento.pro_qt_dias_permanencia,'
      '    tb_procedimento.pro_qt_pontos,'
      '    tb_procedimento.pro_vl_idade_minima,'
      '    tb_procedimento.pro_vl_idade_maxima,'
      '    tb_procedimento.pro_vl_sh,'
      '    tb_procedimento.pro_vl_sa,'
      '    tb_procedimento.pro_vl_sp,'
      '    tb_procedimento.pro_co_financiamento,'
      '    tb_procedimento.pro_co_rubrica,'
      '    tb_procedimento.pro_dt_competencia,'
      '    tb_procedimento.pro_status'
      'from tb_procedimento'
      'where '
      '   ('
      '      (tb_procedimento.pro_empresa = :pro_empresa)'
      '   and '
      
        '      (tb_procedimento.pro_co_procedimento = :pro_co_procediment' +
        'o)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRO_CO_PROCEDIMENTO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end>
    object fdqryTB_PROCEDIMENTOPRO_EMPRESA: TIntegerField
      FieldName = 'PRO_EMPRESA'
      Origin = 'PRO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField
      FieldName = 'PRO_CO_PROCEDIMENTO'
      Origin = 'PRO_CO_PROCEDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryTB_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      Size = 250
    end
    object fdqryTB_PROCEDIMENTOPRO_TP_COMPLEXIBILIDADE: TStringField
      FieldName = 'PRO_TP_COMPLEXIBILIDADE'
      Origin = 'PRO_TP_COMPLEXIBILIDADE'
      Size = 1
    end
    object fdqryTB_PROCEDIMENTOPRO_TP_SEXO: TStringField
      FieldName = 'PRO_TP_SEXO'
      Origin = 'PRO_TP_SEXO'
      Size = 1
    end
    object fdqryTB_PROCEDIMENTOPRO_QT_MAXIMA_EXECUCAO: TIntegerField
      FieldName = 'PRO_QT_MAXIMA_EXECUCAO'
      Origin = 'PRO_QT_MAXIMA_EXECUCAO'
    end
    object fdqryTB_PROCEDIMENTOPRO_QT_DIAS_PERMANENCIA: TIntegerField
      FieldName = 'PRO_QT_DIAS_PERMANENCIA'
      Origin = 'PRO_QT_DIAS_PERMANENCIA'
    end
    object fdqryTB_PROCEDIMENTOPRO_QT_PONTOS: TIntegerField
      FieldName = 'PRO_QT_PONTOS'
      Origin = 'PRO_QT_PONTOS'
    end
    object fdqryTB_PROCEDIMENTOPRO_VL_IDADE_MINIMA: TIntegerField
      FieldName = 'PRO_VL_IDADE_MINIMA'
      Origin = 'PRO_VL_IDADE_MINIMA'
    end
    object fdqryTB_PROCEDIMENTOPRO_VL_IDADE_MAXIMA: TIntegerField
      FieldName = 'PRO_VL_IDADE_MAXIMA'
      Origin = 'PRO_VL_IDADE_MAXIMA'
    end
    object fdqryTB_PROCEDIMENTOPRO_VL_SH: TCurrencyField
      FieldName = 'PRO_VL_SH'
      Origin = 'PRO_VL_SH'
    end
    object fdqryTB_PROCEDIMENTOPRO_VL_SA: TCurrencyField
      FieldName = 'PRO_VL_SA'
      Origin = 'PRO_VL_SA'
    end
    object fdqryTB_PROCEDIMENTOPRO_VL_SP: TCurrencyField
      FieldName = 'PRO_VL_SP'
      Origin = 'PRO_VL_SP'
    end
    object fdqryTB_PROCEDIMENTOPRO_CO_FINANCIAMENTO: TStringField
      FieldName = 'PRO_CO_FINANCIAMENTO'
      Origin = 'PRO_CO_FINANCIAMENTO'
      Size = 2
    end
    object fdqryTB_PROCEDIMENTOPRO_CO_RUBRICA: TStringField
      FieldName = 'PRO_CO_RUBRICA'
      Origin = 'PRO_CO_RUBRICA'
      Size = 6
    end
    object fdqryTB_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField
      FieldName = 'PRO_DT_COMPETENCIA'
      Origin = 'PRO_DT_COMPETENCIA'
      Size = 6
    end
    object fdqryTB_PROCEDIMENTOPRO_STATUS: TStringField
      FieldName = 'PRO_STATUS'
      Origin = 'PRO_STATUS'
      Size = 1
    end
  end
  object dsLISTA_PROCEDIMENTO: TDataSource
    DataSet = fdqryLISTA_PROCEDIMENTO
    Left = 76
    Top = 168
  end
  object dsTB_PROCEDIMENTO: TDataSource
    DataSet = fdqryTB_PROCEDIMENTO
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_PROCEDIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProcedimento
    SQL.Strings = (
      'select '
      '    tb_procedimento.pro_empresa,'
      '    tb_procedimento.pro_co_procedimento,'
      '    tb_procedimento.pro_no_procedimento,'
      '    tb_procedimento.pro_dt_competencia,'
      '    tb_procedimento.pro_vl_sh'
      'from tb_procedimento'
      'where'
      '   (tb_procedimento.pro_empresa = :pro_empresa)   '
      'order by tb_procedimento.pro_no_procedimento')
    Left = 380
    Top = 104
    ParamData = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 12
      FieldName = 'PRO_CO_PROCEDIMENTO'
      Origin = 'PRO_CO_PROCEDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'PRO_NO_PROCEDIMENTO'
      Origin = 'PRO_NO_PROCEDIMENTO'
      Size = 250
    end
    object fdqryPESQUISA_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField
      DisplayLabel = 'Dt. Compet'#234'ncia'
      DisplayWidth = 15
      FieldName = 'PRO_DT_COMPETENCIA'
      Origin = 'PRO_DT_COMPETENCIA'
      Size = 6
    end
    object fdqryPESQUISA_PROCEDIMENTOPRO_VL_SH: TCurrencyField
      DisplayLabel = 'Valor SH'
      DisplayWidth = 13
      FieldName = 'PRO_VL_SH'
      Origin = 'PRO_VL_SH'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsPESQUISA_PROCEDIMENTO: TDataSource
    DataSet = fdqryPESQUISA_PROCEDIMENTO
    Left = 380
    Top = 168
  end
  object fdtrnsProcedimento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
end
