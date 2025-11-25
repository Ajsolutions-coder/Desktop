inherited FrmManPromocaoPorDiaSemana: TFrmManPromocaoPorDiaSemana
  Caption = 'Promo'#231#227'o dia da Semana'
  ClientHeight = 234
  ClientWidth = 682
  ExplicitWidth = 688
  ExplicitHeight = 263
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 188
    Width = 682
    ExplicitTop = 245
    ExplicitWidth = 483
    inherited btnFechar: TBitBtn
      AlignWithMargins = True
      Left = 555
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 352
    end
    inherited btnCancelar: TBitBtn
      AlignWithMargins = True
      Left = 299
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 299
      ExplicitTop = 8
    end
    inherited btnConfirmar: TBitBtn
      AlignWithMargins = True
      Left = 427
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 427
      ExplicitTop = 8
    end
  end
  inherited pnlDados: TPanel
    Width = 682
    Height = 188
    ExplicitWidth = 483
    ExplicitHeight = 245
    inherited pgcManutencao: TPageControl
      Width = 678
      Height = 184
      ExplicitWidth = 479
      ExplicitHeight = 241
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 471
        ExplicitHeight = 213
        inherited pnlDadosPrincipais: TPanel
          Width = 670
          Height = 156
          ExplicitWidth = 471
          ExplicitHeight = 213
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 84
            Width = 660
            Height = 67
            Align = alClient
            Caption = '| Dados Per'#237'odo |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitTop = 150
            ExplicitWidth = 461
            ExplicitHeight = 58
            DesignSize = (
              660
              67)
            object Label3: TLabel
              Left = 204
              Top = 20
              Width = 53
              Height = 13
              Caption = 'Hora Inicial'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label4: TLabel
              Left = 332
              Top = 20
              Width = 48
              Height = 13
              Caption = 'Hora Final'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label62: TLabel
              Left = 10
              Top = 20
              Width = 70
              Height = 13
              Caption = 'Dia da semana'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 460
              Top = 20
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
            object Label9: TLabel
              Left = 524
              Top = 20
              Width = 74
              Height = 13
              Caption = 'Valor Promo'#231#227'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbtmrPREP_HR_INICIAL: TcxDBTimeEdit
              Left = 204
              Top = 36
              DataBinding.DataField = 'PROS_HR_INICIAL'
              DataBinding.DataSource = DMPromocao.dsTB_PROMO_DIA_SEMANA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 122
            end
            object dbtmrPROS_HR_FINAL: TcxDBTimeEdit
              Left = 332
              Top = 36
              DataBinding.DataField = 'PROS_HR_FINAL'
              DataBinding.DataSource = DMPromocao.dsTB_PROMO_DIA_SEMANA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 122
            end
            object dbcbbPROS_DIA_SEMANA: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 188
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PROS_DIA_SEMANA'
              DataSource = DMPromocao.dsTB_PROMO_DIA_SEMANA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akLeft, akTop, akRight]
              ItemHeight = 15
              Items.Strings = (
                'DOMINGO'
                'SEGUNDA-FEIRA'
                'TER'#199'A-FEIRA'
                'QUARTA-FEIRA'
                'QUINTA-FEIRA'
                'SEXTA-FEIRA'
                'S'#193'BADO')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPROS_TIPO_PRECO: TJvDBComboBox
              Left = 460
              Top = 36
              Width = 58
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PROS_TIPO_PRECO'
              DataSource = DMPromocao.dsTB_PROMO_DIA_SEMANA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'R$'
                '%')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'V'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPROS_PRECO_VENDA: TJvDBCalcEdit
              Left = 524
              Top = 36
              Width = 123
              Height = 21
              Color = clCream
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
              DataField = 'PROS_PRECO_VENDA'
              DataSource = DMPromocao.dsTB_PROMO_DIA_SEMANA
            end
          end
          object Panel1: TPanel
            Left = 2
            Top = 2
            Width = 666
            Height = 79
            Align = alTop
            Enabled = False
            TabOrder = 1
            ExplicitWidth = 467
            object grpProduto: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 658
              Height = 65
              Align = alTop
              Caption = '| Produto |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 459
              object lbl2: TLabel
                Left = 10
                Top = 20
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPRD_DESCRICAO: TcxDBTextEdit
                Left = 10
                Top = 36
                DataBinding.DataField = 'PRD_DESCRICAO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 636
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 64
    Top = 256
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 280
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
