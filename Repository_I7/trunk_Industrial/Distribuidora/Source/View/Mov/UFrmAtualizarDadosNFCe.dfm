inherited frmAtualizarDadosNFCe: TfrmAtualizarDadosNFCe
  Caption = 'Atualizar Dados NFC-e (NCM, CEST, CFOP E CSOSN)'
  ClientHeight = 249
  ClientWidth = 316
  ExplicitWidth = 322
  ExplicitHeight = 278
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 203
    Width = 316
    ExplicitTop = 203
    ExplicitWidth = 316
    inherited btnFechar: TBitBtn
      Left = 183
      ExplicitLeft = 183
    end
    inherited btnCancelar: TBitBtn
      Left = 58
      ExplicitLeft = 58
    end
    inherited btnConfirmar: TBitBtn
      Left = 183
      Top = 8
      ExplicitLeft = 183
      ExplicitTop = 8
    end
  end
  inherited pnlDados: TPanel
    Width = 316
    Height = 203
    ExplicitWidth = 316
    ExplicitHeight = 203
    inherited pgcManutencao: TPageControl
      Width = 312
      Height = 199
      ExplicitWidth = 312
      ExplicitHeight = 199
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 304
        ExplicitHeight = 171
        inherited pnlDadosPrincipais: TPanel
          Width = 304
          Height = 171
          ExplicitWidth = 304
          ExplicitHeight = 171
          object pnl5: TPanel
            Left = 2
            Top = 2
            Width = 300
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpChassi: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 96
              Width = 273
              Height = 69
              Caption = '| N'#186' Chassi |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              Visible = False
              object edtChassi: TcxTextEdit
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
                Width = 253
              end
            end
            object grpDataEmissao: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 282
              Height = 69
              Align = alLeft
              Caption = '| Data Emiss'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl4: TLabel
                Left = 10
                Top = 23
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 144
                Top = 23
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtEmissaoInicial: TJvDateEdit
                Left = 10
                Top = 39
                Width = 128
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
                Left = 144
                Top = 39
                Width = 128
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
          end
          object pnl51: TPanel
            Left = 2
            Top = 85
            Width = 300
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpChassi1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 96
              Width = 273
              Height = 69
              Caption = '| N'#186' Chassi |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              Visible = False
              object cxTextEdit1: TcxTextEdit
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
                Width = 253
              end
            end
            object grpDataSaida: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 282
              Height = 69
              Align = alLeft
              Caption = '| Data Sa'#237'da |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl42: TLabel
                Left = 10
                Top = 23
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl52: TLabel
                Left = 144
                Top = 23
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtSaidaInicial: TJvDateEdit
                Left = 10
                Top = 39
                Width = 128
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
              object edtSaidaFinal: TJvDateEdit
                Left = 144
                Top = 39
                Width = 128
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
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 424
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 472
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 528
    PixelsPerInch = 96
  end
end
