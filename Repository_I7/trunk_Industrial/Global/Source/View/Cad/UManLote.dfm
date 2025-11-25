inherited frmManLote: TfrmManLote
  Caption = 'Manuten'#231#227'o de Lote'
  ClientHeight = 200
  ClientWidth = 374
  ExplicitWidth = 380
  ExplicitHeight = 229
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 154
    Width = 374
    ExplicitTop = 154
    ExplicitWidth = 374
    inherited btnFechar: TBitBtn
      Left = 241
      ExplicitLeft = 241
    end
    inherited btnCancelar: TBitBtn
      Left = 116
      ExplicitLeft = 116
    end
    inherited btnConfirmar: TBitBtn
      Left = 241
      ExplicitLeft = 241
    end
  end
  inherited pnlDados: TPanel
    Width = 374
    Height = 154
    ExplicitWidth = 374
    ExplicitHeight = 154
    inherited pgcManutencao: TPageControl
      Width = 370
      Height = 150
      ExplicitWidth = 370
      ExplicitHeight = 150
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 362
        ExplicitHeight = 122
        inherited pnlDadosPrincipais: TPanel
          Width = 362
          Height = 122
          ExplicitWidth = 362
          ExplicitHeight = 122
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 352
            Height = 112
            Align = alClient
            Caption = '| Dados do Lote |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl29: TLabel
              Left = 10
              Top = 22
              Width = 76
              Height = 13
              Caption = 'N'#250'mero do Lote'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl44: TLabel
              Left = 206
              Top = 22
              Width = 63
              Height = 13
              Caption = 'Qtde no Lote'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl30: TLabel
              Left = 10
              Top = 68
              Width = 78
              Height = 13
              Caption = 'Data Fabrica'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 108
              Top = 68
              Width = 81
              Height = 13
              Caption = 'Data de Validade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 206
              Top = 68
              Width = 103
              Height = 13
              Caption = 'C'#243'digo de Agrega'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtLOT_NUMERO: TcxDBTextEdit
              Left = 10
              Top = 38
              DataBinding.DataField = 'LOT_NUMERO'
              DataBinding.DataSource = DMLote.dsTB_LOTE
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.MaxLength = 14
              Properties.ReadOnly = False
              TabOrder = 0
              Width = 190
            end
            object dbedtLOT_QUANTIDADE: TJvDBCalcEdit
              Left = 206
              Top = 38
              Width = 136
              Height = 21
              Color = clCream
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
              DataField = 'LOT_QUANTIDADE'
              DataSource = DMLote.dsTB_LOTE
            end
            object dbedtLOT_DT_FABRICACAO: TJvDBDateEdit
              Left = 10
              Top = 84
              Width = 92
              Height = 21
              DataField = 'LOT_DT_FABRICACAO'
              DataSource = DMLote.dsTB_LOTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clBlack
            end
            object dbedtLOT_DT_VALIDADE: TJvDBDateEdit
              Left = 108
              Top = 84
              Width = 92
              Height = 21
              DataField = 'LOT_DT_VALIDADE'
              DataSource = DMLote.dsTB_LOTE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
              DisabledTextColor = clBlack
            end
            object dbedtLOT_COD_AGREGACAO: TcxDBTextEdit
              Left = 206
              Top = 84
              DataBinding.DataField = 'LOT_COD_AGREGACAO'
              DataBinding.DataSource = DMLote.dsTB_LOTE
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.MaxLength = 14
              Properties.ReadOnly = False
              TabOrder = 4
              Width = 136
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 240
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 176
    Top = 400
    PixelsPerInch = 96
  end
end
