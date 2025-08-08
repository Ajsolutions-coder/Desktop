object DMECF: TDMECF
  OldCreateOrder = False
  Height = 292
  Width = 779
  object fdtrnsEcf: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 32
    Top = 24
  end
  object fdqryPESQUISA_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_cx,'
      '    case tb_ecf.ecf_modelo when '#39'0'#39' then '#39'Nenhum'#39
      '                           when '#39'1'#39' then '#39'NaoFiscal'#39
      '                           when '#39'2'#39' then '#39'Bematech'#39
      '                           when '#39'3'#39' then '#39'Sweda'#39
      '                           when '#39'4'#39' then '#39'Daruma'#39
      '                           when '#39'5'#39' then '#39'Schalter'#39
      '                           when '#39'6'#39' then '#39'Mecaf'#39
      '                           when '#39'7'#39' then '#39'Yanco'#39
      '                           when '#39'8'#39' then '#39'DataRegis'#39
      '                           when '#39'9'#39' then '#39'Urano'#39
      '                           when '#39'10'#39' then '#39'Cash'#39
      '                           when '#39'11'#39' then '#39'Quattro'#39
      '                           when '#39'12'#39' then '#39'FiscNET'#39
      '                           when '#39'13'#39' then '#39'Epson'#39
      '                           when '#39'14'#39' then '#39'NCR'#39
      '                           when '#39'15'#39' then '#39'SwedaSTX'#39
      '    end as ecf_modelo,'
      '    tb_ecf.ecf_numero_serie   '
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   )')
    Left = 131
    Top = 24
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryPESQUISA_ECFECF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ECFECF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField
      DisplayLabel = 'N'#176' Caixa'
      DisplayWidth = 10
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryPESQUISA_ECFECF_MODELO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      DisplayWidth = 20
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
  end
end
