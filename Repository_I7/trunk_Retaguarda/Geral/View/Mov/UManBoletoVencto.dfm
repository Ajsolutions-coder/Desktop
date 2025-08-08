inherited FrmManBoletoVencto: TFrmManBoletoVencto
  Caption = 'Manuten'#231#227'o Prorrogar Boleto'
  ClientHeight = 421
  ClientWidth = 689
  ExplicitWidth = 695
  ExplicitHeight = 450
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 375
    Width = 689
    ExplicitTop = 375
    ExplicitWidth = 689
    inherited btnFechar: TBitBtn
      Left = 556
      ExplicitLeft = 556
    end
    inherited btnCancelar: TBitBtn
      Left = 431
      ExplicitLeft = 431
    end
    inherited btnConfirmar: TBitBtn
      Left = 556
      ExplicitLeft = 556
    end
  end
  inherited pnlDados: TPanel
    Width = 689
    Height = 375
    ExplicitWidth = 689
    ExplicitHeight = 375
    inherited pgcManutencao: TPageControl
      Width = 685
      Height = 371
      ExplicitWidth = 685
      ExplicitHeight = 371
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 677
        ExplicitHeight = 343
        inherited pnlDadosPrincipais: TPanel
          Width = 677
          Height = 343
          ExplicitWidth = 677
          ExplicitHeight = 343
          object grpBoleto: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 667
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
              Left = 137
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
              Left = 10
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
              Left = 264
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
              Left = 391
              Top = 20
              Width = 76
              Height = 13
              Caption = 'Dt.Vencto Atual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 518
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
            object dbedtBOL_DOCUMENTO: TcxDBTextEdit
              Left = 137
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
              Width = 121
            end
            object dbedtBOL_RECEBIMENTO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'BOL_RECEBIMENTO'
              DataBinding.DataSource = DMBoleto.dsLISTA_BOLETO
              TabOrder = 1
              Width = 121
            end
            object dbedtBOL_DT_DOCUMENTO: TJvDBDateEdit
              Left = 264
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
              Left = 391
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
              Left = 518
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
          end
          object grpDadosSacado: TGroupBox
            Left = 2
            Top = 82
            Width = 673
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
              Left = 521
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
              Left = 521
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
              Left = 486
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
              Left = 521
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
              Width = 502
            end
            object dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit
              Left = 521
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
              Width = 502
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 521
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
              Width = 192
            end
            object cxDBTextEdit5: TcxDBTextEdit
              Left = 486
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
              Left = 521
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
            Top = 242
            Width = 667
            Height = 96
            Align = alClient
            Caption = '| Dados da Baixa|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label9: TLabel
              Left = 324
              Top = 20
              Width = 125
              Height = 19
              Caption = 'Novo Vencimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 139
              Top = 20
              Width = 144
              Height = 19
              Caption = 'Vencimento Original'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDataVencto: TJvDateEdit
              Left = 324
              Top = 44
              Width = 179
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
            object dbedtREC_VENC_ORIGINAL: TJvDBDateEdit
              Left = 139
              Top = 44
              Width = 179
              Height = 41
              DataField = 'REC_VENC_ORIGINAL'
              DataSource = DMBoleto.dsLISTA_BOLETO
              CheckOnExit = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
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
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 24
    Top = 392
    PixelsPerInch = 96
  end
end
