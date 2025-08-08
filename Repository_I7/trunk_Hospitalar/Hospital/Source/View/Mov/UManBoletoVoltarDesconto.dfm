inherited FrmManBoletoVoltarDesconto: TFrmManBoletoVoltarDesconto
  Caption = 'Retorno de Boletos Descontados'
  ClientHeight = 432
  ClientWidth = 731
  ExplicitWidth = 737
  ExplicitHeight = 461
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 372
    Width = 731
    ExplicitTop = 372
    ExplicitWidth = 731
    inherited btnCancelar: TcxButton
      Left = 426
      LookAndFeel.SkinName = ''
      ExplicitLeft = 426
    end
    inherited btnConfirmar: TcxButton
      Left = 527
      LookAndFeel.SkinName = ''
      ExplicitLeft = 527
    end
    inherited btnFechar: TcxButton
      Left = 628
      LookAndFeel.SkinName = ''
      ExplicitLeft = 628
    end
  end
  inherited pnlDados: TPanel
    Width = 731
    Height = 372
    ExplicitWidth = 731
    ExplicitHeight = 372
    inherited pgcManutencao: TPageControl
      Width = 727
      Height = 368
      ExplicitWidth = 727
      ExplicitHeight = 368
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 719
        ExplicitHeight = 340
        inherited pnlDadosPrincipais: TPanel
          Width = 719
          Height = 340
          ExplicitWidth = 719
          ExplicitHeight = 340
          object grpBoleto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 709
            Height = 74
            Align = alTop
            Caption = '| Dados Cobran'#231'a |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 203
              Top = 20
              Width = 54
              Height = 13
              Caption = 'Documento'
              FocusControl = dbedtBOL_DOCUMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 110
              Top = 20
              Width = 58
              Height = 13
              Caption = 'C'#243'digo Rec.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 320
              Top = 20
              Width = 72
              Height = 13
              Caption = 'Dt. Documento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 447
              Top = 20
              Width = 48
              Height = 13
              Caption = 'Dt.Vencto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 574
              Top = 20
              Width = 49
              Height = 13
              Caption = 'Valor Doc.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 17
              Top = 20
              Width = 66
              Height = 13
              Caption = 'C'#243'digo Boleto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBOL_DOCUMENTO: TcxDBTextEdit
              Left = 203
              Top = 36
              DataBinding.DataField = 'BOL_DOCUMENTO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 109
            end
            object dbedtBOL_RECEBIMENTO: TcxDBTextEdit
              Left = 110
              Top = 36
              DataBinding.DataField = 'BOL_RECEBIMENTO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              TabOrder = 1
              Width = 87
            end
            object dbedtBOL_DT_DOCUMENTO: TJvDBDateEdit
              Left = 320
              Top = 36
              Width = 121
              Height = 21
              DataField = 'BOL_DT_DOCUMENTO'
              DataSource = DMBoleto.dsLISTA_BOLETO
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
            end
            object dbedtBOL_DT_VENCIMENTO: TJvDBDateEdit
              Left = 447
              Top = 36
              Width = 121
              Height = 21
              DataField = 'BOL_DT_VENCIMENTO'
              DataSource = DMBoleto.dsLISTA_BOLETO
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
            end
            object dbedtBOL_VALOR_DOCUMENTO: TJvDBCalcEdit
              Left = 574
              Top = 36
              Width = 121
              Height = 21
              Color = clCream
              DecimalPlaceRound = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
              DataField = 'BOL_VALOR_DOCUMENTO'
              DataSource = DMBoleto.dsLISTA_BOLETO
              EmptyIsNull = False
            end
            object dbedtBOL_ID: TcxDBTextEdit
              Left = 17
              Top = 36
              DataBinding.DataField = 'BOL_ID'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              TabOrder = 5
              Width = 87
            end
          end
          object grpDadosSacado: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 85
            Width = 709
            Height = 157
            Align = alTop
            Caption = '| Dados Sacado |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label3: TLabel
              Left = 13
              Top = 20
              Width = 65
              Height = 13
              Caption = 'Nome Sacado'
              FocusControl = dbedtBOL_SACADO_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 574
              Top = 20
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              FocusControl = dbedtBOL_SACADO_CNPJ_CPF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 13
              Top = 62
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = cxDBTextEdit1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 574
              Top = 62
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = cxDBTextEdit2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 13
              Top = 104
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = cxDBTextEdit3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 288
              Top = 104
              Width = 33
              Height = 13
              Caption = 'Cidade'
              FocusControl = cxDBTextEdit4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 537
              Top = 104
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = cxDBTextEdit5
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 574
              Top = 104
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = cxDBTextEdit6
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBOL_SACADO_NOME: TcxDBTextEdit
              Left = 13
              Top = 36
              DataBinding.DataField = 'BOL_SACADO_NOME'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 555
            end
            object dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit
              Left = 574
              Top = 36
              DataBinding.DataField = 'BOL_SACADO_CNPJ_CPF'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 121
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 13
              Top = 78
              DataBinding.DataField = 'BOL_SACADO_ENDERECO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 555
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 574
              Top = 78
              DataBinding.DataField = 'BOL_SACADO_NUMERO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 121
            end
            object cxDBTextEdit3: TcxDBTextEdit
              Left = 13
              Top = 120
              DataBinding.DataField = 'BOL_SACADO_BAIRRO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 269
            end
            object cxDBTextEdit4: TcxDBTextEdit
              Left = 288
              Top = 120
              DataBinding.DataField = 'BOL_SACADO_CIDADE'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 242
            end
            object cxDBTextEdit5: TcxDBTextEdit
              Left = 537
              Top = 120
              DataBinding.DataField = 'BOL_SACADO_UF'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 29
            end
            object cxDBTextEdit6: TcxDBTextEdit
              Left = 574
              Top = 120
              DataBinding.DataField = 'BOL_SACADO_CEP'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 121
            end
          end
          object grpDadosBaixa: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 248
            Width = 709
            Height = 87
            Align = alClient
            Caption = '| Dados da Baixa|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label8: TLabel
              Left = 188
              Top = 21
              Width = 123
              Height = 19
              Caption = 'Valor Documento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 13
              Top = 21
              Width = 163
              Height = 19
              Caption = 'Data Retorno Desconto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 359
              Top = 21
              Width = 105
              Height = 19
              Caption = 'Valor D'#233'bitado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label17: TLabel
              Left = 530
              Top = 21
              Width = 103
              Height = 19
              Caption = 'Juros Cobrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtVALOR_DOCUMENTO: TJvCalcEdit
              Left = 188
              Top = 43
              Width = 165
              Height = 41
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DisabledTextColor = clBackground
              DecimalPlacesAlwaysShown = True
            end
            object edtDATA_RETORNO: TJvDateEdit
              Left = 13
              Top = 43
              Width = 169
              Height = 41
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
              DisabledTextColor = clBackground
            end
            object edtVALOR_DEBITADO: TJvCalcEdit
              Left = 359
              Top = 43
              Width = 165
              Height = 41
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              OnExit = edtVALOR_DEBITADOExit
            end
            object edtJUROS_COBRADO: TJvCalcEdit
              Left = 530
              Top = 43
              Width = 165
              Height = 41
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DisabledTextColor = clBtnText
              DecimalPlacesAlwaysShown = True
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 72
    Top = 496
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 496
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 208
    Top = 496
    PixelsPerInch = 96
  end
end
