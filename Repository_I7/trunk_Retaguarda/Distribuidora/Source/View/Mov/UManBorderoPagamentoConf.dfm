inherited frmManBorderoPagamentoConf: TfrmManBorderoPagamentoConf
  Caption = 'Configura'#231#227'o de Border'#244' de Pagamento'
  ClientHeight = 175
  ExplicitWidth = 637
  ExplicitHeight = 213
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 115
    ExplicitTop = 102
    ExplicitWidth = 621
    inherited btnCancelar: TcxButton
      Left = 421
      LookAndFeel.SkinName = ''
      ExplicitLeft = 417
    end
    inherited btnConfirmar: TcxButton
      Left = 320
      LookAndFeel.SkinName = ''
      ExplicitLeft = 316
    end
    inherited btnFechar: TcxButton
      Left = 522
      LookAndFeel.SkinName = ''
      ExplicitLeft = 518
    end
  end
  inherited pnlDados: TPanel
    Height = 115
    ExplicitWidth = 621
    ExplicitHeight = 102
    inherited pgcManutencao: TPageControl
      Width = 621
      Height = 111
      ExplicitWidth = 617
      ExplicitHeight = 98
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 613
        ExplicitHeight = 83
        inherited pnlDadosPrincipais: TPanel
          Width = 613
          Height = 83
          ExplicitWidth = 609
          ExplicitHeight = 70
          object Panel4: TPanel
            Left = 2
            Top = 2
            Width = 609
            Height = 79
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            TabOrder = 0
            ExplicitWidth = 605
            ExplicitHeight = 66
            object grpPlanoContas: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 150
              Height = 65
              Align = alLeft
              Caption = '| Plano de Contas | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitHeight = 52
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
