inherited FrmRelImpostoCFOPCST: TFrmRelImpostoCFOPCST
  Caption = 'Relat'#243'rio de Imposto por CFOP e CST'
  ClientHeight = 249
  ClientWidth = 340
  ExplicitWidth = 346
  ExplicitHeight = 278
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 203
    Width = 340
    ExplicitTop = 151
    ExplicitWidth = 316
    inherited btnCancelar: TBitBtn
      Left = 79
      ExplicitLeft = 55
    end
    inherited btnConfirmar: TBitBtn
      Left = 207
      OnClick = btnConfirmarClick
      ExplicitLeft = 183
    end
  end
  inherited pnlDados: TPanel
    Width = 340
    Height = 203
    ExplicitWidth = 316
    ExplicitHeight = 151
    inherited pgcManutencao: TPageControl
      Width = 336
      Height = 199
      ExplicitWidth = 312
      ExplicitHeight = 147
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 304
        ExplicitHeight = 119
        inherited pnlFiltros: TPanel
          Width = 328
          Height = 171
          ExplicitWidth = 304
          ExplicitHeight = 119
          object lbl11: TLabel
            Left = 30
            Top = 39
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl12: TLabel
            Left = 157
            Top = 39
            Width = 48
            Height = 13
            Caption = 'Data Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtDataInicial: TJvDateEdit
            Left = 30
            Top = 55
            Width = 121
            Height = 21
            CheckOnExit = True
            ShowNullDate = False
            TabOrder = 0
          end
          object edtDataFinal: TJvDateEdit
            Left = 157
            Top = 55
            Width = 121
            Height = 21
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 304
        ExplicitHeight = 119
        inherited pnlConfRDPrint: TPanel
          Width = 328
          Height = 171
          ExplicitWidth = 304
          ExplicitHeight = 119
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    OnNewPage = RDprintNewPage
    Left = 288
    Top = 65528
  end
  object fdqryRel_Imposto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select'
      '   tb_nota_fiscal_item.nfi_cfop,'
      '   tb_nota_fiscal_item.nfi_icms_origem,'
      '   tb_nota_fiscal_item.nfi_icms_cst,'
      
        '   sum(coalesce(tb_nota_fiscal_item.nfi_valor_total,0)) as valor' +
        '_faturado,'
      
        '   sum(coalesce(tb_nota_fiscal_item.nfi_icms_valor,0)) as valor_' +
        'icms'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_em' +
        'presa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_' +
        'nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and'
      
        '      ((tb_nota_fiscal.nf_status = '#39'T'#39') or (tb_nota_fiscal.nf_st' +
        'atus = '#39'E'#39'))'
      '   and'
      '      (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '   and '
      
        '      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '   )'
      
        'group by tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_item.nfi_i' +
        'cms_origem, tb_nota_fiscal_item.nfi_icms_cst')
    Left = 264
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_ImpostoNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryRel_ImpostoNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryRel_ImpostoNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryRel_ImpostoVALOR_FATURADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_FATURADO'
      Origin = 'VALOR_FATURADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_ImpostoVALOR_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ICMS'
      Origin = 'VALOR_ICMS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
end
