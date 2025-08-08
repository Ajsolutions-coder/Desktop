inherited frmManTaxaAdesao: TfrmManTaxaAdesao
  Caption = 'Manuten'#231#227'o Taxa de Ades'#227'o'
  ClientHeight = 260
  ExplicitWidth = 635
  ExplicitHeight = 289
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 200
    ExplicitTop = 200
    ExplicitWidth = 629
    inherited btnCancelar: TcxButton
      Left = 425
      LookAndFeel.SkinName = ''
      ExplicitLeft = 425
    end
    inherited btnConfirmar: TcxButton
      Left = 526
      LookAndFeel.SkinName = ''
      ExplicitLeft = 526
    end
    inherited btnFechar: TcxButton
      Left = 324
      LookAndFeel.SkinName = ''
      ExplicitLeft = 324
    end
  end
  inherited pnlDados: TPanel
    Height = 200
    ExplicitWidth = 629
    ExplicitHeight = 200
    inherited pgcManutencao: TPageControl
      Height = 196
      ExplicitWidth = 625
      ExplicitHeight = 196
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 617
        ExplicitHeight = 168
        inherited pnlDadosPrincipais: TPanel
          Width = 617
          Height = 168
          ExplicitWidth = 617
          ExplicitHeight = 168
          object grpDadosBaixa: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 607
            Height = 158
            Align = alClient
            Caption = '| Dados do Recebimento |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 500
              Top = 68
              Width = 71
              Height = 13
              Caption = 'Valor Recebido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 10
              Top = 68
              Width = 88
              Height = 13
              Caption = 'Data Recebimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 10
              Top = 25
              Width = 33
              Height = 13
              Caption = 'Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 104
              Top = 68
              Width = 54
              Height = 13
              Caption = 'Pagamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 10
              Top = 111
              Width = 121
              Height = 13
              Caption = 'Hist'#243'rico do Recebimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtVALOR_RECEBIDO: TJvCalcEdit
              Left = 500
              Top = 84
              Width = 101
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              Value = 65.000000000000000000
              DecimalPlacesAlwaysShown = True
            end
            object edtDataBaixa: TJvDateEdit
              Left = 10
              Top = 84
              Width = 86
              Height = 21
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clBackground
            end
            object edtNomeCliente: TcxTextEdit
              Left = 104
              Top = 41
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 497
            end
            object edtHistorico: TcxTextEdit
              Left = 10
              Top = 127
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 591
            end
            object cbbPagamento: TcxLookupComboBox
              Left = 104
              Top = 84
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'FPG_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'FPG_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMFormaPagto.dsPESQUISA_FORMA_PAGTO
              TabOrder = 3
              Width = 390
            end
            object edtCodigoCliente: TcxTextEdit
              Left = 10
              Top = 41
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 88
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 376
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 144
    Top = 384
    PixelsPerInch = 96
  end
end
