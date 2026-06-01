inherited frmRelFechamentoEmpresa: TfrmRelFechamentoEmpresa
  Caption = 'frmRelFechamentoEmpresa'
  ClientHeight = 261
  ClientWidth = 599
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 615
  ExplicitHeight = 300
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 201
    Width = 599
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 201
    ExplicitWidth = 599
    inherited btnCancelar: TBitBtn
      Left = 353
      DoubleBuffered = True
      ExplicitLeft = 353
      ExplicitTop = 2
    end
    inherited btnConfirmar: TBitBtn
      Left = 475
      DoubleBuffered = True
      OnClick = btnConfirmarClick
      ExplicitLeft = 475
      ExplicitTop = 2
    end
  end
  inherited pnlDados: TPanel
    Width = 599
    Height = 201
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 599
    ExplicitHeight = 201
    inherited pgcManutencao: TPageControl
      Width = 595
      Height = 197
      ExplicitWidth = 595
      ExplicitHeight = 197
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 587
        ExplicitHeight = 169
        inherited pnlFiltros: TPanel
          Width = 587
          Height = 169
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 587
          ExplicitHeight = 169
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 583
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 134
              Top = 7
              Width = 231
              Height = 69
              Align = alLeft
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
              TabOrder = 1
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
                Left = 118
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
                Width = 102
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
                Left = 118
                Top = 37
                Width = 102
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
              Width = 121
              Height = 69
              Align = alLeft
              Caption = '| Tipo |'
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
              Visible = False
              object cbbTipoRelatorio: TJvComboBox
                Left = 10
                Top = 33
                Width = 101
                Height = 21
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                ParentFont = False
                TabOrder = 0
                Text = 'SINT'#201'TICO'
                OnChange = cbbTipoRelatorioChange
                Items.Strings = (
                  'SINT'#201'TICO'
                  'ANAL'#205'TICO')
                ItemIndex = 0
              end
            end
            object chk1: TCheckBox
              AlignWithMargins = True
              Left = 489
              Top = 7
              Width = 87
              Height = 69
              Align = alRight
              Caption = 'Listar todos'
              Checked = True
              State = cbChecked
              TabOrder = 2
            end
          end
          object pnl21: TPanel
            Left = 2
            Top = 85
            Width = 583
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpCliente: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 569
              Height = 69
              Align = alClient
              Caption = '| Empresa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtCodigoCliente: TJvComboEdit
                Left = 10
                Top = 32
                Width = 86
                Height = 21
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                  BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                  2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                  00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                  B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                  EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                  FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                  C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                  FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                  E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                  C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                  C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                  DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                  86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                TabOrder = 0
                Text = ''
                OnButtonClick = edtCodigoClienteButtonClick
                OnExit = edtCodigoClienteExit
              end
              object edtNomeCliente: TcxTextEdit
                Left = 99
                Top = 32
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 460
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 587
        ExplicitHeight = 169
        inherited pnlConfRDPrint: TPanel
          Width = 587
          Height = 169
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 587
          ExplicitHeight = 169
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
