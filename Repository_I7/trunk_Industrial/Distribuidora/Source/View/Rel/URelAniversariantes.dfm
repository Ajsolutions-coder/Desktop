inherited frmRelAniversariantes: TfrmRelAniversariantes
  Caption = 'Relat'#243'rio de Aniversariantes'
  ClientHeight = 152
  ClientWidth = 356
  OnClose = FormClose
  ExplicitWidth = 362
  ExplicitHeight = 181
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 106
    Width = 356
    ExplicitTop = 146
    ExplicitWidth = 356
    inherited btnCancelar: TBitBtn
      Left = 95
      ExplicitLeft = 95
    end
    inherited btnConfirmar: TBitBtn
      Left = 223
      OnClick = btnConfirmarClick
      ExplicitLeft = 223
    end
  end
  inherited pnlDados: TPanel
    Width = 356
    Height = 106
    ExplicitWidth = 356
    ExplicitHeight = 146
    inherited pgcManutencao: TPageControl
      Width = 352
      Height = 102
      ExplicitWidth = 352
      ExplicitHeight = 142
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 344
        ExplicitHeight = 114
        inherited pnlFiltros: TPanel
          Width = 344
          Height = 74
          ExplicitWidth = 344
          ExplicitHeight = 114
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 130
            Top = 3
            Width = 205
            Height = 67
            Caption = '| Informe o Per'#237'odo Desejado |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            object lbl1: TLabel
              Left = 10
              Top = 19
              Width = 53
              Height = 13
              Caption = 'Data Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 105
              Top = 19
              Width = 48
              Height = 13
              Caption = 'Data Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDataInicial: TJvDateEdit
              Left = 10
              Top = 37
              Width = 89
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
              Left = 105
              Top = 37
              Width = 89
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
          object grpStatus: TGroupBox
            AlignWithMargins = True
            Left = 7
            Top = 3
            Width = 118
            Height = 67
            Caption = '| Status |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cbbStatus: TJvComboBox
              Left = 10
              Top = 37
              Width = 97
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
                'ATIVOS'
                'INATIVOS')
              ItemIndex = 0
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 344
        ExplicitHeight = 114
        inherited pnlConfRDPrint: TPanel
          Width = 344
          Height = 74
          ExplicitWidth = 344
          ExplicitHeight = 114
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 105
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 184
    Top = 105
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 224
    Top = 105
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 288
    Top = 104
  end
end
