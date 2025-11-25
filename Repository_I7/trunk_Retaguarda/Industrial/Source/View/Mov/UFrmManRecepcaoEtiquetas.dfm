inherited FrmManRecepcaoEtiquetas: TFrmManRecepcaoEtiquetas
  Caption = ''
  ClientHeight = 314
  ClientWidth = 706
  OnKeyDown = nil
  ExplicitWidth = 712
  ExplicitHeight = 343
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 276
    Width = 706
    Height = 38
    ExplicitTop = 276
    ExplicitWidth = 706
    ExplicitHeight = 38
    inherited btnFechar: TBitBtn
      Left = 573
      Top = 0
      TabOrder = 1
      ExplicitLeft = 573
      ExplicitTop = 0
    end
    inherited btnCancelar: TBitBtn
      Left = 422
      Top = 3
      ExplicitLeft = 422
      ExplicitTop = 3
    end
    inherited btnConfirmar: TBitBtn
      Left = 573
      Top = 3
      TabOrder = 0
      ExplicitLeft = 573
      ExplicitTop = 3
    end
  end
  inherited pnlDados: TPanel
    Width = 706
    Height = 276
    ExplicitWidth = 706
    ExplicitHeight = 276
    inherited pgcManutencao: TPageControl
      Width = 702
      Height = 272
      ExplicitWidth = 702
      ExplicitHeight = 272
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 694
        ExplicitHeight = 244
        inherited pnlDadosPrincipais: TPanel
          Top = 41
          Width = 694
          Height = 203
          ExplicitTop = 41
          ExplicitWidth = 694
          ExplicitHeight = 203
          object pnl1: TPanel
            Left = 2
            Top = 57
            Width = 690
            Height = 144
            Align = alClient
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label9: TLabel
              Left = 18
              Top = 12
              Width = 41
              Height = 13
              Caption = 'Controle'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 162
              Top = 12
              Width = 102
              Height = 13
              Caption = 'Descri'#231#227'o do Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 162
              Top = 76
              Width = 33
              Height = 13
              Caption = 'Pontos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 256
              Top = 76
              Width = 50
              Height = 13
              Caption = 'Costureiro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 562
              Top = 76
              Width = 49
              Height = 13
              Caption = 'Sequencia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCostureiro: TcxTextEdit
              Left = 256
              Top = 94
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 288
            end
            object edtSequencia: TcxTextEdit
              Left = 562
              Top = 95
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 111
            end
            object edtControle: TcxTextEdit
              Left = 18
              Top = 31
              Properties.Alignment.Horz = taCenter
              TabOrder = 2
              Width = 121
            end
            object edtProduto: TcxTextEdit
              Left = 162
              Top = 31
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 511
            end
            object edtPontos: TcxTextEdit
              Left = 162
              Top = 95
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 76
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 690
            Height = 55
            Align = alTop
            Color = 13565951
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
            object Label1: TLabel
              Left = 317
              Top = -2
              Width = 10
              Height = 19
              Caption = '|'
            end
            object Label2: TLabel
              Left = 317
              Top = 19
              Width = 10
              Height = 19
              Caption = '|'
            end
            object Label3: TLabel
              Left = 317
              Top = 34
              Width = 10
              Height = 19
              Caption = '|'
            end
            object Label4: TLabel
              Left = 317
              Top = 8
              Width = 10
              Height = 19
              Caption = '|'
            end
            object lbl1: TLabel
              Left = 437
              Top = -1
              Width = 66
              Height = 19
              Caption = 'Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object edtBarras: TEdit
              Left = 18
              Top = 9
              Width = 281
              Height = 33
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -21
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnExit = edtBarrasExit
            end
            object edtEmissao: TJvDateEdit
              Left = 437
              Top = 19
              Width = 144
              Height = 27
              ShowNullDate = False
              TabOrder = 1
            end
          end
        end
        object pnl3: TPanel
          Left = 0
          Top = 0
          Width = 694
          Height = 41
          Align = alTop
          Caption = 'RECEP'#199#195'O DE ETIQUETAS'
          Color = 13565951
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentFont = False
          TabOrder = 1
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 160
    Top = 232
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 224
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 273
    PixelsPerInch = 96
  end
end
