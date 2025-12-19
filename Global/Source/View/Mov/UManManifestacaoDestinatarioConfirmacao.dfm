inherited FrmManManifestacaoDestinatarioConfirmacao: TFrmManManifestacaoDestinatarioConfirmacao
  Caption = 'Manifesta'#231#227'o Destinat'#225'rio - Confirma'#231#227'o'
  ClientHeight = 445
  ClientWidth = 636
  ExplicitWidth = 648
  ExplicitHeight = 483
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 385
    Width = 636
    ExplicitTop = 366
    ExplicitWidth = 617
    inherited btnCancelar: TcxButton
      Left = 432
      LookAndFeel.SkinName = ''
      ExplicitLeft = 413
    end
    inherited btnConfirmar: TcxButton
      Left = 331
      Caption = 'Enviar [F12]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 312
    end
    inherited btnFechar: TcxButton
      Left = 533
      LookAndFeel.SkinName = ''
      ExplicitLeft = 514
    end
  end
  inherited pnlDados: TPanel
    Width = 636
    Height = 385
    ExplicitWidth = 617
    ExplicitHeight = 366
    inherited pgcManutencao: TPageControl
      Width = 632
      Height = 381
      ExplicitWidth = 613
      ExplicitHeight = 362
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 624
        ExplicitHeight = 353
        inherited pnlDadosPrincipais: TPanel
          Width = 624
          Height = 353
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 605
          ExplicitHeight = 334
          object grp1: TGroupBox
            Left = 5
            Top = 2
            Width = 614
            Height = 193
            Align = alTop
            Caption = '| Nota Destinada|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 595
            object lbl1: TLabel
              Left = 12
              Top = 21
              Width = 68
              Height = 13
              Caption = 'Chave Acesso'
              FocusControl = dbedtNFD_CHAVE_ACESSO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 352
              Top = 63
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              FocusControl = dbedtNFD_CNPJ_CPF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 481
              Top = 63
              Width = 68
              Height = 13
              Caption = 'Insc. Estadual'
              FocusControl = dbedtNFD_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 369
              Top = 21
              Width = 56
              Height = 13
              Caption = 'Dt. Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 481
              Top = 21
              Width = 36
              Height = 13
              Caption = 'Tipo NF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 481
              Top = 105
              Width = 24
              Height = 13
              Caption = 'Valor'
              FocusControl = dbedtNFD_TIPO_NF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 12
              Top = 147
              Width = 36
              Height = 13
              Caption = 'Dig. Val'
              FocusControl = dbedtNFD_DIG_VAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 12
              Top = 105
              Width = 114
              Height = 13
              Caption = 'Data Hora Recebimento'
              FocusControl = dbedtNFD_DH_RECEBIMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 148
              Top = 105
              Width = 41
              Height = 13
              Caption = 'Situa'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 481
              Top = 147
              Width = 52
              Height = 13
              Caption = 'Ultimo NSU'
              FocusControl = dbedtNFD_ULTIMO_NSU
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 346
              Top = 105
              Width = 106
              Height = 13
              Caption = 'Data e Hora Resposta'
              FocusControl = dbedtNFD_DH_RESPOSTA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 12
              Top = 63
              Width = 97
              Height = 13
              Caption = 'Raz'#227'o Social / Nome'
              FocusControl = dbedtNFD_RSOCIAL_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl18: TLabel
              Left = 346
              Top = 146
              Width = 20
              Height = 13
              Caption = 'NSU'
              FocusControl = dbedtNFD_NSU
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNFD_CHAVE_ACESSO: TcxDBTextEdit
              Left = 12
              Top = 37
              DataBinding.DataField = 'NFD_CHAVE_ACESSO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 351
            end
            object dbedtNFD_CNPJ_CPF: TcxDBTextEdit
              Left = 352
              Top = 79
              DataBinding.DataField = 'NFD_CNPJ_CPF'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 123
            end
            object dbedtNFD_IE: TcxDBTextEdit
              Left = 481
              Top = 78
              DataBinding.DataField = 'NFD_IE'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 120
            end
            object dbedtNFD_DT_EMISSAO: TJvDBDateEdit
              Left = 369
              Top = 37
              Width = 106
              Height = 21
              DataField = 'NFD_DT_EMISSAO'
              DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ReadOnly = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
            end
            object dbedtNFD_TIPO_NF: TcxDBCurrencyEdit
              Left = 481
              Top = 121
              DataBinding.DataField = 'NFD_VALOR'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 120
            end
            object dbedtNFD_DIG_VAL: TcxDBTextEdit
              Left = 12
              Top = 163
              DataBinding.DataField = 'NFD_DIG_VAL'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 5
              Width = 326
            end
            object dbedtNFD_DH_RECEBIMENTO: TcxDBDateEdit
              Left = 12
              Top = 121
              DataBinding.DataField = 'NFD_DH_RECEBIMENTO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.DateButtons = [btnClear, btnToday]
              TabOrder = 6
              Width = 129
            end
            object dbedtNFD_ULTIMO_NSU: TcxDBTextEdit
              Left = 481
              Top = 163
              DataBinding.DataField = 'NFD_ULTIMO_NSU'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 7
              Width = 120
            end
            object dbedtNFD_DH_RESPOSTA: TcxDBDateEdit
              Left = 346
              Top = 121
              DataBinding.DataField = 'NFD_DH_RESPOSTA'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 8
              Width = 129
            end
            object dbedtNFD_RSOCIAL_NOME: TcxDBTextEdit
              Left = 12
              Top = 79
              DataBinding.DataField = 'NFD_RSOCIAL_NOME'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 9
              Width = 333
            end
            object dbcbbNFD_TIPO_NF: TJvDBComboBox
              Left = 481
              Top = 37
              Width = 120
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NFD_TIPO_NF'
              DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '0 - ENTRADA'
                '1 - SA'#205'DA')
              ParentFont = False
              ReadOnly = True
              TabOrder = 10
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbNFD_SITUACAO_NF: TJvDBComboBox
              Left = 148
              Top = 121
              Width = 190
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NFD_SITUACAO_NF'
              DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '1 - AUTORIZADA'
                '2 - DENEGADA'
                '3 - CANCELADA')
              ParentFont = False
              ReadOnly = True
              TabOrder = 11
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtNFD_NSU: TcxDBTextEdit
              Left = 346
              Top = 163
              DataBinding.DataField = 'NFD_NSU'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 12
              Width = 129
            end
          end
          object grp2: TGroupBox
            Left = 5
            Top = 195
            Width = 614
            Height = 153
            Align = alClient
            Caption = '| Resposta |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 595
            ExplicitHeight = 134
            object lbl10: TLabel
              Left = 12
              Top = 22
              Width = 64
              Height = 13
              Caption = 'Manifesta'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 12
              Top = 64
              Width = 65
              Height = 13
              Caption = 'C'#243'd. Retorno'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl15: TLabel
              Left = 139
              Top = 64
              Width = 93
              Height = 13
              Caption = 'Mensagem Retorno'
              FocusControl = dbedtNFD_MSG_RETORNO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl16: TLabel
              Left = 318
              Top = 22
              Width = 108
              Height = 13
              Caption = 'Protocolo Confirma'#231#227'o'
              FocusControl = dbedtNFD_PROTOCOLO_CONFIRMACAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 472
              Top = 22
              Width = 121
              Height = 13
              Caption = 'Data e Hora Confirma'#231#227'o'
              FocusControl = dbedt4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl19: TLabel
              Left = 12
              Top = 106
              Width = 172
              Height = 13
              Caption = 'Justificativa opera'#231#227'o n'#227'o realizada'
              FocusControl = dbedtNFD_JUSTIFICATIVA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbNFD_CONFIRMACAO: TJvDBComboBox
              Left = 12
              Top = 38
              Width = 300
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NFD_CONFIRMACAO'
              DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Items.Strings = (
                '0 - SEM MANIFESTA'#199#195'O'
                '1 - CONFIRMA'#199#195'O DA OPERA'#199#195'O'
                '2 - DESCONHECIMENTO DA OPERA'#199#195'O'
                '3 - OPERA'#199#195'O N'#195'O REALIZADA'
                '4 - CI'#202'NCIA DA EMISS'#195'O')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3'
                '4')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbNFD_CONFIRMACAOChange
            end
            object dbedtNFD_MSG_RETORNO: TcxDBTextEdit
              Left = 139
              Top = 80
              DataBinding.DataField = 'NFD_MSG_RETORNO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 1
              Width = 462
            end
            object dbedtNFD_COD_RETORNO: TcxDBTextEdit
              Left = 12
              Top = 80
              DataBinding.DataField = 'NFD_COD_RETORNO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 2
              Width = 121
            end
            object dbedtNFD_PROTOCOLO_CONFIRMACAO: TcxDBTextEdit
              Left = 318
              Top = 38
              DataBinding.DataField = 'NFD_PROTOCOLO_CONFIRMACAO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 147
            end
            object dbedt4: TcxDBDateEdit
              Left = 472
              Top = 38
              DataBinding.DataField = 'NFD_DH_CONFIRMACAO'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = True
              TabOrder = 4
              Width = 129
            end
            object dbedtNFD_JUSTIFICATIVA: TcxDBTextEdit
              Left = 12
              Top = 122
              DataBinding.DataField = 'NFD_JUSTIFICATIVA'
              DataBinding.DataSource = DMManifestacaoDestinatario.dsLISTA_NOTA_DESTINADA
              ParentFont = False
              Properties.ReadOnly = False
              TabOrder = 5
              Width = 589
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 152
    Top = 472
    PixelsPerInch = 96
  end
end
