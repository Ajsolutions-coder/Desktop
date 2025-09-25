inherited frmManAdmCartao: TfrmManAdmCartao
  Caption = 'Manuten'#231#227'o de Adminstradora de Cart'#227'o de Cr'#233'dito'
  ClientHeight = 190
  ClientWidth = 612
  ExplicitWidth = 628
  ExplicitHeight = 229
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 130
    Width = 612
    ExplicitTop = 144
    ExplicitWidth = 616
    inherited btnCancelar: TcxButton
      Left = 358
      LookAndFeel.SkinName = ''
      ExplicitLeft = 358
    end
    inherited btnConfirmar: TcxButton
      Left = 483
      LookAndFeel.SkinName = ''
      ExplicitLeft = 483
    end
    inherited btnFechar: TcxButton
      Left = 483
      LookAndFeel.SkinName = ''
      ExplicitLeft = 483
    end
  end
  inherited pnlDados: TPanel
    Width = 612
    Height = 130
    ExplicitWidth = 616
    ExplicitHeight = 144
    inherited pgcManutencao: TPageControl
      Width = 612
      Height = 127
      ExplicitWidth = 612
      ExplicitHeight = 140
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 604
        ExplicitHeight = 99
        inherited pnlDadosPrincipais: TPanel
          Width = 604
          Height = 99
          Padding.Top = 3
          Padding.Bottom = 3
          ExplicitWidth = 604
          ExplicitHeight = 112
          object grpFornecedor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 594
            Height = 89
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 102
            object Label2: TLabel
              Left = 242
              Top = 17
              Width = 116
              Height = 13
              Caption = 'Nome Fantasia / Apelido'
              FocusControl = dbedtADMC_NOME_FANTASIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 10
              Top = 59
              Width = 97
              Height = 13
              Caption = 'Raz'#227'o Social / Nome'
              FocusControl = dbedtADMC_RAZAO_SOCIAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 108
              Top = 16
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 10
              Top = 16
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtADMC_NOME_FANTASIA: TcxDBTextEdit
              Left = 242
              Top = 32
              DataBinding.DataField = 'ADMC_NOME_FANTASIA'
              DataBinding.DataSource = DMAdmCartao.dsTB_ADM_CARTAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 342
            end
            object dbedtADMC_RAZAO_SOCIAL: TcxDBTextEdit
              Left = 10
              Top = 74
              DataBinding.DataField = 'ADMC_RAZAO_SOCIAL'
              DataBinding.DataSource = DMAdmCartao.dsTB_ADM_CARTAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 3
              Width = 574
            end
            object dbcbbADMC_STATUS: TJvDBComboBox
              Left = 10
              Top = 32
              Width = 92
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'ADMC_STATUS'
              DataSource = DMAdmCartao.dsTB_ADM_CARTAO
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
              TabOrder = 0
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
            object dbedtADMC_CNPJ: TcxDBMaskEdit
              Left = 108
              Top = 32
              DataBinding.DataField = 'ADMC_CNPJ'
              DataBinding.DataSource = DMAdmCartao.dsTB_ADM_CARTAO
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00\.000\.000/0000-00;0;_'
              Properties.UseNullString = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 128
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 192
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 280
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 400
    PixelsPerInch = 96
  end
end
