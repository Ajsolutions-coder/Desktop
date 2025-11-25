inherited frmRelConcilicacaoBancaria: TfrmRelConcilicacaoBancaria
  Caption = 'Relat'#243'rio Movimenta'#231#227'o Banc'#225'ria'
  ClientHeight = 166
  ClientWidth = 418
  ExplicitWidth = 424
  ExplicitHeight = 195
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 120
    Width = 418
    ExplicitTop = 120
    ExplicitWidth = 418
    inherited btnCancelar: TBitBtn
      Left = 157
      ExplicitLeft = 157
    end
    inherited btnConfirmar: TBitBtn
      Left = 285
      OnClick = btnConfirmarClick
      ExplicitLeft = 285
    end
    object chkBoletos: TCheckBox
      Left = 8
      Top = 14
      Width = 97
      Height = 17
      Caption = 'Listar Boletos'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
  end
  inherited pnlDados: TPanel
    Width = 418
    Height = 120
    ExplicitWidth = 418
    ExplicitHeight = 120
    inherited pgcManutencao: TPageControl
      Width = 414
      Height = 116
      ExplicitWidth = 414
      ExplicitHeight = 116
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 406
        ExplicitHeight = 88
        inherited pnlFiltros: TPanel
          Width = 406
          Height = 88
          ExplicitWidth = 406
          ExplicitHeight = 88
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 402
            Height = 84
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpTipoMovimento: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 125
              Height = 70
              Align = alLeft
              Caption = '| Tipo Movimento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbTipoMovimento: TJvComboBox
                Left = 10
                Top = 32
                Width = 105
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'RECEITAS'
                  'DESPESAS')
                ItemIndex = 0
              end
            end
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 138
              Top = 7
              Width = 257
              Height = 70
              Align = alClient
              Caption = '| Periodo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl9: TLabel
                Left = 10
                Top = 20
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl10: TLabel
                Left = 131
                Top = 20
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 35
                Width = 115
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 131
                Top = 35
                Width = 115
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 406
        ExplicitHeight = 88
        inherited pnlConfRDPrint: TPanel
          Width = 406
          Height = 88
          ExplicitWidth = 406
          ExplicitHeight = 88
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 528
    Top = 280
  end
end
