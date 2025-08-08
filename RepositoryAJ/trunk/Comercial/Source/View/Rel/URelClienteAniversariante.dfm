inherited frmRelClienteAniversariante: TfrmRelClienteAniversariante
  Caption = 'Listagem de Anivers'#225'rio'
  ClientHeight = 173
  ClientWidth = 387
  ExplicitWidth = 393
  ExplicitHeight = 202
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 127
    Width = 387
    ExplicitTop = 127
    ExplicitWidth = 387
    inherited btnCancelar: TBitBtn
      Left = 126
      ExplicitLeft = 126
    end
    inherited btnConfirmar: TBitBtn
      Left = 254
      OnClick = btnConfirmarClick
      ExplicitLeft = 254
    end
  end
  inherited pnlDados: TPanel
    Width = 387
    Height = 127
    ExplicitWidth = 387
    ExplicitHeight = 127
    inherited pgcManutencao: TPageControl
      Width = 383
      Height = 123
      ExplicitWidth = 383
      ExplicitHeight = 123
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 375
        ExplicitHeight = 95
        inherited pnlFiltros: TPanel
          Width = 375
          Height = 95
          ExplicitWidth = 375
          ExplicitHeight = 95
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 371
            Height = 91
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 118
              Height = 77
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
                Top = 34
                Width = 98
                Height = 19
                Style = csOwnerDrawVariable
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
                  'ATIVOS'
                  'INATIVOS')
                ItemIndex = 0
              end
            end
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 131
              Top = 7
              Width = 233
              Height = 77
              Align = alClient
              Caption = '| M'#234's |'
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
              TabOrder = 1
              object chkJan: TCheckBox
                Left = 10
                Top = 18
                Width = 51
                Height = 17
                Caption = 'Jan'
                TabOrder = 0
              end
              object chkFev: TCheckBox
                Left = 10
                Top = 36
                Width = 51
                Height = 17
                Caption = 'Fev'
                TabOrder = 1
              end
              object chkMar: TCheckBox
                Left = 10
                Top = 54
                Width = 51
                Height = 17
                Caption = 'Mar'
                TabOrder = 2
              end
              object chkAbr: TCheckBox
                Left = 66
                Top = 18
                Width = 51
                Height = 17
                Caption = 'Abr'
                TabOrder = 3
              end
              object chkMai: TCheckBox
                Left = 66
                Top = 36
                Width = 51
                Height = 17
                Caption = 'Mai'
                TabOrder = 4
              end
              object chkJun: TCheckBox
                Left = 66
                Top = 54
                Width = 51
                Height = 17
                Caption = 'Jun'
                TabOrder = 5
              end
              object chkJul: TCheckBox
                Left = 122
                Top = 18
                Width = 51
                Height = 17
                Caption = 'Jul'
                TabOrder = 6
              end
              object chkAgo: TCheckBox
                Left = 122
                Top = 36
                Width = 51
                Height = 17
                Caption = 'Ago'
                TabOrder = 7
              end
              object chkSet: TCheckBox
                Left = 122
                Top = 54
                Width = 51
                Height = 17
                Caption = 'Set'
                TabOrder = 8
              end
              object chkOut: TCheckBox
                Left = 178
                Top = 18
                Width = 51
                Height = 17
                Caption = 'Out'
                TabOrder = 9
              end
              object chkNov: TCheckBox
                Left = 178
                Top = 36
                Width = 51
                Height = 17
                Caption = 'Nov'
                TabOrder = 10
              end
              object chkDez: TCheckBox
                Left = 178
                Top = 54
                Width = 51
                Height = 17
                Caption = 'Dez'
                TabOrder = 11
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 375
        ExplicitHeight = 95
        inherited pnlConfRDPrint: TPanel
          Width = 375
          Height = 95
          ExplicitWidth = 375
          ExplicitHeight = 95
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
