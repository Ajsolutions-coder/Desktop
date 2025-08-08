inherited FrmManNumeracaoControleComanda: TFrmManNumeracaoControleComanda
  Caption = 'Manuten'#231#227'o Numeracao Controle Comanda'
  ClientHeight = 358
  ClientWidth = 442
  ExplicitWidth = 448
  ExplicitHeight = 387
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 312
    Width = 442
    ExplicitTop = 342
    ExplicitWidth = 442
    inherited btnFechar: TBitBtn
      Left = 309
      TabOrder = 2
      ExplicitLeft = 309
    end
    inherited btnCancelar: TBitBtn
      Left = 184
      TabOrder = 1
      ExplicitLeft = 184
    end
    inherited btnConfirmar: TBitBtn
      Left = 309
      TabOrder = 0
      ExplicitLeft = 309
    end
  end
  inherited pnlDados: TPanel
    Width = 442
    Height = 312
    ExplicitWidth = 442
    ExplicitHeight = 342
    inherited pgcManutencao: TPageControl
      Width = 438
      Height = 308
      ExplicitWidth = 438
      ExplicitHeight = 338
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 430
        ExplicitHeight = 310
        inherited pnlDadosPrincipais: TPanel
          Width = 430
          Height = 280
          ExplicitWidth = 430
          ExplicitHeight = 310
          object lbl1: TLabel
            Left = 17
            Top = 15
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 249
            Top = 15
            Width = 70
            Height = 13
            Caption = 'Data Cadastro'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtPMAR_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'NCC_ID'
            DataBinding.DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 121
          end
          object gpb1: TGroupBox
            Left = 17
            Top = 86
            Width = 381
            Height = 82
            Caption = 'Primeiro Bloco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl2: TLabel
              Left = 105
              Top = 19
              Width = 67
              Height = 13
              Caption = 'N'#250'mero Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 255
              Top = 19
              Width = 62
              Height = 13
              Caption = 'N'#250'mero Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Um_Ini: TcxDBTextEdit
              Left = 105
              Top = 38
              DataBinding.DataField = 'NCC_VALOR_UM_INI'
              DataBinding.DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 121
            end
            object Um_Fim: TcxDBTextEdit
              Left = 255
              Top = 38
              DataBinding.DataField = 'NCC_VALOR_UM_FIM'
              DataBinding.DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 121
            end
          end
          object gpb2: TGroupBox
            Left = 17
            Top = 176
            Width = 381
            Height = 82
            Caption = 'Segundo Bloco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl4: TLabel
              Left = 105
              Top = 19
              Width = 67
              Height = 13
              Caption = 'N'#250'mero Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 255
              Top = 19
              Width = 62
              Height = 13
              Caption = 'N'#250'mero Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Dois_Ini: TcxDBTextEdit
              Left = 105
              Top = 38
              DataBinding.DataField = 'NCC_VALOR_DOIS_INI'
              DataBinding.DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 121
            end
            object Dois_Fim: TcxDBTextEdit
              Left = 255
              Top = 38
              DataBinding.DataField = 'NCC_VALOR_DOIS_FIM'
              DataBinding.DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 121
            end
          end
          object dbedtEmissao: TJvDBDateEdit
            Left = 249
            Top = 34
            Width = 149
            Height = 27
            DataField = 'NCC_EMISSAO'
            DataSource = DMNumeracaoControleComanda.dsTB_NUMERACAO_CONTROLE_COMANDA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowNullDate = False
            TabOrder = 1
            OnExit = dbedtEmissaoExit
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 112
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 208
    Top = 408
    PixelsPerInch = 96
  end
end
