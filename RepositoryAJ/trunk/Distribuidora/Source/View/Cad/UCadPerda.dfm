inherited FrmCadPerdas: TFrmCadPerdas
  ClientHeight = 598
  ClientWidth = 983
  ExplicitWidth = 999
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 983
    Height = 557
    ExplicitWidth = 983
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 973
      ExplicitTop = 493
      ExplicitWidth = 977
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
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
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 973
      ExplicitWidth = 973
      inherited lb1: TLabel
        Left = 13
        ExplicitLeft = 13
      end
      inherited lb2: TLabel
        Left = 184
        ExplicitLeft = 184
      end
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O'
          'N'#218'MERO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 13
        ExplicitWidth = 161
        Width = 161
      end
      inherited edtFiltro: TcxTextEdit
        Left = 184
        ExplicitLeft = 184
        ExplicitWidth = 694
        Width = 694
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 930
        LookAndFeel.SkinName = ''
        ExplicitLeft = 895
      end
      inherited btnFiltrar: TcxButton
        Left = 890
        LookAndFeel.SkinName = ''
        ExplicitLeft = 193
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 973
      Height = 414
      ExplicitWidth = 977
      ExplicitHeight = 388
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        object cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_STATUS'
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object cxgrdCadastroDBTableView1PRD_DT_EMISSAO: TcxGridDBColumn
          Caption = 'Dt. Emiss'#227'o'
          DataBinding.FieldName = 'PRD_DT_EMISSAO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn
          Caption = 'C'#243'digo'
          DataBinding.FieldName = 'PRD_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object cxgrdCadastroDBTableView1PRD_PRODUTO: TcxGridDBColumn
          Caption = 'C'#243'd. Produto'
          DataBinding.FieldName = 'PRD_PRODUTO'
          HeaderAlignmentHorz = taRightJustify
          Width = 72
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
        end
        object cxgrdCadastroDBTableView1PRD_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_TIPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 27
        end
        object cxgrdCadastroDBTableView1PRD_QUANTIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_QUANTIDADE'
          HeaderAlignmentHorz = taRightJustify
          Width = 66
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 465
      Width = 973
      ExplicitTop = 466
      ExplicitWidth = 977
    end
  end
  inherited pnlTitulo: TPanel
    Width = 983
    Caption = 'Movimenta'#231#227'o de Perdas (Quebra/Uso Consumo)'
    ExplicitWidth = 987
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 45488.916060775460000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
