inherited FrmManAuditoria: TFrmManAuditoria
  Caption = 'Manuten'#231#227'o de Auditoria'
  ClientHeight = 360
  ClientWidth = 528
  ExplicitWidth = 544
  ExplicitHeight = 399
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 300
    Width = 528
    ExplicitTop = 315
    ExplicitWidth = 532
    inherited btnCancelar: TcxButton
      Left = 271
      LookAndFeel.SkinName = ''
      ExplicitLeft = 271
    end
    inherited btnConfirmar: TcxButton
      Left = 399
      LookAndFeel.SkinName = ''
      ExplicitLeft = 399
    end
    inherited btnFechar: TcxButton
      Left = 400
      LookAndFeel.SkinName = ''
      ExplicitLeft = 400
    end
  end
  inherited pnlDados: TPanel
    Width = 528
    Height = 300
    ExplicitWidth = 532
    ExplicitHeight = 315
    inherited pgcManutencao: TPageControl
      Width = 528
      Height = 297
      ParentFont = False
      ExplicitWidth = 528
      ExplicitHeight = 311
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 520
        ExplicitHeight = 269
        inherited pnlDadosPrincipais: TPanel
          Width = 520
          Height = 269
          ParentFont = False
          ExplicitWidth = 520
          ExplicitHeight = 283
          object lbl1: TLabel
            Left = 347
            Top = 12
            Width = 32
            Height = 13
            Caption = 'Tabela'
            FocusControl = dbedtAUD_TABELA_DESC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 16
            Top = 12
            Width = 24
            Height = 13
            Caption = 'A'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 16
            Top = 53
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            FocusControl = dbedtAUDI_ID_REGISTRO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 135
            Top = 53
            Width = 89
            Height = 13
            Caption = 'Descri'#231#227'o Registro'
            FocusControl = dbedtAUD_DESC_REGISTRO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 187
            Top = 12
            Width = 85
            Height = 13
            Caption = 'Data e Hora A'#231#227'o'
            FocusControl = dbedtAUD_DT_LANCAMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 16
            Top = 96
            Width = 36
            Height = 13
            Caption = 'Usu'#225'rio'
            FocusControl = dbedtAUD_USUARIO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl7: TLabel
            Left = 135
            Top = 96
            Width = 66
            Height = 13
            Caption = 'Nome Usu'#225'rio'
            FocusControl = dbedtUSU_NOME
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl8: TLabel
            Left = 16
            Top = 136
            Width = 77
            Height = 13
            Caption = 'Campo Alterado'
            FocusControl = dbedtAUDI_CAMPO_DESC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl9: TLabel
            Left = 16
            Top = 180
            Width = 58
            Height = 13
            Caption = 'Valor Antigo'
            FocusControl = dbedtAUDI_VALOR_ANTIGO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl10: TLabel
            Left = 16
            Top = 222
            Width = 52
            Height = 13
            Caption = 'Valor Novo'
            FocusControl = dbedtAUDI_VALOR_NOVO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtAUD_TABELA_DESC: TcxDBTextEdit
            Left = 347
            Top = 28
            DataBinding.DataField = 'AUD_TABELA_DESC'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 0
            Width = 154
          end
          object dbcbbAUD_ACAO: TJvDBComboBox
            Left = 16
            Top = 28
            Width = 165
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'AUD_ACAO'
            DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'INCLUS'#195'O'
              'ALTERA'#199#195'O'
              'EXCLUS'#195'O'
              'CANCELAMENTO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'I'
              'A'
              'E'
              'C')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtAUDI_ID_REGISTRO: TcxDBTextEdit
            Left = 16
            Top = 69
            DataBinding.DataField = 'AUDI_ID_REGISTRO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 2
            Width = 113
          end
          object dbedtAUD_DESC_REGISTRO: TcxDBTextEdit
            Left = 135
            Top = 69
            DataBinding.DataField = 'AUD_DESC_REGISTRO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 3
            Width = 366
          end
          object dbedtAUD_DT_LANCAMENTO: TcxDBTextEdit
            Left = 187
            Top = 28
            DataBinding.DataField = 'AUD_DT_LANCAMENTO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 4
            Width = 154
          end
          object dbedtAUD_USUARIO: TcxDBTextEdit
            Left = 16
            Top = 112
            DataBinding.DataField = 'AUD_USUARIO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 5
            Width = 113
          end
          object dbedtUSU_NOME: TcxDBTextEdit
            Left = 135
            Top = 112
            DataBinding.DataField = 'USU_NOME'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 6
            Width = 366
          end
          object dbedtAUDI_CAMPO_DESC: TcxDBTextEdit
            Left = 16
            Top = 152
            DataBinding.DataField = 'AUDI_CAMPO_DESC'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 7
            Width = 256
          end
          object dbedtAUDI_VALOR_ANTIGO: TcxDBTextEdit
            Left = 16
            Top = 196
            DataBinding.DataField = 'AUDI_VALOR_ANTIGO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 8
            Width = 485
          end
          object dbedtAUDI_VALOR_NOVO: TcxDBTextEdit
            Left = 16
            Top = 238
            DataBinding.DataField = 'AUDI_VALOR_NOVO'
            DataBinding.DataSource = DMAuditoria.dsLISTA_AUDITORIA_ITEM
            Properties.CharCase = ecUpperCase
            TabOrder = 9
            Width = 485
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
