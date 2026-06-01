inherited FrmManNCM: TFrmManNCM
  Caption = 'Manuten'#231#227'o de NCM'
  ClientHeight = 237
  ClientWidth = 834
  ExplicitWidth = 850
  ExplicitHeight = 276
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 177
    Width = 834
    ExplicitTop = 177
    ExplicitWidth = 834
    inherited btnCancelar: TcxButton
      Left = 529
      LookAndFeel.SkinName = ''
      ExplicitLeft = 529
    end
    inherited btnConfirmar: TcxButton
      Left = 630
      LookAndFeel.SkinName = ''
      ExplicitLeft = 630
    end
    inherited btnFechar: TcxButton
      Left = 731
      LookAndFeel.SkinName = ''
      ExplicitLeft = 731
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 834
    Height = 177
    ExplicitWidth = 834
    ExplicitHeight = 177
    inherited pgcManutencao: TPageControl
      Width = 830
      Height = 173
      ExplicitWidth = 830
      ExplicitHeight = 173
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 822
        ExplicitHeight = 145
        inherited pnlDadosPrincipais: TPanel
          Width = 822
          Height = 145
          ExplicitWidth = 822
          ExplicitHeight = 145
          object Label1: TLabel
            Left = 12
            Top = 13
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 12
            Top = 97
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtNCM_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 215
            Top = 13
            Width = 82
            Height = 13
            Caption = 'Al'#237'quota Nacional'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 319
            Top = 13
            Width = 92
            Height = 13
            Caption = 'Al'#237'quota Importada'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label26: TLabel
            Left = 12
            Top = 55
            Width = 35
            Height = 13
            Caption = 'G'#234'nero'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 423
            Top = 13
            Width = 83
            Height = 13
            Caption = 'Al'#237'quota Estadual'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 527
            Top = 13
            Width = 85
            Height = 13
            Caption = 'Al'#237'quota Municipal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 114
            Top = 13
            Width = 31
            Height = 13
            Caption = 'Status'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtNCM_DESCRICAO: TcxDBTextEdit
            Left = 12
            Top = 113
            DataBinding.DataField = 'NCM_DESCRICAO'
            DataBinding.DataSource = DMNCM.dsTB_NCM
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 7
            Width = 793
          end
          object dbedtNCM_CODIGO: TcxDBTextEdit
            Left = 12
            Top = 29
            DataBinding.DataField = 'NCM_CODIGO'
            DataBinding.DataSource = DMNCM.dsTB_NCM
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clWindow
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = dbedtNCM_CODIGOExit
            Width = 96
          end
          object dbedtNCM_ALIQ_NAC: TJvDBCalcEdit
            Left = 215
            Top = 29
            Width = 98
            Height = 21
            DisplayFormat = ',0.00'
            TabOrder = 2
            DecimalPlacesAlwaysShown = False
            DataField = 'NCM_ALIQ_NAC'
            DataSource = DMNCM.dsTB_NCM
          end
          object dbedtNCM_ALIQ_IMP: TJvDBCalcEdit
            Left = 319
            Top = 29
            Width = 98
            Height = 21
            DisplayFormat = ',0.00'
            TabOrder = 3
            DecimalPlacesAlwaysShown = False
            DataField = 'NCM_ALIQ_IMP'
            DataSource = DMNCM.dsTB_NCM
          end
          object dbcbbNCM_GENERO: TJvDBComboBox
            Left = 12
            Top = 71
            Width = 793
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NCM_GENERO'
            DataSource = DMNCM.dsTB_NCM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '00 - SERVI'#199'O'
              '01 - ANIMAIS VIVOS'
              '02 - CARNES E MIUDEZAS, COMEST'#205'VEIS'
              
                '03 - PEIXES E CRUST'#193'CEOS, MOLUSCOS E OS OUTROS INVERTEBRADOS AQU' +
                #193'TICOS'
              
                '04 - LEITE E LATIC'#205'NIOS; OVOS DE AVES; MEL NATURAL; PRODUTOS COM' +
                'EST'#205'VEIS DE ORIGEM ANIMAL, N'#195'O ESPECIFICADOS NEM COMPREENDIDOS E' +
                'M OUTROS CAP'#205'TULOS DA TIPI'
              
                '05 - OUTROS PRODUTOS DE ORIGEM ANIMAL, N'#195'O ESPECIFICADOS NEM COM' +
                'PREENDIDOS EM OUTROS CAP'#205'TULOS DA TIPI'
              '06 - PLANTAS VIVAS E PRODUTOS DE FLORICULTURA'
              
                '07 - PRODUTOS HORT'#205'COLAS, PLANTAS, RA'#205'ZES E TUB'#201'RCULOS, COMEST'#205'V' +
                'EIS'
              '08 - FRUTAS; CASCAS DE C'#205'TRICOS E DE MEL'#213'ES'
              '09 - CAF'#201', CH'#193', MATE E ESPECIARIAS'
              '10 - CEREAIS'
              
                '11 - PRODUTOS DA IND'#218'STRIA DE MOAGEM; MALTE; AMIDOS E F'#201'CULAS; I' +
                'NULINA; GL'#218'TEN DE TRIGO'
              
                '12 - SEMENTES E FRUTOS OLEAGINOSOS; GR'#195'OS, SEMENTES E FRUTOS DIV' +
                'ERSOS; PLANTAS INDUSTRIAIS OU MEDICINAIS; PALHA E FORRAGEM'
              '13 - GOMAS, RESINAS E OUTROS SUCOS E EXTRATOS VEGETAIS'
              
                '14 - MAT'#201'RIAS PARA ENTRAN'#199'AR E OUTROS PRODUTOS DE ORIGEM VEGETAL' +
                ', N'#195'O ESPECIFICADAS NEM COMPREENDIDAS EM OUTROS CAP'#205'TULOS DA NCM'
              
                '15 - GORDURAS E '#211'LEOS ANIMAIS OU VEGETAIS; PRODUTOS DA SUA DISSO' +
                'CIA'#199#195'O; GORDURAS ALIMENTARES ELABORADAS; CERAS DE ORIGEM ANIMAL ' +
                'OU VEGETAL'
              
                '16 - PREPARA'#199#213'ES DE CARNE, DE PEIXES OU DE CRUST'#193'CEOS, DE MOLUSC' +
                'OS OU DE OUTROS INVERTEBRADOS AQU'#193'TICOS'
              '17 - A'#199#218'CARES E PRODUTOS DE CONFEITARIA'
              '18 - CACAU E SUAS PREPARA'#199#213'ES'
              
                '19 - PREPARA'#199#213'ES '#192' BASE DE CEREAIS, FARINHAS, AMIDOS, F'#201'CULAS OU' +
                ' DE LEITE; PRODUTOS DE PASTELARIA'
              
                '20 - PREPARA'#199#213'ES DE PRODUTOS HORT'#205'COLAS, DE FRUTAS OU DE OUTRAS ' +
                'PARTES DE PLANTAS'
              '21 - PREPARA'#199#213'ES ALIMENT'#205'CIAS DIVERSAS'
              '22 - BEBIDAS, L'#205'QUIDOS ALCO'#211'LICOS E VINAGRES'
              
                '23 - RES'#205'DUOS E DESPERD'#205'CIOS DAS IND'#218'STRIAS ALIMENTARES; ALIMENT' +
                'OS PREPARADOS PARA ANIMAIS'
              '24 - FUMO (TABACO) E SEUS SUCED'#194'NEOS, MANUFATURADOS'
              '25 - SAL; ENXOFRE; TERRAS E PEDRAS; GESSO, CAL E CIMENTO'
              '26 - MIN'#201'RIOS, ESC'#211'RIAS E CINZAS'
              
                '27 - COMBUST'#205'VEIS MINERAIS, '#211'LEOS MINERAIS E PRODUTOS DE SUA DES' +
                'TILA'#199#195'O; MAT'#201'RIAS BETUMINOSAS; CERAS MINERAIS'
              
                '28 - PRODUTOS QU'#205'MICOS INORG'#194'NICOS; COMPOSTOS INORG'#194'NICOS OU ORG' +
                #194'NICOS DE METAIS PRECIOSOS, DE ELEMENTOS RADIOATIVOS, DE METAIS ' +
                'DAS TERRAS RARAS OU DE IS'#211'TOPOS'
              '29 - PRODUTOS QU'#205'MICOS ORG'#194'NICOS'
              '30 - PRODUTOS FARMAC'#202'UTICOS'
              '31 - ADUBOS OU FERTILIZANTES'
              
                '32 - EXTRATOS TANANTES E TINTORIAIS; TANINOS E SEUS DERIVADOS; P' +
                'IGMENTOS E OUTRAS MAT'#201'RIAS CORANTES, TINTAS E VERNIZES, M'#193'STIQUE' +
                'S; TINTAS DE ESCREVER'
              
                '33 - '#211'LEOS ESSENCIAIS E RESIN'#211'IDES; PRODUTOS DE PERFUMARIA OU DE' +
                ' TOUCADOR PREPARADOS E PREPARA'#199#213'ES COSM'#201'TICAS'
              
                '35 - MAT'#201'RIAS ALBUMIN'#211'IDES; PRODUTOS '#192' BASE DE AMIDOS OU DE F'#201'CU' +
                'LAS MODIFICADOS; COLAS; ENZIMAS'
              
                '36 - P'#211'LVORAS E EXPLOSIVOS; ARTIGOS DE PIROTECNIA; F'#211'SFOROS; LIG' +
                'AS PIROF'#211'RICAS; MAT'#201'RIAS INFLAM'#193'VEIS'
              '37 - PRODUTOS PARA FOTOGRAFIA E CINEMATOGRAFIA'
              '38 - PRODUTOS DIVERSOS DAS IND'#218'STRIAS QU'#205'MICAS'
              '39 - PL'#193'STICOS E SUAS OBRAS'
              '40 - BORRACHA E SUAS OBRAS'
              '41 - PELES, EXCETO A PELETERIA (PELES COM P'#202'LO*), E COUROS'
              
                '42 - OBRAS DE COURO; ARTIGOS DE CORREEIRO OU DE SELEIRO; ARTIGOS' +
                ' DE VIAGEM, BOLSAS E ARTEFATOS SEMELHANTES; OBRAS DE TRIPA'
              
                '43 - PELETERIA (PELES COM P'#202'LO*) E SUAS OBRAS; PELETERIA (PELES ' +
                'COM P'#202'LO*) ARTIFICIAL'
              '44 - MADEIRA, CARV'#195'O VEGETAL E OBRAS DE MADEIRA'
              '45 - CORTI'#199'A E SUAS OBRAS'
              '46 - OBRAS DE ESPARTARIA OU DE CESTARIA'
              
                '47 - PASTAS DE MADEIRA OU DE OUTRAS MAT'#201'RIAS FIBROSAS CELUL'#211'SICA' +
                'S; PAPEL OU CART'#195'O DE RECICLAR (DESPERD'#205'CIOS E APARAS)'
              
                '48 - PAPEL E CART'#195'O; OBRAS DE PASTA DE CELULOSE, DE PAPEL OU DE ' +
                'CART'#195'O'
              
                '49 - LIVROS, JORNAIS, GRAVURAS E OUTROS PRODUTOS DAS IND'#218'STRIAS ' +
                'GR'#193'FICAS; TEXTOS MANUSCRITOS OU DATILOGRAFADOS, PLANOS E PLANTAS'
              '50 - SEDA'
              '51 - L'#195' E P'#202'LOS FINOS OU GROSSEIROS; FIOS E TECIDOS DE CRINA'
              '52 - ALGOD'#195'O'
              
                '53 - OUTRAS FIBRAS T'#202'XTEIS VEGETAIS; FIOS DE PAPEL E TECIDO DE F' +
                'IOS DE PAPEL'
              '54 - FILAMENTOS SINT'#201'TICOS OU ARTIFICIAIS'
              '55 - FIBRAS SINT'#201'TICAS OU ARTIFICIAIS, DESCONT'#205'NUAS'
              
                '56 - PASTAS ('#8220'OUATES'#8221'), FELTROS E FALSOS TECIDOS; FIOS ESPECIAIS' +
                '; CORD'#201'IS, CORDAS E CABOS; ARTIGOS DE CORDOARIA'
              
                '57 - TAPETES E OUTROS REVESTIMENTOS PARA PAVIMENTOS, DE MAT'#201'RIAS' +
                ' T'#202'XTEIS'
              
                '58 - TECIDOS ESPECIAIS; TECIDOS TUFADOS; RENDAS; TAPE'#199'ARIAS; PAS' +
                'SAMANARIAS; BORDADOS'
              
                '59 - TECIDOS IMPREGNADOS, REVESTIDOS, RECOBERTOS OU ESTRATIFICAD' +
                'OS; ARTIGOS PARA USOS T'#201'CNICOS DE MAT'#201'RIAS T'#202'XTEIS'
              '60 - TECIDOS DE MALHA'
              '61 - VESTU'#193'RIO E SEUS ACESS'#211'RIOS, DE MALHA'
              '62 - VESTU'#193'RIO E SEUS ACESS'#211'RIOS, EXCETO DE MALHA'
              
                '63 - OUTROS ARTEFATOS T'#202'XTEIS CONFECCIONADOS; SORTIDOS; ARTEFATO' +
                'S DE MAT'#201'RIAS T'#202'XTEIS, CAL'#199'ADOS, CHAP'#201'US E ARTEFATOS DE USO SEME' +
                'LHANTE, USADOS; TRAPOS'
              '64 - CAL'#199'ADOS, POLAINAS E ARTEFATOS SEMELHANTES, E SUAS PARTES'
              '65 - CHAP'#201'US E ARTEFATOS DE USO SEMELHANTE, E SUAS PARTES'
              
                '66 - GUARDA-CHUVAS, SOMBRINHAS, GUARDA-S'#211'IS, BENGALAS, BENGALAS-' +
                'ASSENTOS, CHICOTES, E SUAS PARTES'
              
                '67 - PENAS E PENUGEM PREPARADAS, E SUAS OBRAS; FLORES ARTIFICIAI' +
                'S; OBRAS DE CABELO'
              
                '68 - OBRAS DE PEDRA, GESSO, CIMENTO, AMIANTO, MICA OU DE MAT'#201'RIA' +
                'S SEMELHANTES'
              '69 - PRODUTOS CER'#194'MICOS'
              '70 - VIDRO E SUAS OBRAS'
              
                '71 - P'#201'ROLAS NATURAIS OU CULTIVADAS, PEDRAS PRECIOSAS OU SEMIPRE' +
                'CIOSAS E SEMELHANTES, METAIS PRECIOSOS, METAIS FOLHEADOS OU CHAP' +
                'EADOS DE METAIS PRECIOSOS, E SUAS OBRAS; BIJUTERIAS; MOEDAS'
              '72 - FERRO FUNDIDO, FERRO E A'#199'O'
              '73 - OBRAS DE FERRO FUNDIDO, FERRO OU A'#199'O'
              '74 - COBRE E SUAS OBRAS'
              '75 - N'#205'QUEL E SUAS OBRAS'
              '76 - ALUM'#205'NIO E SUAS OBRAS'
              '77 - (RESERVADO PARA UMA EVENTUAL UTILIZA'#199#195'O FUTURA NO SH)'
              '78 - CHUMBO E SUAS OBRAS'
              '79 - ZINCO E SUAS OBRAS'
              '80 - ESTANHO E SUAS OBRAS'
              
                '81 - OUTROS METAIS COMUNS; CERAMAIS ('#8220'CERMETS'#8221'); OBRAS DESSAS MA' +
                'T'#201'RIAS'
              
                '82 - FERRAMENTAS, ARTEFATOS DE CUTELARIA E TALHERES, E SUAS PART' +
                'ES, DE METAIS COMUNS'
              '83 - OBRAS DIVERSAS DE METAIS COMUNS'
              
                '84 - REATORES NUCLEARES, CALDEIRAS, M'#193'QUINAS, APARELHOS E INSTRU' +
                'MENTOS MEC'#194'NICOS, E SUAS PARTES'
              
                '85 - M'#193'QUINAS, APARELHOS E MATERIAIS EL'#201'TRICOS, E SUAS PARTES; A' +
                'PARELHOS DE GRAVA'#199#195'O OU DE REPRODU'#199#195'O DE SOM, APARELHOS DE GRAVA' +
                #199#195'O OU DE REPRODU'#199#195'O DE IMAGENS E DE SOM EM TELEVIS'#195'O, E SUAS PA' +
                'RTES E ACESS'#211'RIOS'
              
                '86 - VE'#205'CULOS E MATERIAL PARA VIAS F'#201'RREAS OU SEMELHANTES, E SUA' +
                'S PARTES; APARELHOS MEC'#194'NICOS (INCLU'#205'DOS OS ELETROMEC'#194'NICOS) DE ' +
                'SINALIZA'#199#195'O PARA VIAS DE COMUNICA'#199#195'O'
              
                '87 - VE'#205'CULOS AUTOM'#211'VEIS, TRATORES, CICLOS E OUTROS VE'#205'CULOS TER' +
                'RESTRES, SUAS PARTES E ACESS'#211'RIOS'
              '88 - AERONAVES E APARELHOS ESPACIAIS, E SUAS PARTES'
              '89 - EMBARCA'#199#213'ES E ESTRUTURAS FLUTUANTES'
              
                '90 - INSTRUMENTOS E APARELHOS DE '#211'PTICA, FOTOGRAFIA OU CINEMATOG' +
                'RAFIA, MEDIDA, CONTROLE OU DE PRECIS'#195'O; INSTRUMENTOS E APARELHOS' +
                ' M'#201'DICO-CIR'#218'RGICOS; SUAS PARTES E ACESS'#211'RIOS'
              '91 - APARELHOS DE RELOJOARIA E SUAS PARTES'
              '92 - INSTRUMENTOS MUSICAIS, SUAS PARTES E ACESS'#211'RIOS'
              '93 - ARMAS E MUNI'#199#213'ES; SUAS PARTES E ACESS'#211'RIOS'
              
                '94 - M'#211'VEIS, MOBILI'#193'RIO M'#201'DICO-CIR'#218'RGICO; COLCH'#213'ES; ILUMINA'#199#195'O E' +
                ' CONSTRU'#199#195'O PR'#201'-FABRICADAS'
              
                '95 - BRINQUEDOS, JOGOS, ARTIGOS PARA DIVERTIMENTO OU PARA ESPORT' +
                'E; SUAS PARTES E ACESS'#211'RIOS'
              '96 - OBRAS DIVERSAS'
              '97 - OBJETOS DE ARTE, DE COLE'#199#195'O E ANTIGUIDADES'
              '98 - (RESERVADO PARA USOS ESPECIAIS PELAS PARTES CONTRATANTES)'
              
                '99 - OPERA'#199#213'ES ESPECIAIS (UTILIZADO EXCLUSIVAMENTE PELO BRASIL P' +
                'ARA CLASSIFICAR OPERA'#199#213'ES ESPECIAIS NA EXPORTA'#199#195'O)')
            ParentFont = False
            TabOrder = 6
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '00'
              '01'
              '02'
              '03'
              '04'
              '05'
              '06'
              '07'
              '08'
              '09'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31'
              '32'
              '33'
              '35'
              '36'
              '37'
              '38'
              '39'
              '40'
              '41'
              '42'
              '43'
              '44'
              '45'
              '46'
              '47'
              '48'
              '49'
              '50'
              '51'
              '52'
              '53'
              '54'
              '55'
              '56'
              '57'
              '58'
              '59'
              '60'
              '61'
              '62'
              '63'
              '64'
              '65'
              '66'
              '67'
              '68'
              '69'
              '70'
              '71'
              '72'
              '73'
              '74'
              '75'
              '76'
              '77'
              '78'
              '79'
              '80'
              '81'
              '82'
              '83'
              '84'
              '85'
              '86'
              '87'
              '88'
              '89'
              '90'
              '91'
              '92'
              '93'
              '94'
              '95'
              '96'
              '97'
              '98'
              '99')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object edtNCM_ALIQ_EST: TJvDBCalcEdit
            Left = 423
            Top = 29
            Width = 98
            Height = 21
            DisplayFormat = ',0.00'
            TabOrder = 4
            DecimalPlacesAlwaysShown = False
            DataField = 'NCM_ALIQ_EST'
            DataSource = DMNCM.dsTB_NCM
          end
          object edtNCM_ALIQ_MUN: TJvDBCalcEdit
            Left = 527
            Top = 29
            Width = 98
            Height = 21
            DisplayFormat = ',0.00'
            TabOrder = 5
            DecimalPlacesAlwaysShown = False
            DataField = 'NCM_ALIQ_MUN'
            DataSource = DMNCM.dsTB_NCM
          end
          object dbcbbNCM_STATUS: TJvDBComboBox
            Left = 114
            Top = 29
            Width = 95
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NCM_STATUS'
            DataSource = DMNCM.dsTB_NCM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 272
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 432
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 144
    Top = 432
    PixelsPerInch = 96
    object cxstylCor4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
