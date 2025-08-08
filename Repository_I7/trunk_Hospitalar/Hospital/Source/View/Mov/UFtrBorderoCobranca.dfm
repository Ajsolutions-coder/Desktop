inherited frmftrBorderoCobranca: TfrmftrBorderoCobranca
  Caption = 'Filtro de Border'#244' de Cobran'#231'a'
  ClientHeight = 178
  ClientWidth = 519
  ExplicitWidth = 525
  ExplicitHeight = 207
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 118
    Width = 519
    ExplicitTop = 105
    ExplicitWidth = 519
    inherited btnCancelar: TcxButton
      Left = 214
      LookAndFeel.SkinName = ''
      ExplicitLeft = 214
    end
    inherited btnConfirmar: TcxButton
      Left = 315
      LookAndFeel.SkinName = ''
      ExplicitLeft = 315
    end
    inherited btnFechar: TcxButton
      Left = 416
      LookAndFeel.SkinName = ''
      ExplicitLeft = 416
    end
  end
  inherited pnlDados: TPanel
    Width = 519
    Height = 118
    ExplicitWidth = 519
    ExplicitHeight = 105
    inherited pgcManutencao: TPageControl
      Width = 515
      Height = 114
      ExplicitWidth = 515
      ExplicitHeight = 101
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 507
        ExplicitHeight = 73
        inherited pnlDadosPrincipais: TPanel
          Width = 507
          Height = 86
          ExplicitWidth = 507
          ExplicitHeight = 73
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 503
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpCodBordero: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 107
              Height = 69
              Align = alLeft
              Caption = '| C'#243'd. Border'#244' |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtBordero: TcxTextEdit
                Left = 10
                Top = 32
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 87
              end
            end
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 120
              Top = 7
              Width = 112
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 32
                Width = 93
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'DIGITADO'
                  'FATURADO'
                  'CANCELADO')
                ItemIndex = 0
              end
            end
            object grpAno: TGroupBox
              AlignWithMargins = True
              Left = 388
              Top = 7
              Width = 107
              Height = 69
              Align = alLeft
              Caption = '| Ano |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object edtAno: TcxTextEdit
                Left = 10
                Top = 32
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 87
              end
            end
            object grpMes: TGroupBox
              AlignWithMargins = True
              Left = 238
              Top = 7
              Width = 144
              Height = 69
              Align = alLeft
              Caption = '| M'#234's |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object cbbMes: TJvComboBox
                Left = 10
                Top = 32
                Width = 124
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'JANEIRO'
                  'FEVEREIRO'
                  'MAR'#199'O'
                  'ABRIL'
                  'MAIO'
                  'JUNHO'
                  'JULHO'
                  'AGOSTO'
                  'SETEMBRO'
                  'OUTUBRO'
                  'NOVEMBRO'
                  'DEZEMBRO')
                ItemIndex = 0
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 136
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 376
    PixelsPerInch = 96
  end
end
