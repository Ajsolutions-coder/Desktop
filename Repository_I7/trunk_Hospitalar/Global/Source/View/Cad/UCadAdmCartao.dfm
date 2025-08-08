inherited frmCadAdmCartao: TfrmCadAdmCartao
  Caption = ''
  ClientHeight = 516
  ClientWidth = 962
  ExplicitWidth = 978
  ExplicitHeight = 555
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 962
    Height = 516
    ExplicitWidth = 962
    ExplicitHeight = 516
    inherited pnlControles: TPanel
      Top = 451
      Width = 952
      ExplicitTop = 451
      ExplicitWidth = 952
      inherited btnFiltrar: TBitBtn
        Top = 80
        Enabled = False
        Visible = False
        ExplicitTop = 80
      end
      inherited btnVisualizar: TBitBtn
        Left = 123
        ExplicitLeft = 123
      end
      inherited btnIncluir: TBitBtn
        Left = 224
        ExplicitLeft = 224
      end
      inherited btnAlterar: TBitBtn
        Left = 325
        ExplicitLeft = 325
      end
      inherited btnExcluir: TBitBtn
        Left = 426
        ExplicitLeft = 426
      end
      inherited btnCancelar: TBitBtn
        Top = 80
        Enabled = False
        Visible = False
        ExplicitTop = 80
      end
      inherited btnImprimir: TBitBtn
        Left = 527
        ExplicitLeft = 527
      end
      inherited btnSair: TBitBtn
        Left = 729
        ExplicitLeft = 729
      end
      inherited btnOpcoes: TcxButton
        Left = 628
        ExplicitLeft = 628
      end
    end
    inherited pnlFiltro: TPanel
      Width = 952
      ExplicitWidth = 952
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CNPJ'
          'RAZ'#195'O SOCIAL'
          'NOME FANTASIA')
        Text = 'CNPJ'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 708
        Width = 708
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 857
        Style.IsFontAssigned = True
        ExplicitLeft = 857
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 952
      Height = 354
      ExplicitWidth = 952
      ExplicitHeight = 354
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMAdmCartao.dsLISTA_ADM_CARTAO
        object gridItensDBTableView1CadastroDBTableView1ADMC_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'ADMC_STATUS'
          Width = 43
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_CNPJ: TcxGridDBColumn
          Caption = 'CNPJ'
          DataBinding.FieldName = 'ADMC_CNPJ'
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_RAZAO_SOCIAL: TcxGridDBColumn
          Caption = 'Raz'#227'o Social'
          DataBinding.FieldName = 'ADMC_RAZAO_SOCIAL'
          Width = 493
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_NOME_FANTASIA: TcxGridDBColumn
          Caption = 'Nome Fantasia'
          DataBinding.FieldName = 'ADMC_NOME_FANTASIA'
          Width = 266
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 952
      Caption = 'Cadastro de Administradora de Cart'#227'o de Cr'#233'dito'
      ExplicitWidth = 952
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 520
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 520
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 520
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44076.662152349530000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
