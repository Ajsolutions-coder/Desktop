inherited frmManBorderoPagamentoConf: TfrmManBorderoPagamentoConf
  Caption = 'Configura'#231#227'o de Border'#244' de Pagamento'
  ClientHeight = 163
  ExplicitWidth = 639
  ExplicitHeight = 192
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 117
  end
  inherited pnlDados: TPanel
    Height = 117
    inherited pgcManutencao: TPageControl
      Height = 113
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Height = 85
          object Panel4: TPanel
            Left = 2
            Top = 2
            Width = 617
            Height = 81
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            TabOrder = 0
            ExplicitLeft = 4
            ExplicitTop = 4
            ExplicitHeight = 98
            object grpPlanoContas: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 150
              Height = 67
              Align = alLeft
              Caption = '| Plano de Contas | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitHeight = 84
              object Label2: TLabel
                Left = 10
                Top = 20
                Width = 31
                Height = 13
                Caption = 'Op'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbBPC_LOCAL_PLANO_CONTAS: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 130
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'BPC_LOCAL_PLANO_CONTAS'
                DataSource = DMBorderoPagamento.dsBORDERO_PAGAMENTO_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'BORDERO'
                  'CADASTRO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'B'
                  'C')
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
