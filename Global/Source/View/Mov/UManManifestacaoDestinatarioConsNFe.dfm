inherited FrmManManifestacaoDestinatarioConsNFe: TFrmManManifestacaoDestinatarioConsNFe
  Caption = 'Manifesta'#231#227'o do Destinat'#225'rio - Consultar NF-e Destinada'
  ClientHeight = 260
  ClientWidth = 565
  ExplicitWidth = 577
  ExplicitHeight = 298
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 200
    Width = 565
    ExplicitTop = 199
    ExplicitWidth = 561
    inherited btnCancelar: TcxButton
      Left = 260
      LookAndFeel.SkinName = ''
      ExplicitLeft = 256
    end
    inherited btnConfirmar: TcxButton
      Left = 361
      Caption = 'Consultar [F12]'
      LookAndFeel.SkinName = ''
      ExplicitLeft = 357
    end
    inherited btnFechar: TcxButton
      Left = 462
      LookAndFeel.SkinName = ''
      ExplicitLeft = 458
    end
  end
  inherited pnlDados: TPanel
    Width = 565
    Height = 200
    ExplicitWidth = 561
    ExplicitHeight = 199
    inherited pgcManutencao: TPageControl
      Width = 561
      Height = 196
      ParentFont = False
      ExplicitWidth = 557
      ExplicitHeight = 195
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Consultar NF-e Destidnadas'
        ParentFont = False
        ExplicitWidth = 553
        ExplicitHeight = 168
        inherited pnlDadosPrincipais: TPanel
          Width = 553
          Height = 168
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 549
          ExplicitHeight = 167
          object grp3: TGroupBox
            Left = 5
            Top = 5
            Width = 543
            Height = 158
            Align = alClient
            Caption = '| Formas de Pesquisa|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 539
            ExplicitHeight = 157
            object rgFormaPesquisa: TRadioGroup
              Left = 5
              Top = 15
              Width = 533
              Height = 138
              Align = alClient
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Pesquisar a partir da '#250'ltima nota consultada'
                'Pesquisar a partir do NSU:'
                'Pesquisar pelo NSU:'
                'Pesquisar pela chave de acesso:')
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              OnClick = rgFormaPesquisaClick
              ExplicitWidth = 529
              ExplicitHeight = 137
            end
            object edtNSU: TcxTextEdit
              Left = 221
              Top = 94
              TabOrder = 2
              Width = 132
            end
            object edtUltimoNSU: TcxTextEdit
              Left = 221
              Top = 65
              TabOrder = 1
              Width = 132
            end
            object mskChaveAcesso: TcxMaskEdit
              Left = 221
              Top = 124
              ParentFont = False
              Properties.EditMask = '#### #### #### #### #### #### #### #### #### #### ####;1'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Text = '                                                      '
              Width = 300
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 376
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 344
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 328
    PixelsPerInch = 96
  end
end
