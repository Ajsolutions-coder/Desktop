inherited frmManAlteraVendedorCliente: TfrmManAlteraVendedorCliente
  Caption = 'Altera Vendedor no Cliente'
  ClientHeight = 221
  ClientWidth = 402
  OnClose = FormClose
  ExplicitWidth = 408
  ExplicitHeight = 250
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 175
    Width = 402
    ExplicitTop = 175
    ExplicitWidth = 402
    inherited btnFechar: TBitBtn
      Left = 270
      ExplicitLeft = 270
    end
    inherited btnConfirmar: TBitBtn
      Left = 270
      ExplicitLeft = 270
    end
    inherited btnCancelar: TBitBtn
      Left = 145
      ExplicitLeft = 145
    end
  end
  inherited pnlDados: TPanel
    Width = 402
    Height = 175
    ExplicitWidth = 402
    ExplicitHeight = 175
    inherited pgcManutencao: TPageControl
      Width = 398
      Height = 171
      ExplicitWidth = 398
      ExplicitHeight = 171
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 390
        ExplicitHeight = 143
        inherited pnlDadosPrincipais: TPanel
          Width = 390
          Height = 143
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 390
          ExplicitHeight = 143
          object pnlLocal: TPanel
            Left = 5
            Top = 5
            Width = 380
            Height = 65
            Align = alTop
            BevelOuter = bvNone
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpCidade: TGroupBox
              Left = 3
              Top = 3
              Width = 374
              Height = 59
              Align = alClient
              Caption = '| Cidade |'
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
              object cbbCidade: TcxLookupComboBox
                Left = 10
                Top = 29
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ImmediateDropDownWhenActivated = True
                Properties.ImmediatePost = True
                Properties.KeyFieldNames = 'CID_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'CID_NOME'
                  end
                  item
                    FieldName = 'EST_SIGLA'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMCidade.dsLISTA_CIDADE
                Properties.PostPopupValueOnTab = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 354
              end
            end
          end
          object pnlVendedor: TPanel
            Left = 5
            Top = 70
            Width = 380
            Height = 68
            Align = alClient
            BevelOuter = bvNone
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpVendedor: TGroupBox
              Left = 3
              Top = 3
              Width = 374
              Height = 62
              Align = alClient
              Caption = '| Vendedor |'
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              object cbbVendedor: TcxLookupComboBox
                Left = 10
                Top = 29
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ImmediateDropDownWhenActivated = True
                Properties.ImmediatePost = True
                Properties.KeyFieldNames = 'VDR_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'VDR_FANTASIA_APELIDO'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMVendedor.dsPESQUISA_VENDEDOR
                Properties.PostPopupValueOnTab = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 354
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
