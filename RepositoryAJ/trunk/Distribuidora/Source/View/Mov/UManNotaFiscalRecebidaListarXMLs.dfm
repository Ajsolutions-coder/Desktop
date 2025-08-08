inherited FrmManNotaRecebidaListaXMLs: TFrmManNotaRecebidaListaXMLs
  Caption = 'Lista de XMLs para importa'#231#227'o'
  ClientHeight = 562
  ClientWidth = 1218
  ExplicitWidth = 1230
  ExplicitHeight = 600
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 502
    Width = 1218
    ExplicitTop = 501
    ExplicitWidth = 1214
    inherited btnCancelar: TcxButton
      Left = 913
      LookAndFeel.SkinName = ''
      ExplicitLeft = 909
    end
    inherited btnConfirmar: TcxButton
      Left = 1014
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1010
    end
    inherited btnFechar: TcxButton
      Left = 1115
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1111
    end
  end
  inherited pnlDados: TPanel
    Width = 1218
    Height = 502
    ExplicitWidth = 1214
    ExplicitHeight = 501
    inherited pgcManutencao: TPageControl
      Width = 1214
      Height = 498
      ExplicitWidth = 1210
      ExplicitHeight = 497
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1206
        ExplicitHeight = 470
        inherited pnlDadosPrincipais: TPanel
          Width = 1206
          Height = 470
          ExplicitWidth = 1202
          ExplicitHeight = 469
          object grpFiltro: TGroupBox
            Left = 2
            Top = 2
            Width = 1202
            Height = 53
            Align = alTop
            Caption = '| Pesquisa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1198
            DesignSize = (
              1202
              53)
            object edtFiltro: TcxTextEdit
              Left = 11
              Top = 23
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.OnChange = edtFiltroPropertiesChange
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitWidth = 1178
              Width = 1182
            end
          end
          object grpResultado: TGroupBox
            Left = 2
            Top = 55
            Width = 1202
            Height = 413
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| XMLs para Importa'#231#227'o|'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ParentBiDiMode = False
            ParentColor = False
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1198
            ExplicitHeight = 412
            object cxgrdXMLs: TcxGrid
              Left = 5
              Top = 21
              Width = 1192
              Height = 387
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 1188
              ExplicitHeight = 386
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMNotaFiscalRecebida.dsLISTAR_XMLS
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'XML_CHAVE_ACESSO'
                    Column = cxGridDBTableView1XML_CHAVE_ACESSO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'XML_VALOR_TOTAL'
                    Column = cxGridDBTableView1XML_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxGridDBTableView1XML_CHAVE_ACESSO: TcxGridDBColumn
                  DataBinding.FieldName = 'XML_CHAVE_ACESSO'
                  Width = 273
                end
                object cxGridDBTableView1XML_MODELO: TcxGridDBColumn
                  DataBinding.FieldName = 'XML_MODELO'
                  Width = 49
                end
                object cxGridDBTableView1XML_SERIE: TcxGridDBColumn
                  DataBinding.FieldName = 'XML_SERIE'
                  Width = 45
                end
                object cxGridDBTableView1XML_NUMERO: TcxGridDBColumn
                  DataBinding.FieldName = 'XML_NUMERO'
                  Width = 70
                end
                object cxGridDBTableView1XML_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'XML_VALOR_TOTAL'
                  Styles.Content = cxstylCor3
                  Width = 87
                end
                object cxGridDBTableView1EMI_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'EMI_NOME'
                  Width = 304
                end
                object cxGridDBTableView1EMI_CNPJ_CPF: TcxGridDBColumn
                  DataBinding.FieldName = 'EMI_CNPJ_CPF'
                  Width = 115
                end
                object cxGridDBTableView1EMI_CIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'EMI_CIDADE'
                  Width = 183
                end
                object cxGridDBTableView1EMI_UF: TcxGridDBColumn
                  DataBinding.FieldName = 'EMI_UF'
                  Width = 31
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 344
    Top = 464
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 456
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 456
    PixelsPerInch = 96
  end
end
