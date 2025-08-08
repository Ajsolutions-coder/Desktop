inherited frmFtrNotaSerieD: TfrmFtrNotaSerieD
  Caption = 'Filtros de Notas S'#233'rie D'
  ClientHeight = 165
  ClientWidth = 455
  ExplicitWidth = 461
  ExplicitHeight = 194
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 119
    Width = 455
    ExplicitTop = 119
    ExplicitWidth = 455
    inherited btnFechar: TBitBtn
      Left = 323
      ExplicitLeft = 323
    end
    inherited btnCancelar: TBitBtn
      Left = 197
      ExplicitLeft = 197
    end
    inherited btnConfirmar: TBitBtn
      Left = 322
      ExplicitLeft = 322
    end
  end
  inherited pnlDados: TPanel
    Width = 455
    Height = 119
    ExplicitWidth = 455
    ExplicitHeight = 119
    inherited pgcManutencao: TPageControl
      Width = 451
      Height = 115
      ExplicitWidth = 451
      ExplicitHeight = 115
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 443
        ExplicitHeight = 87
        inherited pnlDadosPrincipais: TPanel
          Width = 443
          Height = 87
          ExplicitWidth = 443
          ExplicitHeight = 87
          object pnlDiversos: TPanel
            Left = 2
            Top = 2
            Width = 439
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpNumero: TGroupBox
              AlignWithMargins = True
              Left = 119
              Top = 7
              Width = 105
              Height = 69
              Align = alLeft
              Caption = '| N'#250'mero |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtNumero: TcxTextEdit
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
                Width = 85
              end
            end
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 230
              Top = 7
              Width = 202
              Height = 69
              Align = alRight
              Caption = '| Data Venda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object lbl1: TLabel
                Left = 10
                Top = 22
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 104
                Top = 22
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtEmissaoInicial: TJvDateEdit
                Left = 10
                Top = 38
                Width = 88
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtEmissaoFinal: TJvDateEdit
                Left = 104
                Top = 38
                Width = 88
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 106
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 32
                Width = 86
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
                  'ATIVO'
                  'CANCELADO')
                ItemIndex = 0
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
