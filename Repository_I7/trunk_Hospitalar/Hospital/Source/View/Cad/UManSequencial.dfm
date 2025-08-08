inherited frmManSequencial: TfrmManSequencial
  Caption = 'Manuten'#231#227'o Sequencial'
  ClientHeight = 175
  ClientWidth = 505
  ExplicitWidth = 511
  ExplicitHeight = 204
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 115
    Width = 505
    inherited btnCancelar: TcxButton
      Left = 301
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 200
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      Left = 402
      LookAndFeel.SkinName = ''
    end
  end
  inherited pnlDados: TPanel
    Width = 505
    Height = 115
    inherited pgcManutencao: TPageControl
      Width = 501
      Height = 111
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 493
          Height = 83
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 483
            Height = 73
            Align = alClient
            Caption = '| Dados |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 152
            ExplicitTop = -8
            ExplicitWidth = 185
            ExplicitHeight = 105
            object lbl36: TLabel
              Left = 10
              Top = 24
              Width = 32
              Height = 13
              Caption = 'Tabela'
              Color = clBtnFace
              FocusControl = dbedtSEQ_TABELA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              WordWrap = True
            end
            object lbl44: TLabel
              Left = 343
              Top = 24
              Width = 51
              Height = 13
              Caption = 'Sequencial'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtSEQ_TABELA: TcxDBTextEdit
              Left = 10
              Top = 40
              DataBinding.DataField = 'SEQ_TABELA'
              DataBinding.DataSource = DMSequencial.dsTB_SEQUENCIAL
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 0
              Width = 327
            end
            object dbedtSEQ_SEQUENCIAL: TJvDBCalcEdit
              Left = 343
              Top = 40
              Width = 130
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
              DisabledTextColor = clDefault
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              DataField = 'SEQ_SEQUENCIAL'
              DataSource = DMSequencial.dsTB_SEQUENCIAL
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 56
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 176
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 232
    Top = 368
    PixelsPerInch = 96
  end
end
