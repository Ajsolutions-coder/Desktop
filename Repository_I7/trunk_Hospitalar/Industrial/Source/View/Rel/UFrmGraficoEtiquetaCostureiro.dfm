inherited FrmGraficoEtiquetaCostureiro: TFrmGraficoEtiquetaCostureiro
  Caption = ''
  ClientHeight = 179
  ClientWidth = 290
  OnClose = FormClose
  ExplicitWidth = 296
  ExplicitHeight = 208
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 133
    Width = 290
    ExplicitTop = 147
    ExplicitWidth = 292
    inherited btnCancelar: TBitBtn
      Left = 18
      ExplicitLeft = 18
    end
    inherited btnConfirmar: TBitBtn
      Left = 141
      OnClick = btnConfirmarClick
      ExplicitLeft = 141
    end
  end
  inherited pnlDados: TPanel
    Width = 290
    Height = 133
    ExplicitWidth = 292
    ExplicitHeight = 147
    inherited pgcManutencao: TPageControl
      Width = 286
      Height = 129
      ExplicitWidth = 288
      ExplicitHeight = 143
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 280
        ExplicitHeight = 115
        inherited pnlFiltros: TPanel
          Width = 278
          Height = 101
          ExplicitWidth = 280
          ExplicitHeight = 115
        end
        object grpGondola1: TGroupBox
          AlignWithMargins = True
          Left = 7
          Top = 10
          Width = 258
          Height = 76
          Caption = 'Per'#237'odo'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          object Label1: TLabel
            Left = 5
            Top = 22
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 135
            Top = 22
            Width = 48
            Height = 13
            Caption = 'Data Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtDataInicial: TJvDateEdit
            Left = 5
            Top = 37
            Width = 115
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
          object edtDataFinal: TJvDateEdit
            Left = 135
            Top = 37
            Width = 115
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
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 280
        ExplicitHeight = 115
        inherited pnlConfRDPrint: TPanel
          Width = 278
          Height = 101
          ExplicitWidth = 280
          ExplicitHeight = 115
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
