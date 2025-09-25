inherited FrmMovTransfEstoque: TFrmMovTransfEstoque
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientHeight = 591
  ClientWidth = 964
  OnClose = FormClose
  ExplicitWidth = 976
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 964
    Height = 550
    ExplicitWidth = 964
    ExplicitHeight = 550
    inherited pnlControles: TPanel
      Top = 485
      Width = 954
      ExplicitTop = 484
      ExplicitWidth = 954
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnCancelar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 954
      ExplicitWidth = 954
      inherited lb1: TLabel
        Left = 6
        ExplicitLeft = 6
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 29
        Width = 29
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 851
        ExplicitLeft = 847
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 178
        Width = 178
      end
      inherited btnConfigura: TcxButton
        Left = 911
        LookAndFeel.SkinName = ''
        ExplicitLeft = 907
      end
      inherited btnFiltrar: TcxButton
        Left = 871
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 867
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 954
      Height = 407
      ExplicitWidth = 950
      ExplicitHeight = 405
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMTransfEstoque.dsLISTA_TRANSF_ESTOQUE
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0.00'
            Column = cxgrdbclmnTREI_TOTAL_ITEM
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            FieldName = 'TREI_TOTAL_ITEM'
            Column = cxgrdbclmnTREI_TOTAL_ITEM
          end>
        object cxgrdCadastroDBTableView1TRE_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'ATIVO'
              ImageIndex = 1
              Value = 'A'
            end>
          Properties.ShowDescriptions = False
          Width = 50
        end
        object cxgrdCadastroDBTableView1TRE_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_ID'
        end
        object cxgrdCadastroDBTableView1TRE_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_DT_EMISSAO'
          Width = 76
        end
        object cxgrdbclmnTREI_TOTAL_ITEM: TcxGridDBColumn
          DataBinding.FieldName = 'TREI_TOTAL_ITEM'
          Styles.Content = cxstyl11
          Width = 104
        end
        object cxgrdCadastroDBTableView1TRE_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_DT_LANCAMENTO'
          Width = 136
        end
        object cxgrdCadastroDBTableView1TRE_EMPRESA_DESTINADA: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_EMPRESA_DESTINADA'
          Width = 99
        end
        object cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'EMP_FANTASIA'
          Width = 246
        end
        object cxgrdbclmnTIPM_DESCRICAO_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_DESCRICAO_ENT'
          Width = 172
        end
        object cxgrdbclmnTIPM_DESCRICAO_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'TIPM_DESCRICAO_SAI'
          Width = 172
        end
        object cxgrdCadastroDBTableView1TRE_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'TRE_USUARIO'
          Width = 67
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 181
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 458
      Width = 954
      ExplicitTop = 516
      ExplicitWidth = 950
      inherited acttb1: TActionToolBar
        Width = 952
        ExplicitWidth = 948
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 964
    Caption = 'Movimenta'#231#227'o de Transfer'#234'ncia de Estoque'
    ExplicitWidth = 960
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    object cxstyl11: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 11468799
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.440280844910000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
