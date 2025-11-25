inherited FrmMovParteDiaria: TFrmMovParteDiaria
  Caption = 'Movimenta'#231#227'o Parte Di'#225'rias'
  OnClose = FormClose
  ExplicitWidth = 970
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited cxgrdCadastro: TcxGrid
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMParteDiaria.dsLISTA_ParteDiaria
        object cxgrdCadastroDBTableView1PTD_NR_CONTROLE: TcxGridDBColumn
          Caption = 'N'#250'mero'
          DataBinding.FieldName = 'PTD_NR_CONTROLE'
        end
        object cxgrdCadastroDBTableView1PTD_EMISSAO: TcxGridDBColumn
          Caption = 'Emiss'#227'o'
          DataBinding.FieldName = 'PTD_EMISSAO'
          Width = 80
        end
        object cxgrdCadastroDBTableView1PTD_CLIENTE: TcxGridDBColumn
          Caption = 'Cod_Cli'
          DataBinding.FieldName = 'PTD_CLIENTE'
          Width = 40
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Cliente'
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 230
        end
        object cxgrdCadastroDBTableView1PTD_OBRA: TcxGridDBColumn
          Caption = 'Cod_Obra'
          DataBinding.FieldName = 'PTD_OBRA'
          Width = 40
        end
        object cxgrdCadastroDBTableView1OBR_ENDERECO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Obra'
          DataBinding.FieldName = 'OBR_ENDERECO'
          Width = 230
        end
        object cxgrdCadastroDBTableView1PTD_VEICULO: TcxGridDBColumn
          Caption = 'Cod_vei'
          DataBinding.FieldName = 'PTD_VEICULO'
          Width = 40
        end
        object cxgrdCadastroDBTableView1VEI_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Ve'#237'culo'
          DataBinding.FieldName = 'VEI_DESCRICAO'
          Width = 230
        end
        object cxgrdCadastroDBTableView1PTD_TRANSPORTADOR: TcxGridDBColumn
          Caption = 'Motorista'
          DataBinding.FieldName = 'PTD_TRANSPORTADOR'
          Width = 130
        end
        object cxgrdCadastroDBTableView1PTD_TIPO: TcxGridDBColumn
          Caption = 'Servi'#231'o'
          DataBinding.FieldName = 'PTD_TIPO'
          Width = 80
        end
        object cxgrdCadastroDBTableView1PTD_OBSERVACAO: TcxGridDBColumn
          Caption = 'Observa'#231#227'o'
          DataBinding.FieldName = 'PTD_OBSERVACAO'
        end
        object cxgrdCadastroDBTableView1PTD_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'PTD_STATUS'
          Width = 80
        end
        object cxgrdCadastroDBTableView1PTD_DATA_BAIXA: TcxGridDBColumn
          Caption = 'Data Baixa'
          DataBinding.FieldName = 'PTD_DATA_BAIXA'
          Width = 80
        end
        object cxgrdCadastroDBTableView1PTD_HORA_BAIXA: TcxGridDBColumn
          Caption = 'Hora Baixa'
          DataBinding.FieldName = 'PTD_HORA_BAIXA'
          Width = 80
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43484.411057951390000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
