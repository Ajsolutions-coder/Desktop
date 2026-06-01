inherited frmMovManifestoEletronico: TfrmMovManifestoEletronico
  Caption = 'MDF-e'
  ClientHeight = 614
  ClientWidth = 1184
  ExplicitWidth = 1200
  ExplicitHeight = 653
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1184
    Height = 573
    ExplicitWidth = 1184
    ExplicitHeight = 573
    inherited pnlControles: TPanel
      Top = 508
      Width = 1174
      ExplicitTop = 508
      ExplicitWidth = 1174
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
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 611
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 8
        Visible = False
        ExplicitLeft = 510
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 712
        TabOrder = 7
      end
      inherited btnSair: TcxButton
        Left = 812
        LookAndFeel.SkinName = ''
        TabOrder = 5
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
        TabOrder = 6
      end
      object btnMDF: TcxButton
        Left = 409
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'MDFe [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 109
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnMDFClick
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1174
      ExplicitWidth = 1174
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 112
        Width = 112
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1071
        ExplicitLeft = 1071
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 398
        Width = 398
      end
      inherited btnConfigura: TcxButton
        Left = 1131
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1131
      end
      inherited btnFiltrar: TcxButton
        Left = 1091
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1091
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1174
      Height = 406
      ExplicitWidth = 1174
      ExplicitHeight = 406
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMManifestoEletronico.dsLISTA_MANIFESTO
        object cxgrdbclmnCadastroDBTableView1MAN_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'DIGITADA'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'TRANSMITIDA'
              ImageIndex = 1
              Value = 'T'
            end
            item
              Description = 'CANCELADA'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'ENCERRADA'
              ImageIndex = 4
              Value = 'E'
            end
            item
              Description = 'GERADA'
              ImageIndex = 5
              Value = 'G'
            end
            item
              Description = 'PENDENTE DE RETONRO'
              ImageIndex = 6
              Value = 'P'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdbclmnCadastroDBTableView1MAN_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_ID'
        end
        object cxgrdbclmnCadastroDBTableView1MAN_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_NUMERO'
        end
        object cxgrdbclmnCadastroDBTableView1MAN_MODELO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_MODELO'
          Width = 51
        end
        object cxgrdbclmnCadastroDBTableView1MAN_SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_SERIE'
          Width = 30
        end
        object cxgrdbclmnCadastroDBTableView1VEI_PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_PLACA'
          Width = 66
        end
        object cxgrdbclmnCadastroDBTableView1MAN_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_DT_EMISSAO'
          Width = 76
        end
        object cxgrdbclmnCadastroDBTableView1MAN_UF_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_UF_INICIO'
          Width = 54
        end
        object cxgrdbclmnCadastroDBTableView1MAN_UF_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_UF_TERMINO'
          Width = 54
        end
        object cxgrdbclmnCadastroDBTableView1MAN_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_PESO_BRUTO'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1MAN_VALOR_CARGA: TcxGridDBColumn
          DataBinding.FieldName = 'MAN_VALOR_CARGA'
          Width = 80
        end
        object cxgrdbclmnCadastroDBTableView1MEM_CHAVE_ACESSO: TcxGridDBColumn
          DataBinding.FieldName = 'MEM_CHAVE_ACESSO'
          Width = 333
        end
        object cxgrdbclmnCadastroDBTableView1MEM_PROTOCOLO_AUT: TcxGridDBColumn
          DataBinding.FieldName = 'MEM_PROTOCOLO_AUT'
          Width = 104
        end
        object cxgrdbclmnCadastroDBTableView1MEM_DATA_HORA_TRANS: TcxGridDBColumn
          DataBinding.FieldName = 'MEM_DATA_HORA_TRANS'
          Width = 131
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 481
      Width = 1174
      ExplicitTop = 481
      ExplicitWidth = 1174
      inherited acttb1: TActionToolBar
        Width = 1172
        ExplicitWidth = 1172
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 457
      ExplicitTop = 457
      ExplicitWidth = 1174
      ExplicitHeight = 24
      Width = 1174
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1184
    Caption = 'Movimenta'#231#227'o de Manifesto Eletr'#244'nico de Carga'
    ExplicitWidth = 1184
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 592
    Top = 626
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 784
    Top = 626
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 888
    Top = 626
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 1016
    Top = 626
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439913159720000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 688
    Top = 626
  end
end
