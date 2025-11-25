inherited FrmManVeiculoManutencao: TFrmManVeiculoManutencao
  Caption = 'Cadastro de Manuten'#231#227'o de Ve'#237'culos'
  ClientHeight = 333
  ClientWidth = 486
  ExplicitWidth = 492
  ExplicitHeight = 362
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 287
    Width = 486
    ExplicitTop = 287
    ExplicitWidth = 486
    inherited btnFechar: TBitBtn
      Left = 354
      ExplicitLeft = 354
    end
    inherited btnCancelar: TBitBtn
      Left = 225
      ExplicitLeft = 225
    end
    inherited btnConfirmar: TBitBtn
      Left = 353
      ExplicitLeft = 353
    end
  end
  inherited pnlDados: TPanel
    Width = 486
    Height = 287
    ExplicitWidth = 486
    ExplicitHeight = 287
    inherited pgcManutencao: TPageControl
      Width = 482
      Height = 283
      ExplicitWidth = 482
      ExplicitHeight = 283
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 474
        ExplicitHeight = 255
        inherited pnlDadosPrincipais: TPanel
          Width = 474
          Height = 255
          ExplicitWidth = 474
          ExplicitHeight = 255
          object Label2: TLabel
            Left = 9
            Top = 52
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtVEIM_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 10
            Top = 10
            Width = 49
            Height = 13
            Caption = 'Sequ'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl45: TLabel
            Left = 346
            Top = 10
            Width = 101
            Height = 13
            Caption = 'Valor da Manuten'#231#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl46: TLabel
            Left = 223
            Top = 10
            Width = 65
            Height = 13
            Caption = 'Km do Ve'#237'culo'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label6: TLabel
            Left = 101
            Top = 10
            Width = 85
            Height = 13
            Caption = 'Data Manuten'#231#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtVEIM_DESCRICAO: TcxDBTextEdit
            Left = 9
            Top = 68
            DataBinding.DataField = 'VEIM_DESCRICAO'
            DataBinding.DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
            Properties.CharCase = ecUpperCase
            TabOrder = 4
            Width = 454
          end
          object dbedtVEIM_SEQUENCIA: TcxDBTextEdit
            Left = 9
            Top = 26
            DataBinding.DataField = 'VEIM_SEQUENCIA'
            DataBinding.DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clBlack
            TabOrder = 0
            Width = 86
          end
          object dbedtVEIM_KM_VEICULO: TJvDBCalcEdit
            Left = 223
            Top = 26
            Width = 117
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            DecimalPlacesAlwaysShown = True
            DataField = 'VEIM_KM_VEICULO'
            DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
          end
          object dbedtVEIM_VALOR: TJvDBCalcEdit
            Left = 346
            Top = 26
            Width = 117
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            DecimalPlacesAlwaysShown = True
            DataField = 'VEIM_VALOR'
            DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
          end
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 96
            Width = 464
            Height = 154
            Align = alBottom
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 5
            object dbmmoVEIM_OBSERVACAO: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'VEIM_OBSERVACAO'
              DataBinding.DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 131
              Width = 454
            end
          end
          object dbedtVEIM_DT_MANUTENCAO: TJvDBDateEdit
            Left = 101
            Top = 26
            Width = 116
            Height = 21
            DataField = 'VEIM_DT_MANUTENCAO'
            DataSource = DMVeiculo.dsTB_VEICULO_MANUTENCAO
            DefaultToday = True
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 64
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
