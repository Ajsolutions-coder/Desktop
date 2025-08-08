inherited FrmDescontoAcrescimoCupom: TFrmDescontoAcrescimoCupom
  Caption = ''
  ClientHeight = 353
  ClientWidth = 294
  ExplicitWidth = 300
  ExplicitHeight = 382
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 307
    Width = 294
    ExplicitTop = 307
    ExplicitWidth = 294
    inherited btnFechar: TBitBtn
      Left = 162
      ExplicitLeft = 162
    end
    inherited btnConfirmar: TBitBtn
      Left = 148
      Width = 140
      ExplicitLeft = 148
      ExplicitWidth = 140
    end
    inherited btnCancelar: TBitBtn
      Left = 6
      Width = 140
      ExplicitLeft = 6
      ExplicitWidth = 140
    end
  end
  inherited pnlDados: TPanel
    Width = 294
    Height = 307
    ExplicitWidth = 294
    ExplicitHeight = 307
    inherited pgcManutencao: TPageControl
      Width = 290
      Height = 303
      ExplicitWidth = 290
      ExplicitHeight = 303
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 282
        ExplicitHeight = 275
        inherited pnlDadosPrincipais: TPanel
          Width = 282
          Height = 275
          ExplicitWidth = 282
          ExplicitHeight = 275
          object lblDescricao: TLabel
            Left = 2
            Top = 2
            Width = 278
            Height = 43
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            ExplicitLeft = 4
            ExplicitTop = 10
            ExplicitWidth = 412
          end
          object lblMenuFiscal: TLabel
            Left = 2
            Top = 246
            Width = 278
            Height = 26
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = '[Ctrl+F12]: Menu Fiscal'
            Color = clBtnFace
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            ExplicitTop = 241
            ExplicitWidth = 282
          end
          object rgTipo: TcxRadioGroup
            Left = 2
            Top = 45
            Align = alTop
            Alignment = alCenterCenter
            ParentFont = False
            Properties.Items = <
              item
                Caption = '[F2] - Valor '
              end
              item
                Caption = '[F3] - Percentual'
              end
              item
                Caption = '[F4] - Total'
              end>
            ItemIndex = 0
            Style.BorderColor = clAppWorkSpace
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -21
            Style.Font.Name = 'Arial'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Height = 112
            Width = 278
          end
          object edtValor: TJvCalcEdit
            Left = 2
            Top = 157
            Width = 278
            Height = 89
            Align = alTop
            Alignment = taCenter
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -67
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = False
            OnChange = edtValorChange
            OnKeyDown = edtValorKeyDown
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 400
    PixelsPerInch = 96
  end
end
