inherited FrmManClienteLimite: TFrmManClienteLimite
  Caption = 'Manuten'#231#227'o de Limites de Cliente por Empresa'
  ClientHeight = 249
  ClientWidth = 389
  OnClose = FormClose
  ExplicitWidth = 395
  ExplicitHeight = 278
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 203
    Width = 389
    ExplicitTop = 203
    ExplicitWidth = 389
    inherited btnFechar: TBitBtn
      Left = 256
      ExplicitLeft = 256
    end
    inherited btnCancelar: TBitBtn
      Left = 131
      ExplicitLeft = 131
    end
    inherited btnConfirmar: TBitBtn
      Left = 256
      ExplicitLeft = 256
    end
  end
  inherited pnlDados: TPanel
    Width = 389
    Height = 203
    ExplicitTop = 2
    ExplicitWidth = 389
    ExplicitHeight = 203
    inherited pgcManutencao: TPageControl
      Width = 385
      Height = 199
      ExplicitWidth = 385
      ExplicitHeight = 199
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 377
        ExplicitHeight = 171
        inherited pnlDadosPrincipais: TPanel
          Width = 377
          Height = 171
          ExplicitWidth = 377
          ExplicitHeight = 171
          object Label2: TLabel
            Left = 10
            Top = 10
            Width = 41
            Height = 13
            Caption = 'Empresa'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcbbCLIL_EMPRESA: TcxDBLookupComboBox
            Left = 10
            Top = 26
            DataBinding.DataField = 'CLIL_EMPRESA'
            DataBinding.DataSource = DMCliente.dsTB_CLIENTE_LIMITE
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'EMP_ID'
            Properties.ListColumns = <
              item
                FieldName = 'EMP_FANTASIA'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
            TabOrder = 0
            Width = 351
          end
          object grpCredito: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 55
            Width = 367
            Height = 111
            Align = alBottom
            Caption = '| Cr'#233'dito |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl45: TLabel
              Left = 53
              Top = 78
              Width = 75
              Height = 13
              Caption = 'Valor Dispon'#237'vel'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl46: TLabel
              Left = 53
              Top = 52
              Width = 65
              Height = 13
              Caption = 'Valor Utlizado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl47: TLabel
              Left = 53
              Top = 25
              Width = 77
              Height = 13
              Caption = 'Valor Concedido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLIL_LIMITE_CREDITO: TJvDBCalcEdit
              Left = 151
              Top = 22
              Width = 120
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'CLIL_LIMITE_CREDITO'
              DataSource = DMCliente.dsTB_CLIENTE_LIMITE
            end
            object dbedtLIMITE_DISPONIVEL: TJvDBCalcEdit
              Left = 151
              Top = 75
              Width = 120
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'LIMITE_DISPONIVEL'
              DataSource = DMCliente.dsTB_CLIENTE_LIMITE
            end
            object dbedtLIMITE_UTILIZADO: TJvDBCalcEdit
              Left = 151
              Top = 49
              Width = 120
              Height = 21
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
              DisabledTextColor = clDefault
              DecimalPlacesAlwaysShown = True
              DataField = 'LIMITE_UTILIZADO'
              DataSource = DMCliente.dsTB_CLIENTE_LIMITE
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 24
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 184
    Top = 400
    PixelsPerInch = 96
  end
end
