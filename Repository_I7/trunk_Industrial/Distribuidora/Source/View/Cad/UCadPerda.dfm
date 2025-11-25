inherited FrmCadPerdas: TFrmCadPerdas
  Caption = 'Sistema de Gest'#227'o - Movimenta'#231#227'o'
  ClientWidth = 987
  ExplicitTop = -110
  ExplicitWidth = 993
  ExplicitHeight = 620
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 987
    inherited pnlControles: TPanel
      Width = 977
      ExplicitTop = 532
      ExplicitWidth = 977
      inherited btnFiltrar: TBitBtn
        Left = 193
        ExplicitLeft = 193
      end
      inherited btnVisualizar: TBitBtn
        Left = 294
        ExplicitLeft = 294
      end
      inherited btnIncluir: TBitBtn
        Left = 395
        ExplicitLeft = 395
      end
      inherited btnAlterar: TBitBtn
        Left = 496
        ExplicitLeft = 496
      end
      inherited btnExcluir: TBitBtn
        Left = 597
        ExplicitLeft = 597
      end
      inherited btnCancelar: TBitBtn
        Top = 80
        Enabled = False
        Visible = False
        ExplicitTop = 80
      end
      inherited btnImprimir: TBitBtn
        Left = 698
        ExplicitLeft = 698
      end
      inherited btnSair: TBitBtn
        Left = 799
        ExplicitLeft = 799
      end
    end
    inherited pnlFiltro: TPanel
      Width = 977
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
        ExplicitWidth = 165
        Width = 165
      end
      inherited edtFiltro: TcxTextEdit
        Left = 184
        ExplicitLeft = 184
        ExplicitWidth = 501
        Width = 694
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 882
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 977
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMPerca.dsLISTA_PERDA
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
    inherited pnlTitulo: TPanel
      Width = 977
      Caption = 'Movimenta'#231#227'o de Perdas (Quebra/Uso Consumo)'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
