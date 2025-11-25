inherited FrmRelEtiquetasCostureiro: TFrmRelEtiquetasCostureiro
  Caption = ''
  ClientHeight = 153
  ClientWidth = 268
  OnClose = FormClose
  ExplicitWidth = 274
  ExplicitHeight = 182
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 107
    Width = 268
    ExplicitTop = 132
    ExplicitWidth = 292
    DesignSize = (
      268
      46)
    inherited btnCancelar: TBitBtn
      Left = 6
      ExplicitLeft = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 140
      OnClick = btnConfirmarClick
      ExplicitLeft = 140
    end
  end
  inherited pnlDados: TPanel
    Width = 268
    Height = 107
    ExplicitWidth = 292
    ExplicitHeight = 132
    inherited pgcManutencao: TPageControl
      Width = 264
      Height = 103
      ExplicitWidth = 288
      ExplicitHeight = 128
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 25
        ExplicitWidth = 371
        ExplicitHeight = 196
        inherited pnlFiltros: TPanel
          Width = 256
          Height = 75
          ExplicitWidth = 280
          ExplicitHeight = 100
          object grpGondolaPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 0
            Top = 3
            Width = 258
            Height = 76
            Caption = 'Per'#237'odo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object Llbl3: TLabel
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
            object Llbl4: TLabel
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
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 371
        ExplicitHeight = 196
        inherited pnlConfRDPrint: TPanel
          Width = 256
          Height = 75
          ExplicitWidth = 371
          ExplicitHeight = 196
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 304
    Top = 376
  end
end
