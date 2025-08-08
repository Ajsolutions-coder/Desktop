inherited frmMovBorderoCobranca: TfrmMovBorderoCobranca
  Caption = 'Border'#244' de Cobran'#231'a'
  ClientWidth = 943
  OnClose = FormClose
  ExplicitWidth = 955
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 943
    ExplicitWidth = 939
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Top = 441
      Width = 933
      ExplicitTop = 440
      ExplicitWidth = 929
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 207
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 207
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 933
      ExplicitWidth = 929
      inherited lb1: TLabel
        Left = 5
        ExplicitLeft = 5
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 8
        Width = 12
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 157
        Width = 161
      end
      inherited btnFiltrar: TcxButton
        Left = 769
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 765
      end
      inherited btnConfigura: TcxButton
        Left = 851
        LookAndFeel.SkinName = ''
        ExplicitLeft = 847
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 933
      Height = 384
      ExplicitWidth = 933
      ExplicitHeight = 387
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBorderoCobranca.dsLISTA_BORDERO_COB
        object cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ABERTO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'FATURADO'
              ImageIndex = 1
              Value = 'F'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'BOLETO'
              ImageIndex = 3
              Value = 'B'
            end
            item
              Description = 'E-MAIL'
              ImageIndex = 6
              Value = 'E'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_ID'
          Width = 71
        end
        object cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_DT_LANCAMENTO'
          Width = 211
        end
        object cxgrdCadastroDBTableView1BDC_MES: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_MES'
          Width = 185
        end
        object cxgrdCadastroDBTableView1BDC_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_ANO'
        end
        object cxgrdCadastroDBTableView1BDC_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'BDC_VALOR'
        end
        object cxgrdCadastroDBTableView1USU_LOGIN: TcxGridDBColumn
          DataBinding.FieldName = 'USU_LOGIN'
          Width = 200
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 525
      Width = 933
      ExplicitTop = 524
      ExplicitWidth = 929
      inherited acttb1: TActionToolBar
        Width = 931
        ExplicitWidth = 927
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 501
      ExplicitTop = 500
      ExplicitWidth = 929
      ExplicitHeight = 24
      Width = 933
    end
  end
  inherited pnlTitulo: TPanel
    Width = 943
    Caption = 'Movimenta'#231#227'o de Border'#244' de Cobran'#231'a'
    ExplicitWidth = 939
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.440300173610000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
