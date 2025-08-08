inherited FrmManClienteGrupoLimite: TFrmManClienteGrupoLimite
  Caption = 'Limite de Grupo de Cliente'
  ClientHeight = 253
  ClientWidth = 392
  OnClose = FormClose
  ExplicitWidth = 398
  ExplicitHeight = 282
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 207
    Width = 392
    ExplicitTop = 207
    ExplicitWidth = 392
    inherited btnFechar: TBitBtn
      Left = 259
      ExplicitLeft = 259
    end
    inherited btnCancelar: TBitBtn
      Left = 134
      ExplicitLeft = 134
    end
    inherited btnConfirmar: TBitBtn
      Left = 259
      ExplicitLeft = 259
    end
  end
  inherited pnlDados: TPanel
    Width = 392
    Height = 207
    ExplicitWidth = 392
    ExplicitHeight = 207
    inherited pgcManutencao: TPageControl
      Width = 388
      Height = 203
      ExplicitWidth = 388
      ExplicitHeight = 203
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 380
        ExplicitHeight = 175
        inherited pnlDadosPrincipais: TPanel
          Width = 380
          Height = 175
          ExplicitWidth = 380
          ExplicitHeight = 175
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
          object dbcbbCLGL_EMPRESA: TcxDBLookupComboBox
            Left = 10
            Top = 26
            DataBinding.DataField = 'CLGL_EMPRESA'
            DataBinding.DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO_LIMITE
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
            Top = 59
            Width = 370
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
            object dbedtCLGL_LIMITE_CREDITO: TJvDBCalcEdit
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
              DataField = 'CLGL_LIMITE_CREDITO'
              DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO_LIMITE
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
              DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO_LIMITE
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
              DataSource = DMClienteGrupo.dsTB_CLIENTE_GRUPO_LIMITE
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 16
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 216
    Top = 400
    PixelsPerInch = 96
  end
end
