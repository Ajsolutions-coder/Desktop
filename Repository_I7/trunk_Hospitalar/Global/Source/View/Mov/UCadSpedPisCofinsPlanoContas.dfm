inherited frmCadSpedPisCofinsPlanoContas: TfrmCadSpedPisCofinsPlanoContas
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 449
  ClientWidth = 884
  OnClose = FormClose
  ExplicitWidth = 900
  ExplicitHeight = 488
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 884
    Height = 449
    ExplicitWidth = 884
    ExplicitHeight = 449
    inherited pnlControles: TPanel
      Top = 357
      Width = 874
      ExplicitTop = 384
      ExplicitWidth = 874
      inherited btnFiltrar: TBitBtn
        Left = 494
        Top = 67
        ExplicitLeft = 494
        ExplicitTop = 67
      end
      inherited btnOpcoes: TcxButton
        Left = 489
        ExplicitLeft = 489
      end
      inherited btnVisualizar: TcxButton
        Left = 183
        LookAndFeel.SkinName = ''
        ExplicitLeft = 183
      end
      inherited btnIncluir: TcxButton
        Left = 285
        LookAndFeel.SkinName = ''
        ExplicitLeft = 285
      end
      inherited btnAlterar: TcxButton
        Left = 387
        LookAndFeel.SkinName = ''
        ExplicitLeft = 387
      end
      inherited btnExcluir: TcxButton
        Left = 477
        Top = 67
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 477
        ExplicitTop = 67
      end
      inherited btnCancelar: TcxButton
        Left = 438
        Top = 71
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 438
        ExplicitTop = 71
      end
      inherited btnImprimir: TcxButton
        Left = 494
        Top = 67
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 494
        ExplicitTop = 67
      end
      inherited btnSair: TcxButton
        Left = 591
        LookAndFeel.SkinName = ''
        ExplicitLeft = 591
      end
    end
    inherited pnlFiltro: TPanel
      Width = 874
      ExplicitTop = 5
      ExplicitWidth = 874
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 779
        Style.IsFontAssigned = True
        ExplicitLeft = 779
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 832
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 874
      Height = 301
      ExplicitWidth = 874
      ExplicitHeight = 287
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
      Top = 417
      Width = 874
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43111.457375775460000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
