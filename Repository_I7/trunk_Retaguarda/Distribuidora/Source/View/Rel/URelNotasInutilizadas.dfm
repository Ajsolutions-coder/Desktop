inherited frmRelNotasInutilizadas: TfrmRelNotasInutilizadas
  Caption = 'Listagem NF-e/NFC-e Inutilizadas'
  ClientHeight = 154
  ClientWidth = 475
  ExplicitWidth = 491
  ExplicitHeight = 193
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 94
    Width = 475
    ExplicitTop = 109
    ExplicitWidth = 479
    inherited btnCancelar: TBitBtn
      Left = 221
      ExplicitLeft = 221
    end
    inherited btnConfirmar: TBitBtn
      Left = 346
      OnClick = btnConfirmarClick
      ExplicitLeft = 346
    end
  end
  inherited pnlDados: TPanel
    Width = 475
    Height = 94
    ExplicitWidth = 479
    ExplicitHeight = 109
    inherited pgcManutencao: TPageControl
      Width = 475
      Height = 91
      ExplicitWidth = 475
      ExplicitHeight = 105
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 467
        ExplicitHeight = 63
        inherited pnlFiltros: TPanel
          Width = 467
          Height = 63
          ExplicitWidth = 467
          ExplicitHeight = 77
          object grpTipoNfe: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 110
            Height = 53
            Align = alLeft
            Caption = '| Tipo Dcto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 67
            object cbbTipoNota: TJvComboBox
              Left = 10
              Top = 32
              Width = 89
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
              Text = 'TODAS'
              Items.Strings = (
                'TODAS'
                'NF-E'
                'NFC-E')
              ItemIndex = 0
            end
          end
          object grpDataEmissao: TGroupBox
            AlignWithMargins = True
            Left = 229
            Top = 5
            Width = 229
            Height = 52
            Align = alClient
            Caption = '| Data Emiss'#227'o / Entrada |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 233
            ExplicitHeight = 67
            object lbl4: TLabel
              Left = 10
              Top = 23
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
            object lbl5: TLabel
              Left = 119
              Top = 23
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
            object edtEmissaoInicial: TJvDateEdit
              Left = 10
              Top = 39
              Width = 104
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
            object edtEmissaoFinal: TJvDateEdit
              Left = 119
              Top = 39
              Width = 104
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
          object grpSerie: TGroupBox
            AlignWithMargins = True
            Left = 121
            Top = 5
            Width = 102
            Height = 52
            Align = alLeft
            Caption = '| S'#233'rie |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitHeight = 67
            object edtNumeroSerie: TcxTextEdit
              Left = 10
              Top = 32
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 82
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 463
        ExplicitHeight = 62
        inherited pnlConfRDPrint: TPanel
          Width = 467
          Height = 77
          ExplicitWidth = 358
          ExplicitHeight = 77
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
