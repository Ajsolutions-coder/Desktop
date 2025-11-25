inherited frmManSetorMov: TfrmManSetorMov
  Caption = 'Manuten'#231#227'o de Setor de Movimenta'#231#227'o'
  ClientHeight = 150
  ExplicitWidth = 639
  ExplicitHeight = 179
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 104
    ExplicitTop = 104
  end
  inherited pnlDados: TPanel
    Height = 104
    ExplicitHeight = 104
    inherited pgcManutencao: TPageControl
      Height = 100
      ExplicitHeight = 100
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 72
        inherited pnlDadosPrincipais: TPanel
          Height = 72
          ExplicitHeight = 72
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 62
            Align = alClient
            Caption = '| Dados |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 18
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 152
              Top = 18
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtTIPM_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 72
              Top = 18
              Width = 31
              Height = 13
              Caption = 'Status'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtTIPM_DESCRICAO: TcxDBTextEdit
              Left = 152
              Top = 34
              DataBinding.DataField = 'TIPM_DESCRICAO'
              DataBinding.DataSource = DMSetorMov.dsTB_SETOR_MOV
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 449
            end
            object dbedtTIPM_ID: TcxDBTextEdit
              Left = 10
              Top = 34
              DataBinding.DataField = 'TIPM_ID'
              DataBinding.DataSource = DMSetorMov.dsTB_SETOR_MOV
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 56
            end
            object dbcbbTIPM_STATUS: TJvDBComboBox
              Left = 72
              Top = 34
              Width = 74
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'TIPM_STATUS'
              DataSource = DMSetorMov.dsTB_SETOR_MOV
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
        end
      end
      object tsEmpresaCopia: TTabSheet
        Caption = 'Informar a empresa que o setor ir'#225' movimentar'
        ImageIndex = 1
        object pnlEmpresa: TPanel
          Left = 0
          Top = 0
          Width = 621
          Height = 72
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 62
            Align = alClient
            Caption = '| Empresa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object dbcbbTIPM_EMPRESA_COPIA: TcxDBLookupComboBox
              Left = 10
              Top = 28
              DataBinding.DataField = 'TIPM_EMPRESA_COPIA'
              DataBinding.DataSource = DMSetorMov.dsTB_SETOR_MOV
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMSetorMov.dsPESQUISA_EMPRESA
              TabOrder = 0
              Width = 591
            end
          end
        end
      end
      object tsPrecoUsar: TTabSheet
        Caption = 'Informar o Pre'#231'o que ser'#225' usado nas transfer'#234'ncias'
        ImageIndex = 2
        object pnlEmpresa1: TPanel
          Left = 0
          Top = 0
          Width = 621
          Height = 72
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          ExplicitTop = 16
          ExplicitWidth = 601
          ExplicitHeight = 56
          object dbrgrpTIPM_PRECO_USAR: TDBRadioGroup
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 62
            Align = alClient
            Caption = '| Pre'#231'o |'
            Columns = 3
            DataField = 'TIPM_PRECO_USAR'
            DataSource = DMSetorMov.dsTB_SETOR_MOV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Items.Strings = (
              'Varejo'
              'Atacado'
              'Shopping')
            ParentFont = False
            TabOrder = 0
            Values.Strings = (
              'V'
              'A'
              'S')
            ExplicitLeft = 0
            ExplicitTop = 4
            ExplicitWidth = 617
            ExplicitHeight = 68
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 192
    Top = 280
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 280
    Top = 288
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
