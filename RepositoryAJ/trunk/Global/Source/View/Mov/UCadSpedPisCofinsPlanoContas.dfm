inherited frmCadSpedPisCofinsPlanoContas: TfrmCadSpedPisCofinsPlanoContas
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 449
  ClientWidth = 884
  OnClose = FormClose
  ExplicitWidth = 900
  ExplicitHeight = 488
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 884
    Height = 408
    ExplicitWidth = 884
    ExplicitHeight = 408
    inherited pnlControles: TPanel
      Top = 295
      Width = 874
      ExplicitTop = 316
      ExplicitWidth = 874
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 409
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 409
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 874
      ExplicitWidth = 874
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
      end
      inherited edtFiltro: TcxTextEdit
        Left = 142
        ExplicitLeft = 142
        ExplicitWidth = 630
        Width = 630
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        Left = 710
        LookAndFeel.SkinName = ''
        ExplicitLeft = 494
        ExplicitTop = 67
      end
      inherited btnConfigura: TcxButton
        Left = 792
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 874
      Height = 238
      ExplicitWidth = 874
      ExplicitHeight = 260
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSpedPisCofinsPlanoContas.dsLISTA_PLANO_CONTAS
        object cxgrdCadastroDBTableView1SPCP_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'SPCP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 47
        end
        object cxgrdCadastroDBTableView1SPCP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'SPCP_ID'
          Width = 48
        end
        object cxgrdCadastroDBTableView1SPCP_DT_ALT: TcxGridDBColumn
          DataBinding.FieldName = 'SPCP_DT_ALT'
          Width = 82
        end
        object cxgrdCadastroDBTableView1SPCP_COD_NAT_CC: TcxGridDBColumn
          Caption = 'Natureza'
          DataBinding.FieldName = 'SPCP_COD_NAT_CC'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items = <
            item
              Description = 'CONTAS DE ATIVO'
              ImageIndex = 0
              Value = '01'
            end
            item
              Description = 'CONTAS DE PASSIVO'
              Value = '02'
            end
            item
              Description = 'PATRIMONIO LIQUIDO'
              Value = '03'
            end
            item
              Description = 'CONTAS DE RESULTADO'
              Value = '04'
            end
            item
              Description = 'CONTAS DE COMPENSACAO'
              Value = '05'
            end
            item
              Description = 'OUTRAS'
              Value = '09'
            end>
          Width = 136
        end
        object cxgrdCadastroDBTableView1SPCP_IND_CTA: TcxGridDBColumn
          Caption = 'Tipo'
          DataBinding.FieldName = 'SPCP_IND_CTA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items = <
            item
              Description = 'ANALITICA'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'SINTETICA'
              Value = 'S'
            end>
          Width = 82
        end
        object cxgrdCadastroDBTableView1SPCP_NIVEL: TcxGridDBColumn
          Caption = 'N'#237'vel'
          DataBinding.FieldName = 'SPCP_NIVEL'
          Width = 43
        end
        object cxgrdCadastroDBTableView1SPCP_COD_CTA: TcxGridDBColumn
          DataBinding.FieldName = 'SPCP_COD_CTA'
          Width = 119
        end
        object cxgrdCadastroDBTableView1SPCP_NOME_CTA: TcxGridDBColumn
          DataBinding.FieldName = 'SPCP_NOME_CTA'
          Width = 283
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 355
      Width = 874
      ExplicitTop = 376
      ExplicitWidth = 874
    end
    inherited pgbStatus: TcxProgressBar
      Top = 382
      ExplicitHeight = 21
      Width = 874
    end
  end
  inherited pnlTitulo: TPanel
    Width = 884
    Caption = 'Cadastro Plano de Contas Cont'#225'beis - Registro 0500'
    ExplicitWidth = 884
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43111.457375775460000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited tmrPesquisa: TTimer
    OnTimer = nil
  end
end
