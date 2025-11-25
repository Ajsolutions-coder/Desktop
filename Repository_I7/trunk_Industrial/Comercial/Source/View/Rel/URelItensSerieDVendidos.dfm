inherited frmRelItensSerieDVendidos: TfrmRelItensSerieDVendidos
  Caption = 'Relat'#243'rio Itens S'#233'rie D Vendidos'
  ClientHeight = 165
  ClientWidth = 345
  ExplicitWidth = 351
  ExplicitHeight = 194
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 119
    Width = 345
    ExplicitTop = 119
    ExplicitWidth = 345
    inherited btnCancelar: TBitBtn
      Left = 84
      ExplicitLeft = 84
    end
    inherited btnConfirmar: TBitBtn
      Left = 212
      OnClick = btnConfirmarClick
      ExplicitLeft = 212
    end
  end
  inherited pnlDados: TPanel
    Width = 345
    Height = 119
    ExplicitWidth = 345
    ExplicitHeight = 119
    inherited pgcManutencao: TPageControl
      Width = 341
      Height = 115
      ExplicitWidth = 341
      ExplicitHeight = 115
      inherited tsFiltros: TTabSheet
        inherited pnlFiltros: TPanel
          Width = 333
          Height = 87
          ExplicitWidth = 333
          ExplicitHeight = 87
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 329
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpDataVenda: TGroupBox
              AlignWithMargins = True
              Left = 128
              Top = 7
              Width = 194
              Height = 69
              Align = alRight
              Caption = '| Per'#237'odo da consulta |'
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
              TabOrder = 1
              object lbl3: TLabel
                Left = 10
                Top = 22
                Width = 53
                Height = 13
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 100
                Top = 22
                Width = 48
                Height = 13
                Caption = 'Data Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 37
                Width = 84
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
                Left = 100
                Top = 37
                Width = 84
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
            object grpTipo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 115
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 34
                Width = 95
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
                Text = 'DIGITADO'
                Items.Strings = (
                  'TODOS'
                  'DIGITADO'
                  'CANCELADO')
                ItemIndex = 1
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 333
        ExplicitHeight = 87
        inherited pnlConfRDPrint: TPanel
          Width = 333
          Height = 87
          ExplicitWidth = 333
          ExplicitHeight = 87
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
