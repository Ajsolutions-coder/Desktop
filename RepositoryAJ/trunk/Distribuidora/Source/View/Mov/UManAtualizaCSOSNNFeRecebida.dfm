inherited frmManAtualizaCSOSNNFeRecebida: TfrmManAtualizaCSOSNNFeRecebida
  Caption = 'Atualiza CSOSN/CEST NF-e Entrada'
  ClientHeight = 170
  ClientWidth = 270
  ExplicitWidth = 276
  ExplicitHeight = 199
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 124
    Width = 270
    inherited btnFechar: TBitBtn
      Left = 137
    end
    inherited btnCancelar: TBitBtn
      Left = 12
    end
    inherited btnConfirmar: TBitBtn
      Left = 137
    end
  end
  inherited pnlDados: TPanel
    Width = 270
    Height = 124
    inherited pgcManutencao: TPageControl
      Width = 266
      Height = 120
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 258
          Height = 92
          object grpPeriodo: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 248
            Height = 82
            Align = alClient
            Caption = '| Informe o per'#237'odo da consulta |'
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
            ExplicitLeft = 285
            ExplicitTop = 7
            ExplicitWidth = 231
            ExplicitHeight = 69
            object lbl3: TLabel
              Left = 10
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
            object lbl4: TLabel
              Left = 127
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
              Left = 10
              Top = 37
              Width = 111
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
              Left = 127
              Top = 37
              Width = 111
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 336
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 208
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 128
    Top = 320
    PixelsPerInch = 96
  end
end
