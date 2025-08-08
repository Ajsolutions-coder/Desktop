inherited frmManFecharCaixa: TfrmManFecharCaixa
  Caption = 'Fechamento de Caixa'
  ClientHeight = 514
  ClientWidth = 826
  ExplicitWidth = 832
  ExplicitHeight = 543
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 468
    Width = 826
    ExplicitTop = 545
    ExplicitWidth = 826
    inherited btnFechar: TBitBtn
      Left = 694
      ExplicitLeft = 694
    end
    inherited btnConfirmar: TBitBtn
      Left = 693
      ExplicitLeft = 693
    end
    inherited btnCancelar: TBitBtn
      Left = 565
      ExplicitLeft = 565
    end
  end
  inherited pnlDados: TPanel
    Width = 826
    Height = 468
    ExplicitWidth = 826
    ExplicitHeight = 545
    inherited pgcManutencao: TPageControl
      Width = 822
      Height = 464
      ExplicitWidth = 822
      ExplicitHeight = 541
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Dados do Fechamento de Caixa'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 814
        ExplicitHeight = 513
        inherited pnlDadosPrincipais: TPanel
          Width = 814
          Height = 436
          ExplicitWidth = 814
          ExplicitHeight = 513
          object pnlPai: TPanel
            Left = 2
            Top = 2
            Width = 810
            Height = 119
            Align = alTop
            TabOrder = 0
          end
          object pnlFilho: TPanel
            Left = 2
            Top = 121
            Width = 810
            Height = 312
            Align = alTop
            TabOrder = 1
            object cxgrdPagamentos: TcxGrid
              Left = 1
              Top = 1
              Width = 808
              Height = 310
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMFecharCaixa.dsTB_FX_CAIXA
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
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
    Left = 312
    Top = 568
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 216
    Top = 560
    PixelsPerInch = 96
  end
end
