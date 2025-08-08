inherited frmManSpedPisCofinsPlanoContas: TfrmManSpedPisCofinsPlanoContas
  Caption = 'Manuten'#231#227'o de Plano de Contas - Registro 0500'
  ClientHeight = 199
  ClientWidth = 655
  ExplicitWidth = 661
  ExplicitHeight = 228
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 139
    Width = 655
    ExplicitTop = 129
    ExplicitWidth = 655
    inherited btnCancelar: TcxButton
      Left = 350
      LookAndFeel.SkinName = ''
      ExplicitLeft = 350
    end
    inherited btnConfirmar: TcxButton
      Left = 451
      LookAndFeel.SkinName = ''
      ExplicitLeft = 451
    end
    inherited btnFechar: TcxButton
      Left = 552
      LookAndFeel.SkinName = ''
      ExplicitLeft = 552
    end
  end
  inherited pnlDados: TPanel
    Width = 655
    Height = 139
    ExplicitWidth = 655
    ExplicitHeight = 129
    inherited pgcManutencao: TPageControl
      Width = 651
      Height = 135
      ExplicitWidth = 651
      ExplicitHeight = 125
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 643
        ExplicitHeight = 97
        inherited pnlDadosPrincipais: TPanel
          Width = 643
          Height = 107
          ExplicitWidth = 643
          ExplicitHeight = 97
          object lbl1: TLabel
            Left = 10
            Top = 19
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
            Left = 296
            Top = 19
            Width = 75
            Height = 13
            Caption = 'Descri'#231#227'o Plano'
            FocusControl = dbedtSPCP_NOME_CTA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 159
            Top = 19
            Width = 62
            Height = 13
            Caption = 'C'#243'digo Plano'
            FocusControl = dbedtSPCP_COD_CTA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 209
            Top = 62
            Width = 20
            Height = 13
            Caption = 'Tipo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 10
            Top = 62
            Width = 44
            Height = 13
            Caption = 'Natureza'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 399
            Top = 62
            Width = 23
            Height = 13
            Caption = 'N'#237'vel'
            FocusControl = dbedtSPCP_NIVEL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 439
            Top = 62
            Width = 192
            Height = 13
            Caption = 'Conta relacionada/Referenciado da RFB'
            FocusControl = dbedtSPCP_COD_CTA_REF
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl65: TLabel
            Left = 516
            Top = 19
            Width = 116
            Height = 13
            Caption = 'Data Inclus'#227'o/Altera'#231#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 72
            Top = 19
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
          object dbedtSPCP_ID: TcxDBTextEdit
            Left = 10
            Top = 35
            DataBinding.DataField = 'SPCP_ID'
            DataBinding.DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 56
          end
          object dbedtSPCP_NOME_CTA: TcxDBTextEdit
            Left = 296
            Top = 35
            DataBinding.DataField = 'SPCP_NOME_CTA'
            DataBinding.DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 3
            Width = 214
          end
          object dbedtSPCP_COD_CTA: TcxDBTextEdit
            Left = 159
            Top = 35
            DataBinding.DataField = 'SPCP_COD_CTA'
            DataBinding.DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 131
          end
          object dbcbbSPCP_IND_CTA: TJvDBComboBox
            Left = 209
            Top = 78
            Width = 184
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'SPCP_IND_CTA'
            DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ANALITICA'
              'SINTETICA')
            ParentFont = False
            TabOrder = 6
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'S')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbSPCP_COD_NAT_CC: TJvDBComboBox
            Left = 10
            Top = 78
            Width = 193
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'SPCP_COD_NAT_CC'
            DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              '01 - CONTAS DE ATIVO'
              '02 - CONTAS DE PASSIVO'
              '03 - PATRIMONIO LIQUIDO'
              '04 - CONTAS DE RESULTADO'
              '05 - CONTAS DE COMPENSACAO'
              '09 - OUTRAS')
            ParentFont = False
            TabOrder = 5
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '01'
              '02'
              '03'
              '04'
              '05'
              '09')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtSPCP_NIVEL: TcxDBTextEdit
            Left = 399
            Top = 78
            DataBinding.DataField = 'SPCP_NIVEL'
            DataBinding.DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 7
            Width = 34
          end
          object dbedtSPCP_COD_CTA_REF: TcxDBTextEdit
            Left = 439
            Top = 78
            DataBinding.DataField = 'SPCP_COD_CTA_REF'
            DataBinding.DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 8
            Width = 193
          end
          object dbedtSPCP_DT_ALT: TJvDBDateEdit
            Left = 516
            Top = 35
            Width = 116
            Height = 21
            DataField = 'SPCP_DT_ALT'
            DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 4
          end
          object dbcbbSPCP_STATUS: TJvDBComboBox
            Left = 72
            Top = 35
            Width = 81
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'SPCP_STATUS'
            DataSource = DMSpedPisCofinsPlanoContas.dsTB_PLANO_CONTAS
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
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 168
    Top = 439
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 487
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 168
    Top = 543
    PixelsPerInch = 96
  end
end
