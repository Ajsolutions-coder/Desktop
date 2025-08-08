inherited frmManProcedimento: TfrmManProcedimento
  Caption = 'Manuten'#231#227'o de Procedimento'
  ClientHeight = 421
  ClientWidth = 590
  ExplicitWidth = 596
  ExplicitHeight = 450
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 361
    Width = 590
    ExplicitTop = 361
    ExplicitWidth = 590
    inherited btnCancelar: TcxButton
      Left = 285
      LookAndFeel.SkinName = ''
      ExplicitLeft = 285
    end
    inherited btnConfirmar: TcxButton
      Left = 386
      LookAndFeel.SkinName = ''
      ExplicitLeft = 386
    end
    inherited btnFechar: TcxButton
      Left = 487
      LookAndFeel.SkinName = ''
      ExplicitLeft = 487
    end
  end
  inherited pnlDados: TPanel
    Width = 590
    Height = 361
    ExplicitWidth = 590
    ExplicitHeight = 361
    inherited pgcManutencao: TPageControl
      Width = 586
      Height = 357
      ExplicitWidth = 586
      ExplicitHeight = 357
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 578
        ExplicitHeight = 329
        inherited pnlDadosPrincipais: TPanel
          Width = 578
          Height = 329
          ExplicitWidth = 578
          ExplicitHeight = 329
          object lbl2: TLabel
            Left = 17
            Top = 58
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtPRO_NO_PROCEDIMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl17: TLabel
            Left = 143
            Top = 12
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
          object lbl3: TLabel
            Left = 17
            Top = 12
            Width = 91
            Height = 13
            Caption = 'C'#243'd. Procedimento'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 241
            Top = 15
            Width = 79
            Height = 13
            Caption = 'Complexibilidade'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 17
            Top = 101
            Width = 24
            Height = 13
            Caption = 'Sexo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 76
            Top = 194
            Width = 201
            Height = 13
            Caption = 'N'#250'mero m'#225'ximo de execu'#231#245'es permitidas.'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl7: TLabel
            Left = 76
            Top = 221
            Width = 237
            Height = 13
            Caption = 'N'#250'mero m'#225'ximo de dias de interna'#231#245'es poss'#237'veis.'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl8: TLabel
            Left = 76
            Top = 248
            Width = 213
            Height = 13
            Caption = 'Quantidade de pontos para o procedimento.'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl9: TLabel
            Left = 76
            Top = 275
            Width = 256
            Height = 13
            Caption = 'Idade m'#237'nima para o uso um procedimento em meses.'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl10: TLabel
            Left = 76
            Top = 302
            Width = 260
            Height = 13
            Caption = 'Idade m'#225'xima para o uso um procedimento em meses.'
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
            Left = 193
            Top = 101
            Width = 101
            Height = 13
            Caption = 'Vlr Servi'#231'o Hospitalar'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl11: TLabel
            Left = 318
            Top = 101
            Width = 112
            Height = 13
            Caption = 'Vlr Servi'#231'o Ambulatorial'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl12: TLabel
            Left = 443
            Top = 101
            Width = 107
            Height = 13
            Caption = 'Vlr Servi'#231'o Profissional'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl13: TLabel
            Left = 17
            Top = 145
            Width = 87
            Height = 13
            Caption = 'Nome Finacimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl14: TLabel
            Left = 318
            Top = 145
            Width = 115
            Height = 13
            Caption = 'C'#243'd. Identifica Rubricas'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl15: TLabel
            Left = 443
            Top = 145
            Width = 88
            Height = 13
            Caption = 'Data Compet'#234'ncia'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtPRO_NO_PROCEDIMENTO: TcxDBTextEdit
            Left = 17
            Top = 74
            DataBinding.DataField = 'PRO_NO_PROCEDIMENTO'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 545
          end
          object dbcbbPRO_STATUS: TJvDBComboBox
            Left = 143
            Top = 31
            Width = 92
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRO_STATUS'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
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
          object dbcbbPRO_TP_COMPLEXIBILIDADE: TJvDBComboBox
            Left = 241
            Top = 31
            Width = 321
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRO_TP_COMPLEXIBILIDADE'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'NAO SE APLICA'
              'ATENCAO BASICA COMPLEXIDADE'
              'MEDIA COMPLEXIDADE'
              'ALTA COMPLEXIDADE')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '0'
              '1'
              '2'
              '3')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtPRO_CO_PROCEDIMENTO: TcxDBTextEdit
            Left = 17
            Top = 31
            DataBinding.DataField = 'PRO_CO_PROCEDIMENTO'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 1
            Width = 120
          end
          object dbcbbPRO_TP_SEXO: TJvDBComboBox
            Left = 17
            Top = 117
            Width = 170
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRO_TP_SEXO'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'MASCULINO'
              'FEMININO'
              'INDIFERENTE/AMBOS'
              'NAO SE APLICA')
            ParentFont = False
            TabOrder = 4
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
          object dbedtPRO_QT_MAXIMA_EXECUCAO: TcxDBTextEdit
            Left = 17
            Top = 190
            DataBinding.DataField = 'PRO_QT_MAXIMA_EXECUCAO'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 11
            Width = 56
          end
          object dbedtPRO_QT_DIAS_PERMANENCIA: TcxDBTextEdit
            Left = 17
            Top = 217
            DataBinding.DataField = 'PRO_QT_DIAS_PERMANENCIA'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 12
            Width = 56
          end
          object dbedtPRO_QT_PONTOS: TcxDBTextEdit
            Left = 17
            Top = 244
            DataBinding.DataField = 'PRO_QT_PONTOS'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 13
            Width = 56
          end
          object dbedtPRO_VL_IDADE_MINIMA: TcxDBTextEdit
            Left = 17
            Top = 271
            DataBinding.DataField = 'PRO_VL_IDADE_MINIMA'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 14
            Width = 56
          end
          object dbedtPRO_VL_IDADE_MAXIMA: TcxDBTextEdit
            Left = 17
            Top = 298
            DataBinding.DataField = 'PRO_VL_IDADE_MAXIMA'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 15
            Width = 56
          end
          object dbedtPRO_VL_SH: TJvDBCalcEdit
            Left = 193
            Top = 117
            Width = 119
            Height = 21
            Color = clCream
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'PRO_VL_SH'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
          end
          object dbedtPRO_VL_SA: TJvDBCalcEdit
            Left = 318
            Top = 117
            Width = 119
            Height = 21
            Color = clCream
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'PRO_VL_SA'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
          end
          object dbedtPRO_VL_SP: TJvDBCalcEdit
            Left = 443
            Top = 117
            Width = 119
            Height = 21
            Color = clCream
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
            DisabledTextColor = clDefault
            DisabledColor = clCream
            DecimalPlacesAlwaysShown = True
            DataField = 'PRO_VL_SP'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
          end
          object dbcbbPRO_CO_FINANCIAMENTO: TJvDBComboBox
            Left = 17
            Top = 161
            Width = 295
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'PRO_CO_FINANCIAMENTO'
            DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ATENCAO BASICA (PAB)'
              'MEDIA E ALTA COMPLEXIDADE (MAC)'
              'FUNDO DE ACOES ESTRATEGICAS E COMPENSACOES (FAEC)'
              'VILIGANCIA EM SAUDE'
              'ASSISTENCIA FARMACEUTICA'
              'ASSISTENCIA FARMACEUTICA E MAC'
              'INCENDITO MAC')
            ParentFont = False
            TabOrder = 8
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '01'
              '02'
              '03'
              '04'
              '05'
              '06'
              '07')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtPRO_CO_RUBRICA: TcxDBTextEdit
            Left = 318
            Top = 161
            DataBinding.DataField = 'PRO_CO_RUBRICA'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 9
            Width = 119
          end
          object dbedtDT_COMPETENCIA: TcxDBTextEdit
            Left = 443
            Top = 161
            DataBinding.DataField = 'PRO_DT_COMPETENCIA'
            DataBinding.DataSource = DMProcedimento.dsTB_PROCEDIMENTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 10
            Width = 119
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 128
    Top = 504
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 552
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 128
    Top = 608
    PixelsPerInch = 96
  end
end
