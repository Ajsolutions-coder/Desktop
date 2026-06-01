  unit UPrincipalNovo;

interface

uses
  Winapi.TlHelp32,
  Midaslib,
  Midas,
  System.UITypes,
  Windows, Messages, System.SysUtils, System.Classes, shellapi, Variants,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  Vcl.CustomizeDlg, System.Actions, System.StrUtils,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnMenus, Vcl.ActnCtrls,
  Vcl.ComCtrls, UClassGlobal,
   Vcl.Themes,  dxSkinsForm, cxClasses, cxLookAndFeels, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ToolWin, dxGDIPlusClasses,
  Vcl.Buttons, Vcl.Imaging.jpeg, TDI, JvExExtCtrls, JvExtComponent, JvRollOut,
   Vcl.Graphics, System.ImageList, cxGraphics, cxControls,
  cxPC, ACBrBase, ACBrEnterTab,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinscxPCPainter, dxBarBuiltInMenu, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.StdCtrls, cxLocalization, UConfEstacao,
  dxSkinsdxBarPainter, dxRibbonSkins, dxSkinsdxRibbonPainter,
  dxRibbonCustomizationForm, dxRibbon, dxBar, dxRibbonRadialMenu, cxContainer, dxRibbonForm,
  cxEdit, cxLabel, dxGallery, dxGalleryControl,
  dxRibbonBackstageViewGalleryControl, dxRibbonBackstageView,
  cxBarEditItem, cxTextEdit, dxRibbonStatusBar, cxMemo, cxRichEdit, cxStyles,
  cxButtons, Vcl.StdStyleActnCtrls, dxRibbonGallery, dxSkinChooserGallery,
  cxDropDownEdit, cxCheckBox, DateUtils,
  IniFiles, TDBXtreeSQL, cxImageList, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxCore, Vcl.HtmlHelpViewer,
  dxSkinWXI, RTTI, dxUIAClasses;

type

  TFrmPrincipalNovo = class(TdxRibbonForm)
    Timer: TTimer;
    statPrincipal: TStatusBar;
    ilTreeView: TImageList;
    ACBrEnterTab: TACBrEnterTab;
    dxBarManager1: TdxBarManager;
    dxbrPessoas: TdxBar;
    rbnMenu: TdxRibbon;
    dxrbntbCadastros: TdxRibbonTab;
    dxrbntbMovimentacoes: TdxRibbonTab;
    dxrbntbFinanceiro: TdxRibbonTab;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    dxbrProdutos: TdxBar;
    dxbrBarraRapida: TdxBar;
    dxlbtnact_Cad_Banco: TdxBarLargeButton;
    dxlbtnact_Cad_Cartao_Credito: TdxBarLargeButton;
    dxlbtnact_Cad_CEST: TdxBarLargeButton;
    dxlbtnact_Cad_CFOP: TdxBarLargeButton;
    dxlbtnact_Cad_Cidade: TdxBarLargeButton;
    dxlbtnact_Cad_Cliente: TdxBarLargeButton;
    dxlbtnact_Painel_iMendes: TdxBarLargeButton;
    dxlbtnact_Cad_Colaborador: TdxBarLargeButton;
    dxlbtnact_Cad_Complemento: TdxBarLargeButton;
    dxlbtnact_Cad_Conta: TdxBarLargeButton;
    dxlbtnact_Cad_Conta_Bancaria: TdxBarLargeButton;
    dxlbtnact_Cad_Empresa: TdxBarLargeButton;
    dxlbtnact_Cad_Estado: TdxBarLargeButton;
    dxlbtnact_Cad_Forma_Pagto: TdxBarLargeButton;
    dxlbtnact_Cad_Fornecedor: TdxBarLargeButton;
    dxlbtnact_Cad_Gondola: TdxBarLargeButton;
    dxlbtnact_Cad_Natureza_Operacao: TdxBarLargeButton;
    dxlbtnact_Cad_Plano_Contas: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Marca: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Sub_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Produto: TdxBarLargeButton;
    dxlbtnact_Cad_Regiao: TdxBarLargeButton;
    dxlbtnact_Cad_Seguradora: TdxBarLargeButton;
    dxlbtnact_Cad_Senha_Liberacao: TdxBarLargeButton;
    dxlbtnact_Cad_Setor: TdxBarLargeButton;
    dxlbtnact_Cad_Situacao: TdxBarLargeButton;
    dxlbtnact_Cad_Tabela_Preco: TdxBarLargeButton;
    dxlbtnact_Cad_Tecnico: TdxBarLargeButton;
    dxlbtnact_Cad_Transportador: TdxBarLargeButton;
    dxlbtnact_Cad_Unidade_Medida: TdxBarLargeButton;
    dxlbtnact_Cad_Usu_Perfil: TdxBarLargeButton;
    dxlbtnact_Cad_Usuario: TdxBarLargeButton;
    dxlbtnact_Cad_Veiculo: TdxBarLargeButton;
    dxlbtnact_Cad_Vendedor: TdxBarLargeButton;
    dxRibbonGalleryItem1: TdxRibbonGalleryItem;
    dxSkinChooserGalleryItem1: TdxSkinChooserGalleryItem;
    dxbrsbtmOutros: TdxBarSubItem;
    dxbrsbtmOutrosProdutos: TdxBarSubItem;
    dxbrCadFinanceiro: TdxBar;
    dxbrCadDocFiscais: TdxBar;
    dxbrsbtmOutrosFinanceiros: TdxBarSubItem;
    dxbrsbtmOutroGrande: TdxBarSubItem;
    dxbrsbtmOutrosPequeno: TdxBarSubItem;
    dxbrbtnact_Cad_Banco: TdxBarButton;
    dxbrbtnact_Cad_CFOP: TdxBarButton;
    dxbrbtnact_Cad_Cidade: TdxBarButton;
    dxbrbtnact_Cad_Cliente: TdxBarButton;
    dxbrbtnact_Cad_Colaborador: TdxBarButton;
    dxbrbtnact_Cad_Conta_Bancaria: TdxBarButton;
    dxbrbtnact_Cad_Empresa: TdxBarButton;
    dxbrbtnact_Cad_Agencia: TdxBarButton;
    dxbrbtnact_Cad_Forma_Pagto: TdxBarButton;
    dxbrbtnact_Cad_Fornecedor: TdxBarButton;
    dxbrbtnact_Cad_Natureza_Operacao: TdxBarButton;
    dxbrbtnact_Cad_NCM: TdxBarButton;
    dxbrbtnact_Cad_Contato: TdxBarButton;
    dxbrbtnact_Cad_Plano_Contas: TdxBarButton;
    dxbrbtnact_Cad_Prod_Grupo: TdxBarButton;
    dxbrbtnact_Cad_Prod_Marca: TdxBarButton;
    dxbrbtnact_Cad_Prod_Sub_Grupo: TdxBarButton;
    dxbrbtnact_Cad_Produto: TdxBarButton;
    dxbrbtnact_Cad_Tabela_Preco: TdxBarButton;
    dxbrbtnact_Cad_Tecnico: TdxBarButton;
    dxbrbtnact_Cad_Transportador: TdxBarButton;
    dxbrbtnact_Cad_Unidade_Medida: TdxBarButton;
    dxbrbtnact_Cad_Usuario: TdxBarButton;
    dxbrbtnact_Cad_Veiculo: TdxBarButton;
    dxbrbtnact_Cad_Vendedor: TdxBarButton;
    dxbrbtnact_Licencas: TdxBarButton;
    dxbrbtnact_Mov_Auditoria: TdxBarButton;
    dxbrbtnact_Rel_Gerador: TdxBarButton;
    dxbrbtnact_Sis_Fast_Report: TdxBarButton;
    dxbrbtnact_Sis_Impressoes: TdxBarButton;
    dxbrbtnact_Sis_Logoff: TdxBarButton;
    dxbrbtnact_Sis_Sair: TdxBarButton;
    dxbrbtnact_Sis_Registro_Utilizado: TdxBarButton;
    dxlbtnact_Sis_Sair: TdxBarLargeButton;
    dxbrCadastros: TdxBar;
    dxbrConfig: TdxBar;
    dxbrbtnact_Cad_Usu_Perfil: TdxBarButton;
    dxrbntbSistema: TdxRibbonTab;
    dxbrFerramentas: TdxBar;
    dxbrbtnSalvarSkin: TdxBarButton;
    barlblStyleRibbon: TcxBarEditItem;
    barlblDesabilitarAero: TcxBarEditItem;
    barlblSkinRibbon: TcxBarEditItem;
    dxbrbtnResetarSkin: TdxBarButton;
    dxlbtnact_Conf_Formulario: TdxBarLargeButton;
    dxlbtnact_Licencas: TdxBarLargeButton;
    dxlbtnact_Mov_Auditoria: TdxBarLargeButton;
    dxlbtnact_Mov_Conhecimento_Transp: TdxBarLargeButton;
    dxlbtnact_Mov_Manifestacao_Destinatario: TdxBarLargeButton;
    dxlbtnact_Mov_Manifesto_Eletronico_MDFe: TdxBarLargeButton;
    dxlbtnact_Mov_NFCe: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Emitida: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Pendente: TdxBarLargeButton;
    dxlbtn_Mov_Nota_Fiscal_Recebida: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Servico: TdxBarLargeButton;
    dxlbtnact_Mov_Sintegra: TdxBarLargeButton;
    dxlbtnact_Mov_Sped_Fiscal: TdxBarLargeButton;
    dxlbtnact_Mov_Sped_Pis_Cofins: TdxBarLargeButton;
    dxlbtnact_Rel_Gerador: TdxBarLargeButton;
    dxlbtnact_Sis_Controle_Versao: TdxBarLargeButton;
    dxlbtnact_Sis_Fast_Report: TdxBarLargeButton;
    dxlbtnact_Sis_Impressoes: TdxBarLargeButton;
    dxlbtnact_Sis_Logoff: TdxBarLargeButton;
    dxbrsbtmOutrosCadastros: TdxBarSubItem;
    dxbrVendas: TdxBar;
    dxbrCompras: TdxBar;
    dxbrOutrasMov: TdxBar;
    dxbrReceber: TdxBar;
    dxbrPagar: TdxBar;
    dxbrCheques: TdxBar;
    dxbrContas: TdxBar;
    dxbrPlanoContas: TdxBar;
    dxrbntbDocumentosFiscais: TdxRibbonTab;
    dxbrNotasFiscais: TdxBar;
    dxbrDocumentosFiscais: TdxBar;
    dxbrArquivosContabeis: TdxBar;
    dxbrRelatorios: TdxBar;
    dxlbtnact_Cad_Devolucao_Motivo: TdxBarLargeButton;
    dxbrbtnact_Sis_Analise: TdxBarButton;
    dxlbtnact_Sis_Analise: TdxBarLargeButton;
    dxbrbtnact_Cad_Cliente_Grupo: TdxBarButton;
    dxbrlrgbtnact_Cad_Contato: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Cliente_Grupo: TdxBarLargeButton;
    dxbrbtnact_Cad_Grade: TdxBarButton;
    dxbrbtnact_Cad_Prod_Ligacao: TdxBarButton;
    dxlbtnact_Alterar_Preco_Venda: TdxBarLargeButton;
    dxBarManager1Bar1: TdxBar;
    dxbrlrgbtnact_Cad_Permissoes_ECF: TdxBarLargeButton;
    dxrbntbHotel: TdxRibbonTab;
    dxbrCadastrosHotel: TdxBar;
    dxbrMovHotel: TdxBar;
    dxrbntbRestaurante: TdxRibbonTab;
    dxbrCadastroRestaurante: TdxBar;
    dxbrlrgbtnact_Cad_Rede: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Feriado: TdxBarLargeButton;
    dxbrProdutosRestaurante: TdxBar;
    dxbrlrgbtnact_Exportacao_Busca_Preco: TdxBarLargeButton;
    cxBarLinguas: TcxBarEditItem;
    dxbrlrgbtnact_Sis_Registro_Utilizado: TdxBarLargeButton;
    dxBarButton2: TdxBarButton;
    dxBarSubItem2: TdxBarSubItem;
    tmrValidarLicenca: TTimer;
    dxBarSubItem3: TdxBarSubItem;
    pnlAgendamento: TPanel;
    pgcControle: TPageControl;
    tsDashBoard: TTabSheet;
    pnlGrafico: TPanel;
    tlb1: TToolBar;
    btnGrafico: TToolButton;
    dxlbtn_Skin: TdxBarLargeButton;
    dxbrDiversos: TdxBar;
    dxlbtnact_Mov_Auditoria1: TdxBarLargeButton;
    Acoes: TActionManager;
    act_Cad_Empresa: TAction;
    act_Cad_Usuario: TAction;
    act_Cad_Cliente: TAction;
    act_Cad_Fornecedor: TAction;
    act_Cad_Cidade: TAction;
    act_Conf_Formulario: TAction;
    act_Sis_Logoff: TAction;
    act_Sis_Sair: TAction;
    act_Cad_Usu_Perfil: TAction;
    act_Cad_Prod_Marca: TAction;
    act_Cad_Prod_Grupo: TAction;
    act_Cad_Prod_Sub_Grupo: TAction;
    act_Mov_Recebimento: TAction;
    act_Mov_Pagamento: TAction;
    act_Mov_Bordero_Recebimento: TAction;
    act_Mov_Cheque_Recebido: TAction;
    act_Cad_Banco: TAction;
    act_Cad_Agencia: TAction;
    act_Cad_Conta_Bancaria: TAction;
    act_Mov_Cheque_Emitido: TAction;
    act_Mov_Bordero_Pagamento: TAction;
    act_Mov_Bordero_Deposito: TAction;
    act_Cad_Forma_Pagto: TAction;
    act_Cad_Produto: TAction;
    act_Cad_CFOP: TAction;
    act_Cad_NCM: TAction;
    act_Cad_Natureza_Operacao: TAction;
    act_Mov_Nota_Fiscal_Emitida: TAction;
    act_Cad_Transportador: TAction;
    act_Rel_Cliente_Resumo: TAction;
    act_Cad_Prod_Ligacao: TAction;
    act_Mov_Nota_Fiscal_Recebida: TAction;
    act_Mov_Sintegra: TAction;
    act_Contrato: TAction;
    act_Mov_Nota_Fiscal_Inutilizada: TAction;
    act_Mov_Bordero_Comp_Cartao: TAction;
    act_Cad_Vendedor: TAction;
    act_Mov_Sped_Fiscal: TAction;
    act_Mov_Sped_Pis_Cofins: TAction;
    act_Rel_Produto_Estoque: TAction;
    act_Cad_Tecnico: TAction;
    act_Rel_Comissao_Tecnico: TAction;
    act_Rel_Contas_Receber: TAction;
    act_Conf_Importacao_Wgestor: TAction;
    act_Mov_Auditoria: TAction;
    act_Rel_Nota_Fiscal: TAction;
    act_Rel_Faturamento_CFOP_CST: TAction;
    act_Cad_Unidade_Medida: TAction;
    act_Mov_Manifestacao_Destinatario: TAction;
    act_Rel_Cheque_Emitido: TAction;
    act_Rel_Cheque_Recebido: TAction;
    act_Cad_Colaborador: TAction;
    act_Mov_Pedido_Venda: TAction;
    act_Cad_Grade: TAction;
    act_Sis_Registro_Utilizado: TAction;
    act_Mov_Recepcao_Pedido: TAction;
    act_Mov_Pedido_Compra: TAction;
    act_Mov_Boleto: TAction;
    act_Cad_Tabela_Preco: TAction;
    act_Mov_Consignado: TAction;
    act_Mov_Carga: TAction;
    act_Rel_Ped_Venda: TAction;
    act_Rel_Tabela_Preco: TAction;
    act_Rel_Estoque: TAction;
    act_Mov_Devolucao: TAction;
    act_Rel_Comissao_Nayna: TAction;
    act_Rel_Comissao_Vendedor: TAction;
    act_Mov_Ficha_Producao: TAction;
    act_Cad_Contato: TAction;
    act_Cad_Cliente_Grupo: TAction;
    act_Rel_Acerto_Estoque: TAction;
    act_Rel_Boletos: TAction;
    act_Rel_Contas_Pagar: TAction;
    act_Mov_Bordero_Residuo: TAction;
    act_Rel_Boleto_Importados: TAction;
    act_Rel_Cliente_Endereco: TAction;
    act_Rel_Devolucao: TAction;
    act_Rel_Venda_Grupo_Cliente: TAction;
    act_Rel_Estoque_Veiculo: TAction;
    act_Cad_Veiculo: TAction;
    act_Rel_Frota_Veiculo: TAction;
    act_Cad_Plano_Contas: TAction;
    act_Mov_Movimento_Caixa: TAction;
    act_Cad_Caixa: TAction;
    act_Mov_Carga_Balanca: TAction;
    act_Cad_Gondola: TAction;
    act_Rel_Fechamento_Caixa: TAction;
    act_Mov_Fechamento_Caixa: TAction;
    act_Cad_Gondola_Nut: TAction;
    act_Rel_Venda_Caixa: TAction;
    act_Rel_Valores_Recebidos: TAction;
    act_Rel_Plano_Contas: TAction;
    act_Rel_Pedido_Venda_Etq: TAction;
    act_Cad_Regiao: TAction;
    act_Cad_Grupo_Tributos: TAction;
    act_Manifesto_eletronico_mdfe: TAction;
    act_Gerar_Arquivo_Tek_System: TAction;
    act_Rel_Separacao_Pedido: TAction;
    act_Rel_Itens_Compras_Cliente: TAction;
    act_Gerar_Inventario_Tek_System: TAction;
    act_Mov_Fechamento_Cx_Fin: TAction;
    act_Rel_Comissionado: TAction;
    act_Fechamento_PDV: TAction;
    act_Mov_Ordem_Producao: TAction;
    act_Mov_Bordero_Negociacao: TAction;
    act_Mov_Bordero_Cobranca: TAction;
    act_Cad_CEST: TAction;
    act_Comissao_Recebimento: TAction;
    act_Mov_Colaborador_Ocorrencia: TAction;
    act_Cad_Ocorrencias: TAction;
    act_Mov_Bordero_Boleto: TAction;
    act_Gerar_Financeiro_Tek_System: TAction;
    act_Mov_Transf_Estoque: TAction;
    act_Cad_Feriado: TAction;
    act_Cupons_Forma_Pgto: TAction;
    act_Mov_Movimentacao_Produtos: TAction;
    act_Cad_Senha_Liberacao: TAction;
    act_Rel_Residuo_Rcbto: TAction;
    act_Rel_Comissao_Mensalista: TAction;
    act_Rel_Produtos_Vendidos: TAction;
    act_Rel_Produtos_Vendidos_Usuario: TAction;
    act_Rel_Cupom_Fiscal: TAction;
    act_Sis_Gerenciamento: TAction;
    act_Mov_Movimento_Conta: TAction;
    act_Rel_Resumo_Sintegra: TAction;
    act_Fast_Report: TAction;
    act_Cad_Estado: TAction;
    act_Rel_Comissao_Por_Recebimento: TAction;
    act_Rel_Faturamento_Pis_Cofins: TAction;
    act_Rel_OS: TAction;
    act_Mov_Conta_Extrato: TAction;
    act_Cad_Devolucao_Motivo: TAction;
    act_Sis_Auditoria_Tablet: TAction;
    act_Rel_Positivacao_Clientes: TAction;
    act_Mov_Plano_Contas: TAction;
    act_Rel_Produtos_Comprados: TAction;
    act_Rel_Geolocalizacao_Pedidos: TAction;
    act_Mov_Folha_Pagamento: TAction;
    act_Mov_Bordero_Folha_Pagto: TAction;
    act_Mov_Conhecimento_Transporte: TAction;
    act_Gerar_Inventario: TAction;
    act_Rel_Ordem_Producao: TAction;
    act_Mov_DRE: TAction;
    act_Cad_Licencas: TAction;
    act_Listagem_Pedidos_Producao: TAction;
    act_Mov_FCI: TAction;
    act_Cad_Seguradora: TAction;
    act_Mov_Ordem_Servico: TAction;
    act_Mov_Bordero_comissao: TAction;
    act_Rel_Saldo_Contas: TAction;
    act_Rel_Saldo_Contas_Diario: TAction;
    act_Cad_Rede: TAction;
    act_Cad_Msg_Sistema: TAction;
    act_Cad_Revenda: TAction;
    act_Mov_Orcamento: TAction;
    act_Balcao_Touch: TAction;
    act_Mapa_Comanda_Touch: TAction;
    act_PDV_Comida_KG: TAction;
    act_Mov_Delivery: TAction;
    act_Alterar_Preco_Venda: TAction;
    act_Exportacao_Busca_Preco: TAction;
    act_Mov_NFCe: TAction;
    act_Cad_Permissoes_ECF: TAction;
    act_Rel_Historico_Preco_Produto: TAction;
    act_Controle_Versao: TAction;
    act_Rel_Listagem_NF_Inutilizadas: TAction;
    act_Cad_Apto: TAction;
    act_Cad_Tipo_Apto: TAction;
    act_Mov_Hospedagem: TAction;
    act_Mov_Fechamento_Cx_Hotel: TAction;
    act_Mov_Hospedagem_Periodo: TAction;
    act_Rel_Contas_Receber_Hotel: TAction;
    act_Rel_Estoque_Hotel: TAction;
    act_Listagem_Frigobar_Hotel: TAction;
    act_Rel_Produtos_Vendidos_Hotel: TAction;
    act_Cad_Tabela_Preco_Apto: TAction;
    act_Man_Enviar_XML_Contador: TAction;
    act_Cad_Mesa: TAction;
    act_Cad_Complemento: TAction;
    act_Cad_Local_Preparo: TAction;
    act_Cad_Comanda: TAction;
    act_Skin: TAction;
    act_Cad_Adm_Cartao: TAction;
    act_Rel_Movimentacao_Produto: TAction;
    act_Atualizar_Dados_Fiscais: TAction;
    act_Rel_OS_Detalhada: TAction;
    act_Mov_Gerenciador_Pre_Venda: TAction;
    act_Rel_Resumo_Vendas: TAction;
    act_Cad_Setor_Mov: TAction;
    act_Cad_Delivery: TAction;
    act_Rel_Comissao_Parmasoft: TAction;
    act_Man_Agendamento: TAction;
    act_Rel_Contas_Receber_ME: TAction;
    act_Rel_Movimentacao_Venda_PowerBi: TAction;
    act_Rel_Produto_Sem_Venda: TAction;
    act_Rel_Contas_Pagar_ME: TAction;
    act_Rel_Vendas_Canceladas_Pre_Venda: TAction;
    act_Importar_Xml_Fornecedor: TAction;
    act_Rel_Etiqueta_Roupa: TAction;
    act_Rel_Notas_Frete: TAction;
    act_Rel_Gerador: TAction;
    act_Mov_Cotacao: TAction;
    act_Sis_Impressoes: TAction;
    act_Cad_Produto_Locacao: TAction;
    act_Mov_Pedido_Locacao: TAction;
    act_Cad_Cliente_Locacao: TAction;
    act_Cad_Programas_Radio: TAction;
    act_Gerar_Incursao: TAction;
    act_Painel_iMendes: TAction;
    act_Cad_Situacao: TAction;
    act_Mov_Grade_Programacao: TAction;
    dxbrConfiguracoes: TdxBar;
    dxbrSalvarConfiguracoes: TdxBar;
    act_Man_Controle_Sequencial: TAction;
    dxbrlrgbtnact_Cad_Prod_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Agencia: TdxBarLargeButton;
    dxlbtnact_Cad_NCM: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Ligacao: TdxBarLargeButton;
    dxlbtn1: TdxBarLargeButton;
    dxBarLargeButtonact_Cad_Ocorrencias: TdxBarLargeButton;
    dxbrbtnact_Cad_Caixa: TdxBarButton;
    dxbrbtnact_Cad_Gondola: TdxBarButton;
    dxbrbtnact_Cad_Regiao: TdxBarButton;
    dxbrbtnact_Cad_Grupo_Tributos: TdxBarButton;
    dxbrbtnact_Cad_CEST: TdxBarButton;
    dxbrbtnact_Cad_Ocorrencias: TdxBarButton;
    dxbrbtnact_Cad_Feriado: TdxBarButton;
    dxbrbtnact_Cad_Senha_Liberacao: TdxBarButton;
    dxbrbtnact_Cad_Estado: TdxBarButton;
    dxbrbtnact_Cad_Devolucao_Motivo: TdxBarButton;
    dxbrbtnact_Cad_Seguradora: TdxBarButton;
    dxbrbtnact_Cad_Rede: TdxBarButton;
    dxbrbtnact_Alterar_Preco_Venda: TdxBarButton;
    dxbrbtnact_Exportacao_Busca_Preco: TdxBarButton;
    dxbrbtnact_Cad_Permissoes_ECF: TdxBarButton;
    dxbrbtnact_Cad_Adm_Cartao: TdxBarButton;
    dxbrbtnact_Cad_Setor_Mov: TdxBarButton;
    dxbrbtnact_Painel_iMendes: TdxBarButton;
    dxbrbtnact_Cad_Situacao: TdxBarButton;
    dxlbtnact_Mov_FCI: TdxBarLargeButton;
    act_Mov_Nota_Fiscal_Servico: TAction;
    dxlbtnact_Man_Enviar_XML_Contador: TdxBarLargeButton;
    dxbrbtnact_Mov_Nota_Fiscal_Emitida: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Recebida: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarButton;
    dxbrbtnact_Mov_Manifestacao_Destinatario: TdxBarButton;
    dxbrbtnact_Manifesto_eletronico_mdfe: TdxBarButton;
    dxbrbtnact_Mov_Conhecimento_Transporte: TdxBarButton;
    dxbrbtnact_Mov_NFCe: TdxBarButton;
    dxbrbtnact_Mov_FCI: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Servico: TdxBarButton;
    dxbrbtnact_Mov_Sped_Pis_Cofins: TdxBarButton;
    dxbrbtnact_Mov_Sped_Fiscal: TdxBarButton;
    dxbrbtnact_Mov_Sintegra: TdxBarButton;
    dxbrbtnact_Man_Enviar_XML_Contador: TdxBarButton;
    dxlbtnact_Cad_Apto: TdxBarLargeButton;
    dxlbtnact_Cad_Tipo_Apto: TdxBarLargeButton;
    dxlbtnact_Mov_Hospedagem: TdxBarLargeButton;
    dxlbtnact_Mov_Fechamento_Cx_Hotel: TdxBarLargeButton;
    dxlbtnact_Mov_Hospedagem_Periodo: TdxBarLargeButton;
    dxlbtnact_Rel_Contas_Receber_Hotel: TdxBarLargeButton;
    dxlbtnact_Rel_Estoque_Hotel: TdxBarLargeButton;
    dxlbtnact_Listagem_Frigobar_Hotel: TdxBarLargeButton;
    dxlbtnact_Rel_Produtos_Vendidos_Hotel: TdxBarLargeButton;
    dxlbtnact_Cad_Tabela_Preco_Apto: TdxBarLargeButton;
    dxbrbtnact_Cad_Apto: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Apto: TdxBarButton;
    dxbrbtnact_Mov_Hospedagem: TdxBarButton;
    dxbrbtnact_Mov_Fechamento_Cx_Hotel: TdxBarButton;
    dxbrbtnact_Mov_Hospedagem_Periodo: TdxBarButton;
    dxbrbtnact_Rel_Contas_Receber_Hotel: TdxBarButton;
    dxbrbtnact_Rel_Estoque_Hotel: TdxBarButton;
    dxbrbtnact_Listagem_Frigobar_Hotel: TdxBarButton;
    dxbrbtnact_Rel_Produtos_Vendidos_Hotel: TdxBarButton;
    dxbrbtnact_Cad_Tabela_Preco_Apto: TdxBarButton;
    dxlbtnact_Mov_Pedido_Venda: TdxBarLargeButton;
    dxlbtnact_Mov_Recepcao_Pedido: TdxBarLargeButton;
    act_Man_NFCe_Expresso: TAction;
    dxlbtnact_Mov_Pedido_Compra: TdxBarLargeButton;
    dxlbtnact_Mov_Consignado: TdxBarLargeButton;
    dxlbtnact_Mov_Carga: TdxBarLargeButton;
    dxlbtnact_Mov_Devolucao: TdxBarLargeButton;
    dxlbtnact_Mov_Ficha_Producao: TdxBarLargeButton;
    dxlbtnact_Mov_Carga_Balanca: TdxBarLargeButton;
    dxlbtnact_Fechamento_PDV: TdxBarLargeButton;
    dxlbtnact_Mov_Ordem_Producao: TdxBarLargeButton;
    dxlbtnact_Mov_Transf_Estoque: TdxBarLargeButton;
    dxlbtnact_Mov_Movimentacao_Produtos: TdxBarLargeButton;
    dxlbtnact_Gerar_Inventario: TdxBarLargeButton;
    dxlbtnact_Mov_Ordem_Servico: TdxBarLargeButton;
    dxlbtnact_Mov_Orcamento: TdxBarLargeButton;
    dxlbtnact_Mov_Gerenciador_Pre_Venda: TdxBarLargeButton;
    dxlbtnact_Mov_Cotacao: TdxBarLargeButton;
    dxlbtnact_Man_NFCe_Expresso: TdxBarLargeButton;
    dxbrbtnact_Mov_Acerto_Estoque: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Venda: TdxBarButton;
    dxbrbtnact_Mov_Recepcao_Pedido: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Compra: TdxBarButton;
    dxbrbtnact_Mov_Consignado: TdxBarButton;
    dxbrbtnact_Mov_Carga: TdxBarButton;
    dxbrbtnact_Mov_Devolucao: TdxBarButton;
    dxbrbtnact_Mov_Ficha_Producao: TdxBarButton;
    dxbrbtnact_Mov_Carga_Balanca: TdxBarButton;
    dxbrbtnact_Fechamento_PDV: TdxBarButton;
    dxbrbtnact_Mov_Ordem_Producao: TdxBarButton;
    dxbrbtnact_Mov_Transf_Estoque: TdxBarButton;
    dxbrbtnact_Mov_Movimentacao_Produtos: TdxBarButton;
    dxbrbtnact_Gerar_Inventario: TdxBarButton;
    dxbrbtnact_Mov_Ordem_Servico: TdxBarButton;
    dxbrbtnact_Mov_Orcamento: TdxBarButton;
    dxbrbtnact_Mov_Gerenciador_Pre_Venda: TdxBarButton;
    dxbrbtnact_Mov_Cotacao: TdxBarButton;
    dxbrbtnact_Man_NFCe_Expresso: TdxBarButton;
    dxlbtnact_Mov_Recebimento: TdxBarLargeButton;
    dxlbtnact_Mov_Pagamento: TdxBarLargeButton;
    dxlbtnact_Mov_Cheque_Recebido: TdxBarLargeButton;
    dxlbtnact_Mov_Cheque_Emitido: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Pagamento: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Recebimento: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Deposito: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Comp_Cartao: TdxBarLargeButton;
    dxlbtnact_Mov_Boleto: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Residuo: TdxBarLargeButton;
    dxlbtnact_Mov_Movimento_Caixa: TdxBarLargeButton;
    dxlbtnact_Mov_Fechamento_Cx_Fin: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Negociacao: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Cobranca: TdxBarLargeButton;
    dxlbtnact_Mov_Colaborador_Ocorrencia: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Boleto: TdxBarLargeButton;
    dxlbtnact_Mov_Movimento_Conta: TdxBarLargeButton;
    dxlbtnact_Mov_Conta_Extrato: TdxBarLargeButton;
    dxlbtnact_Mov_Plano_Contas: TdxBarLargeButton;
    dxlbtnact_Mov_Folha_Pagamento: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Folha_Pagto: TdxBarLargeButton;
    dxlbtnact_Mov_DRE: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_comissao: TdxBarLargeButton;
    dxbrbtnact_Mov_Recebimento: TdxBarButton;
    dxbrbtnact_Mov_Pagamento: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Recebimento: TdxBarButton;
    dxbrbtnact_Mov_Cheque_Recebido: TdxBarButton;
    dxbrbtnact_Mov_Cheque_Emitido: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Pagamento: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Deposito: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Comp_Cartao: TdxBarButton;
    dxbrbtnact_Mov_Boleto: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Residuo: TdxBarButton;
    dxbrbtnact_Mov_Movimento_Caixa: TdxBarButton;
    dxbrbtnact_Mov_Fechamento_Cx_Fin: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Negociacao: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Cobranca: TdxBarButton;
    dxbrbtnact_Mov_Colaborador_Ocorrencia: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Boleto: TdxBarButton;
    dxbrbtnact_Mov_Movimento_Conta: TdxBarButton;
    dxbrbtnact_Mov_Conta_Extrato: TdxBarButton;
    dxbrbtnact_Mov_Plano_Contas: TdxBarButton;
    dxbrbtnact_Mov_Folha_Pagamento: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Folha_Pagto: TdxBarButton;
    dxbrbtnact_Mov_DRE: TdxBarButton;
    dxbrbtnact_Mov_Bordero_comissao: TdxBarButton;
    dxbrsbtmOutrosVendas: TdxBarSubItem;
    dxbrsbtmOutrasMovimentacoes: TdxBarSubItem;
    act_Relatorios: TAction;
    dxlbtnact_Relatorios: TdxBarLargeButton;
    dxbrbtnact_Relatorios: TdxBarButton;
    dxrbntbRadio: TdxRibbonTab;
    act_Cad_Bloco_Apto: TAction;
    dxlbtnact_Cad_Bloco_Apto: TdxBarLargeButton;
    dxbrbtnact_Cad_Bloco_Apto: TdxBarButton;
    dxlbtnact_Man_Controle_Sequencial: TdxBarLargeButton;
    dxbrbtnact_Man_Controle_Sequencial: TdxBarButton;
    dxbrbtn1: TdxBarButton;
    dxlbtnact_Conf_Importacao_Wgestor: TdxBarLargeButton;
    dxbrbtnact_Conf_Importacao_Wgestor: TdxBarButton;
    act_Cad_ECF: TAction;
    procedure act_Cad_ClienteExecute(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure act_Cad_UsuarioExecute(Sender: TObject);
    procedure act_Cad_EmpresaExecute(Sender: TObject);
    procedure act_Cad_CidadeExecute(Sender: TObject);
    procedure act_Conf_FormularioExecute(Sender: TObject);
    procedure act_Sis_SairExecute(Sender: TObject);
    procedure act_Sis_LogoffExecute(Sender: TObject);
    procedure act_Cad_FornecedorExecute(Sender: TObject);
    procedure act_Cad_Usu_PerfilExecute(Sender: TObject);
    procedure act_Cad_Prod_MarcaExecute(Sender: TObject);
    procedure act_Cad_Prod_GrupoExecute(Sender: TObject);
    procedure act_Cad_Prod_Sub_GrupoExecute(Sender: TObject);
    procedure act_Mov_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Cheque_RecebidoExecute(Sender: TObject);
    procedure act_Cad_BancoExecute(Sender: TObject);
    procedure act_Mov_PagamentoExecute(Sender: TObject);

    procedure act_Cad_Conta_BancariaExecute(Sender: TObject);
    procedure act_Mov_Cheque_EmitidoExecute(Sender: TObject);
    procedure act_Mov_Bordero_PagamentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_DepositoExecute(Sender: TObject);
    procedure act_Cad_Forma_PagtoExecute(Sender: TObject);
    procedure act_Cad_ProdutoExecute(Sender: TObject);
    procedure act_Cad_CFOPExecute(Sender: TObject);
    procedure act_Cad_NCMExecute(Sender: TObject);
    procedure act_Cad_Natureza_OperacaoExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_EmitidaExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_RecebidaExecute(Sender: TObject);
    procedure act_Cad_TransportadorExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure act_Mov_SintegraExecute(Sender: TObject);
    procedure act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
    procedure act_Cad_VendedorExecute(Sender: TObject);
    procedure act_Mov_Sped_FiscalExecute(Sender: TObject);
    procedure act_Mov_Sped_Pis_CofinsExecute(Sender: TObject);
    procedure act_Mov_Ordem_ServicoExecute(Sender: TObject);
    procedure act_Cad_TecnicoExecute(Sender: TObject);
    procedure act_Mov_AuditoriaExecute(Sender: TObject);
    procedure act_Cad_Unidade_MedidaExecute(Sender: TObject);
    procedure act_Mov_Manifestacao_DestinatarioExecute(Sender: TObject);
    procedure tvwPrincipalDblClick(Sender: TObject);
    procedure AcoesExecute(Action: TBasicAction; var Handled: Boolean);
    procedure act_Cad_ColaboradorExecute(Sender: TObject);
    procedure act_Mov_Acerto_EstoqueExecute(Sender: TObject);
    procedure act_Mov_Pedido_VendaExecute(Sender: TObject);
    procedure act_Sis_Registro_UtilizadoExecute(Sender: TObject);
    procedure act_Mov_Pedido_CompraExecute(Sender: TObject);
    procedure act_Mov_BoletoExecute(Sender: TObject);
    procedure act_Cad_Tabela_PrecoExecute(Sender: TObject);
    procedure act_Mov_CargaExecute(Sender: TObject);
    procedure act_Mov_DevolucaoExecute(Sender: TObject);
    procedure act_Cad_Cliente_GrupoExecute(Sender: TObject);
    procedure act_Mov_Bordero_ResiduoExecute(Sender: TObject);
    procedure act_Cad_VeiculoExecute(Sender: TObject);
    procedure act_Cad_Plano_ContasExecute(Sender: TObject);
    procedure act_Mov_Carga_BalancaExecute(Sender: TObject);
    procedure act_Cad_GondolaExecute(Sender: TObject);
    procedure act_Cad_RegiaoExecute(Sender: TObject);
    procedure act_Mov_Manifesto_Eletronico_MDFeExecute(Sender: TObject);
    procedure LavenderClassico1Click(Sender: TObject);
    procedure Luna1Click(Sender: TObject);
    procedure act_Skin_WindowsExecute(Sender: TObject);
    procedure act_Skin_CyanDuskExecute(Sender: TObject);
    procedure act_Skin_IcebergClassicoExecute(Sender: TObject);
    procedure act_Skin_ShapphireKamriExecute(Sender: TObject);
    procedure act_Skin_SmokeyQuartzExecute(Sender: TObject);
    procedure act_Skin_LavenderClassicoExecute(Sender: TObject);
    procedure act_Skin_LunaExecute(Sender: TObject);
    procedure act_Skin_SilverExecute(Sender: TObject);
    procedure act_Skin_SlateClassicoExecute(Sender: TObject);
    procedure act_Skin_TurquoiseGrayExecute(Sender: TObject);
    procedure act_Mov_Movimento_ContaExecute(Sender: TObject);
    procedure act_Cad_EstadoExecute(Sender: TObject);
    procedure act_Sis_Fast_ReportExecute(Sender: TObject);
    procedure act_Cad_Senha_LiberacaoExecute(Sender: TObject);
    procedure act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
    procedure act_Sis_Controle_VersaoExecute(Sender: TObject);
    procedure act_Mov_Inventario_EstoqueExecute(Sender: TObject);
    procedure act_Mov_Conhecimento_TranspExecute(Sender: TObject);
    procedure act_LicencasExecute(Sender: TObject);
    procedure act_Cad_SeguradoraExecute(Sender: TObject);
    procedure act_Mov_DREExecute(Sender: TObject);
    procedure act_Rel_GeradorExecute(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure act_Mov_NFCeExecute(Sender: TObject);
    procedure act_Sis_BackupExecute(Sender: TObject);
    procedure act_Mov_Fechamento_CaixaExecute(Sender: TObject);
    procedure act_Mov_Ordem_ProducaoExecute(Sender: TObject);
    procedure act_Cad_MesaExecute(Sender: TObject);
    procedure act_Cad_ComplementoExecute(Sender: TObject);
    procedure barlblSkinRibbonPropertiesChange(Sender: TObject);
    procedure barlblDesabilitarAeroPropertiesChange(Sender: TObject);
    procedure barlblCaptionToolBarPropertiesChange(Sender: TObject);
    procedure barlblStyleRibbonPropertiesChange(Sender: TObject);
    procedure act_Mov_Bordero_ComissaoExecute(Sender: TObject);
    procedure act_Mov_Outras_MovimentacoesExecute(Sender: TObject);
    procedure act_Mov_ConsignadoExecute(Sender: TObject);
    procedure act_Mov_Transf_EstoqueExecute(Sender: TObject);
    procedure act_Cad_FeriadoExecute(Sender: TObject);
    procedure act_Mov_CotacaoExecute(Sender: TObject);
    procedure statPrincipalDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const Rect: TRect);

    procedure tmrValidarLicencaTimer(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure act_Cad_ComandaExecute(Sender: TObject);
    procedure act_Painel_iMendesExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure dxbrlrgbtnact_Mov_PDVClick(Sender: TObject);
    procedure act_Mov_OrcamentoExecute(Sender: TObject);
    procedure dxbrbtnSalvarSkinClick(Sender: TObject);
    procedure act_Man_NFCe_ExpressoExecute(Sender: TObject);
    procedure act_SkinExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dxSkinChooserGalleryItem1SkinChanged(Sender: TObject;
      const ASkinName: string);
    procedure dxbrbtnResetarSkinClick(Sender: TObject);
    procedure act_Cad_AgenciaExecute(Sender: TObject);
    procedure dxlbtnact_Cad_Cartao_CreditoClick(Sender: TObject);
    procedure act_Cad_CESTExecute(Sender: TObject);
    procedure dxlbtnact_Cad_Prod_LigacaoClick(Sender: TObject);
    procedure act_Cad_Prod_LigacaoExecute(Sender: TObject);
    procedure act_Cad_GradeExecute(Sender: TObject);
    procedure act_Cad_ContatoExecute(Sender: TObject);
    procedure act_Cad_CaixaExecute(Sender: TObject);
    procedure act_Cad_Gondola_NutExecute(Sender: TObject);
    procedure act_Cad_Grupo_TributosExecute(Sender: TObject);
    procedure act_Cad_OcorrenciasExecute(Sender: TObject);
    procedure act_Cad_Devolucao_MotivoExecute(Sender: TObject);
    procedure act_Cad_RedeExecute(Sender: TObject);
    procedure act_Alterar_Preco_VendaExecute(Sender: TObject);
    procedure act_Exportacao_Busca_PrecoExecute(Sender: TObject);
    procedure act_Cad_Permissoes_ECFExecute(Sender: TObject);
    procedure act_Cad_Adm_CartaoExecute(Sender: TObject);
    procedure act_Cad_Setor_MovExecute(Sender: TObject);
    procedure act_Cad_SituacaoExecute(Sender: TObject);
    procedure act_Mov_FCIExecute(Sender: TObject);
    procedure act_Man_Enviar_XML_ContadorExecute(Sender: TObject);
    procedure act_Cad_AptoExecute(Sender: TObject);
    procedure act_Mov_HospedagemExecute(Sender: TObject);
    procedure act_Mov_Fechamento_Cx_HotelExecute(Sender: TObject);
    procedure act_Mov_Hospedagem_PeriodoExecute(Sender: TObject);
    procedure act_Rel_Contas_Receber_HotelExecute(Sender: TObject);
    procedure act_Rel_Estoque_HotelExecute(Sender: TObject);
    procedure act_Listagem_Frigobar_HotelExecute(Sender: TObject);
    procedure act_Rel_Produtos_Vendidos_HotelExecute(Sender: TObject);
    procedure act_Cad_Tabela_Preco_AptoExecute(Sender: TObject);
    procedure act_Mov_Ficha_ProducaoExecute(Sender: TObject);
    procedure act_Mov_Movimentacao_ProdutosExecute(Sender: TObject);
    procedure act_Gerar_InventarioExecute(Sender: TObject);
    procedure act_Mov_Gerenciador_Pre_VendaExecute(Sender: TObject);
    procedure act_Mov_Movimento_CaixaExecute(Sender: TObject);
    procedure act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
    procedure act_Mov_Bordero_CobrancaExecute(Sender: TObject);
    procedure act_Mov_Colaborador_OcorrenciaExecute(Sender: TObject);
    procedure act_Mov_Bordero_BoletoExecute(Sender: TObject);
    procedure act_Mov_Conta_ExtratoExecute(Sender: TObject);
    procedure act_Mov_Plano_ContasExecute(Sender: TObject);
    procedure act_Mov_Folha_PagamentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_Folha_PagtoExecute(Sender: TObject);
    procedure act_RelatoriosExecute(Sender: TObject);
    procedure act_Cad_Bloco_AptoExecute(Sender: TObject);
    procedure act_Mov_Recepcao_PedidoExecute(Sender: TObject);
    procedure act_Cad_Tipo_AptoExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_ServicoExecute(Sender: TObject);
    procedure act_Man_Controle_SequencialExecute(Sender: TObject);
    procedure act_Conf_Importacao_WgestorExecute(Sender: TObject);
    procedure act_Fechamento_PDVExecute(Sender: TObject);
  private
    { Private declarations }
    procedure ArvoreKeyPress(Sender: TObject; var Key: Char);
    procedure AvisarAgendamentoEnvioRelatorio();
    procedure AvisarDocumentosFiscais();
    function AlertarNotasPendentes(): boolean;
    function AletarOSGarantiaVencida(): boolean;
    function AlertarNFCeOffLine(): boolean;
    procedure AlertarVencimentoCertificado;
    function AlertarMovEstoquePendente(): boolean;
    procedure AvisarProdutosAlteradosIMendes();
    procedure AvisarRemessaPendente();
    procedure ArvoreSQLKeyPress(Sender: TObject; var Key: Char);
    procedure AplicarAparencia(pSkinName: String);
    procedure SalvarMenuPadrao;
    function  BuscarCaption(Sender: TObject): String;
    procedure ListarPropriedades(Componente: TObject);

    function AbrirloginSistema: Boolean;
    procedure act_Cad_Senha_SolicitacaoExecute(Sender: TObject);

    procedure SalvarAparencia;
    procedure CarregarAparencia();
    procedure ResetarAparencia;
  public
    { Public declarations }
    procedure CarregarParametrosSistema();

  end;

var
  FrmPrincipalNovo: TFrmPrincipalNovo;
  TextoPanel: String;
  giroHorario: Integer;
  FTDI: TTDI;
  vAvisouAgendamento: Boolean;
  vSkinName: String;
  vStyleSkin: Integer;
  vMenuPadrao: TMemoryStream;

implementation

{$R *.dfm}

uses  ULogin, UCadUsuario, UCadEmpresa, UCadCidade, UClassFormulario, UConfFormulario,
  UCadUsuPerfil, UCadProdMarca, UCadProdGrupo, UCadProdSubGrupo, UCadCliente,
  UCadFornecedor, UMovRecebimento, UMovBorderoRecebimento, UMovChequeRecebido,
  UCadBanco, UMovPagamento, UCadAgencia, UCadContaBancaria, UMovChequeEmitido,
  UMovBorderoPagamento, UMovBorderoDeposito, UCadFormaPagto, UCadProduto,
  UCadCFOP, UCadNCM, UCadNaturezaOperacao, UMovNotaFiscalEmitida, UMovNotaFiscalRecebida,
  UManNotaFiscalInutilizada, UMovBorderoCompensarCartao, URelContrato,
  UMovSintegra, UCadVendedor, UManSpedFiscal, UMovSpedFiscal, UMovSpedPisCofins,
  URelProdutoEstoque, UCadTecnico, URelComissaoTecnico,
  URelContasReceber, UMovAuditoria, URelFaturamentoCFOPCST, UMovCupomFiscal, UCadUnidadeMedida,
  URelChequeRecebido, UCadColaborador,
  UMovAcertoEstoque, UDMBase, UMovPedidoVenda, UCadGrade, UManRegistroUtilizado,
  UMovRecepcaoPedido, UMovPedidoCompra, UMovBoleto,
  UCadTabelaPreco, UMovCarga, URelPedidoVenda, URelProdutoEstoqueValor, URelTabelaPreco,
  UMovDevolucao, URelComissaoVendedor, URelComissaoNayna, UMovFichaProducao,
  UCadContato, UCadClienteGrupo, URelAcertoEstoque, URelBoletos,
  URelClienteEndereco, URelDevolucao, URelVendasGrupoClientes,
  URelContasPagar, UMovBorderoResiduo, URelBoletosImportados,
  URelClienteResumo, UCadVeiculo, URelFrotaVeiculo,
  UCadPlanoContas, UMovMovimentoCaixa, UCadCaixa, UClassUsuario,
  UMovCargaBalanca, UCadGondola, UCadTerminalPDV, UManComunicaPDV, URelVendaCaixa,
  URelPlanoContas, URelValoresRecebidos, UMovReducaoZ, URelPedidoVendaEtq, UCadRegiao,
  UCadNCMGrupoTrib,  UMovManifestoEletronico, UMovExportacaoTekSystem, URelSeparacaoPedidoVenda,
  URelItensComprasCliente, UMovInventarioTekSystem, UMovFechamentoCxFin, UMovOrdemProducao, UMovBorderoNegociacao,
  UFrmMovBorderoCobranca, UCadCEST, URelComissaoRecebimento,
  UMovColaboradorOcorrencia, UCadOcorrencia, UMovBorderoBoleto,
  UMovFinanceiroTekSystem, UMovTransfEstoque, UCadFeriado, URelBorderoResiduo,
  UMovMovimentoProduto, UCadSenhaLiberacao, URelComissaoMensalista, UClassAtivacao,
  UManSolicitaLicenca, URelChequeEmitido,
  URelVendasProdutos, URelCupomFiscal, UManGerenciamento, UMovMovimentoConta, URelSintegraResumo,
  UManFastReport, UCadEstado,
  URelComissaoPorRecebimento, URelFaturamentoPisCofins,
  UManContaExtrato, UCadDevolucaoMotivo, UMovAuditoriaTablet,
  URelClientePositivacao, UManSaldoPlanoContas, URelItensComprados, UBemVindo,
  UMovFolhaPagto, UMovBorderoFolhaPagto, UMovConhecimentoTransporte,
  UMovInventario, URelOrdemProducaoSintetico, UMovDRE, UManEmpresa,
  UManPedidoVendaSelItens, UManCorrigirSped, UCadSeguradora, UMovBorderoComissao, URelSaldoContas, URelSaldoContasDiario,
  UManExportaClienteTXT, UCadClienteRede, UCadRevenda, UCadMsgSistema,
  UMovOrcamento, URelVendasProdutosUsuario,
  UFrmManTecladoComandaTouch, UFrmManMapaMesaTouch, UMovDelivery,
  UManTouchEscolhaProduto, UMovFechamentoCaixa, UManAlteraPrecoVenda, UMovBuscaPreco,
  UMovOSBalanca, UMovConferePedidoTablet, UMovNFCe, UCadPermissoesECF, URelHistoricoPreco, UClassControleVersao,
  UControleVersao, URelNotasInutilizadas, UCadApto, UMovHospedagem, UMovHospedagemPeriodo, URelEstoqueHotel, URelListagemProdutosVendidosHotel, URelListagemContasReceberHotel, UManEnviarXMLContador,
  UCadMesa, UCadComplemento, UCadLocalPreparo, UCadComanda, UMovFechamentoCxHotel, UMovCaixaEmail, UManSkins, UCadAdmCartao,
  UMovNotaSerieD, UManAtualizarDadosProduto, URelOS, URelOSDetalhada, UManHerancaEmpresa, UMovGerenciadorPreVenda, URelResumoVendas, UCadTabelaPrecoApto, UCadGondolaNut, UCadSetorMov,
  UCadDelivery, URelComissaoParmasoft, UFrmAbertura, URelListagemFrigobarVendidosHotel, URelContasReceberME, URelMovimentacaoVendasPowerBi, URelContasPagarME,
  UClassOrcamento, URelCancelPreVenda, UManNotaFiscalImportarXMLFornecedor, UMovConsignado, RelListagemCTe, UFrmHome, UnitfrmGeradorRelatorio, UMovCotacao, URelNotaFiscal, UCadProdutoLocacao, UMovPedidoLocacao, UCadClienteLocacao, UManImportacaoWGestor, UCadProgramasRadio, UMovManifestacaoDestinatario, UManGerarIncursaoRadio,
  UManPainelIMendesNovo, UCadSituacao, UManPainelProgramacaoRadio, UDMLicencas, UCadTransportador, UCadLicencas, UCadImpressora, UMovOrdemServico, UGeradorSQL,
  USplash, UGeradorRelatorio, UDMGeradorRelatorios, UDMGeradorSQL,
  UDMNotaFiscalEmitida, UMovCupomExpresso, UManCupomExpresso, UFrmSplashAbertura,
  UMovFCI, UCadProdLigacao, UManRelatorios, UCadBlocoApto, UCadTipoApto, UMovHospedagemNovo, UMovNotaFiscalServico, UManSequencia;

function TFrmPrincipalNovo.AbrirLoginSistema: Boolean;
var
  vParametroEmpresa: TParametro;
  vMensagem: String;
begin
  Result := False;

  FrmLogin := TFrmLogin.Create(nil);
  try
    try
      if (FrmLogin.ShowModal <> mrOk) then
        Exit;

      Result := True;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOk], 0);
        Exit;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;

  try
    FrmSplashAbertura := TFrmSplashAbertura.Create(nil);
    try
      FrmSplashAbertura.Show;
      FrmSplashAbertura.lblMsg.Caption := 'Aguarde... Carregando parâmetros do sistema';
      FrmSplashAbertura.lblMsg.Refresh;

      CarregarParametrosSistema;

      if not(TGlobal.GetInstance.Demo) and not(TGlobal.GetInstance.UsuarioSistema) then
      begin
        if (TGlobal.GetInstance.EmpCnpj = EmptyStr) then
        begin
          MessageDlg('É necessário atualizar os dados da empresa para utilizar o sistema.', mtInformation, [mbOk], 0);

          try
            vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
            FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vParametroEmpresa);

            if not(FrmManEmpresa.ShowModal = mrOk) then
            begin
              Result := False;
              Exit;
            end;
          finally
            FreeAndNil(FrmManEmpresa);
          end;
        end;

        vMensagem := EmptyStr;
      end;

    finally
      FreeAndNil(FrmSplashAbertura);
    end;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOk], 0);
      Result := False;
    end;
  end;
end;

procedure TFrmPrincipalNovo.AcoesExecute(Action: TBasicAction;
  var Handled: Boolean);
var
  no: TTreeNode;
begin
//  no := EncontrarNo(TAction (Action).Caption);
//  tvwPrincipal.Select(no, []);
end;

procedure TFrmPrincipalNovo.act_Alterar_Preco_VendaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Alterar_Preco_Venda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmManAlteraPrecoVenda, frmManAlteraPrecoVenda);
  try
    frmManAlteraPrecoVenda.ShowModal
  finally
    FreeAndNil(frmManAlteraPrecoVenda);
  end;

end;

procedure TFrmPrincipalNovo.act_Cad_Adm_CartaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Adm_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadAdmCartao, frmCadAdmCartao);
  try
    frmCadAdmCartao.ShowModal
  finally
    FreeAndNil(frmCadAdmCartao);
  end;

end;

procedure TFrmPrincipalNovo.act_Cad_AgenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Agencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadAgencia, False, act_Cad_Agencia.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadApto, False, act_Cad_Apto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_BancoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Banco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadBanco, False, act_Cad_Banco.ImageIndex);
end;


procedure TFrmPrincipalNovo.act_Cad_Bloco_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Bloco_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadBlocoApto, False, act_Cad_Bloco_Apto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadCaixa, frmCadCaixa);
  try
    frmCadCaixa.ShowModal
  finally
    FreeAndNil(frmCadCaixa);
  end;
end;

procedure TFrmPrincipalNovo.act_Cad_CESTExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_CEST.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadCEST, False, act_Cad_CEST.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_CFOPExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_CFOP.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadCFOP, False, act_Cad_CFOP.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_CidadeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cidade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
   FTDI.MostrarFormulario(TFrmCadCidade, False, act_Cad_Cidade.ImageIndex);
end;


procedure TFrmPrincipalNovo.act_Cad_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadCliente, False, act_Cad_Cliente.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Cliente_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente_Grupo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadClienteGrupo, False, act_Cad_Cliente_Grupo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_ColaboradorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Colaborador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadColaborador, False, act_Cad_Colaborador.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_ComandaExecute(Sender: TObject);
begin
    if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Comanda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadComanda, False, act_Cad_Comanda.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_ComplementoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Complemento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadComplemento, False, act_Cad_Complemento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_ContatoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Contato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadContato, FrmCadContato);
  try
    FrmCadContato.ShowModal
  finally
    FreeAndNil(FrmCadContato);
  end;
end;

procedure TFrmPrincipalNovo.act_Cad_Conta_BancariaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Conta_Bancaria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadContaBancaria, False, act_Cad_Conta_Bancaria.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Devolucao_MotivoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Devolucao_Motivo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadDevolucaoMotivo, frmCadDevolucaoMotivo);
  try
    frmCadDevolucaoMotivo.ShowModal
  finally
    FreeAndNil(frmCadDevolucaoMotivo);
  end;

end;

procedure TFrmPrincipalNovo.act_Cad_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadEmpresa, False, act_Cad_Empresa.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_EstadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Estado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadEstado, False, act_Cad_Estado.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_FeriadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Feriado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadFeriado, False, act_Cad_Feriado.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Forma_PagtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Forma_Pagto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadFormaPagto, False, act_Cad_Forma_Pagto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_FornecedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Fornecedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;


  FTDI.MostrarFormulario(TFrmCadFornecedor, False, act_Cad_Fornecedor.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Natureza_OperacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Natureza_Operacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadNaturezaOperacao, False, act_Cad_Natureza_Operacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_NCMExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_NCM.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadNCM, False, act_Cad_NCM.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_OcorrenciasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Ocorrencias.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadOcorrencia, False, act_Cad_Ocorrencias.ImageIndex);

end;

procedure TFrmPrincipalNovo.act_Cad_Permissoes_ECFExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Permissoes_ECF.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadPermissoesECF, False, act_Cad_Permissoes_ECF.ImageIndex);

end;

procedure TFrmPrincipalNovo.act_Cad_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadPlanoContas, False, act_Cad_Plano_Contas.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_ProdutoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Produto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProduto, False, act_Cad_Produto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Prod_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Grupo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProdGrupo, False, act_Cad_Prod_Grupo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Prod_LigacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Ligacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProdLigacao, False, act_Cad_Prod_Ligacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Prod_MarcaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Marca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProdMarca, False, act_Cad_Prod_Marca.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Prod_Sub_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Sub_Grupo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProdSubGrupo, False, act_Cad_Prod_Sub_Grupo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_RedeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Rede.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadClienteRede, False, act_Cad_Rede.ImageIndex);

end;

procedure TFrmPrincipalNovo.act_Cad_RegiaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Regiao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadRegiao, False, act_Cad_Regiao.ImageIndex);
end;


procedure TFrmPrincipalNovo.act_Cad_SeguradoraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Seguradora.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadSeguradora, False, act_Cad_Seguradora.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Senha_LiberacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Senha_Liberacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmCadSenhaLiberacao, False, act_Cad_Senha_Liberacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Tabela_PrecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tabela_Preco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadTabelaPreco, False, act_Cad_Tabela_Preco.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Tabela_Preco_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tabela_Preco_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (not Assigned(frmCadTabelaPrecoApto)) then
    frmCadTabelaPrecoApto := TfrmCadTabelaPrecoApto.Create(Self);
  frmCadTabelaPrecoApto.Show;
  frmCadTabelaPrecoApto.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Cad_TecnicoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tecnico.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadTecnico, False, act_Cad_Tecnico.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Tipo_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tipo_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadTipoApto, False, act_Cad_Tipo_Apto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_TransportadorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Transportador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmCadTransportador, False, act_Cad_Transportador.ImageIndex);
end;


procedure TFrmPrincipalNovo.act_Cad_Unidade_MedidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Unidade_Medida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadUnidadeMedida, False, act_Cad_Unidade_Medida.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_UsuarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadUsuario, False, act_Cad_Usuario.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Usu_PerfilExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usu_Perfil.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadUsuPerfil, False, act_Cad_Usu_Perfil.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_VeiculoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Veiculo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadVeiculo, False, act_Cad_Veiculo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_VendedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Conf_Importacao_Wgestor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmCadVendedor, False, act_Conf_Importacao_Wgestor.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Conf_FormularioExecute(Sender: TObject);
begin
  try
    FrmConfFormulario := TFrmConfFormulario.Create (Self, Acoes);
    FrmConfFormulario.ShowModal;
  finally
    FreeAndNil(FrmConfFormulario);
  end;
end;

procedure TFrmPrincipalNovo.act_Conf_Importacao_WgestorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Vendedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmImportacaoWgestor, False, act_Cad_Vendedor.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Exportacao_Busca_PrecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Exportacao_Busca_Preco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
  if (not Assigned(frmMovExportacaoTekSystem)) then
    frmMovBuscaPreco := TfrmMovBuscaPreco.Create(Self);
  frmMovBuscaPreco.Show;
  frmMovBuscaPreco.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Fechamento_PDVExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovFechamentoCaixa, False, act_Mov_Fechamento_Caixa.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Gerar_InventarioExecute(Sender: TObject);
begin

  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Inventario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmMovInventario, False, act_Gerar_Inventario.ImageIndex);

end;

procedure TFrmPrincipalNovo.act_LicencasExecute(Sender: TObject);
begin
  DMLicencas.fdconTestarConexao.Connected := True;
  if (DMLicencas.fdconTestarConexao.Connected) then
    FTDI.MostrarFormulario(TFrmCadLicencas, False, act_Cad_Licencas.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Listagem_Frigobar_HotelExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Listagem_Frigobar_Hotel.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelListagemFrigobarVendidosHotel, frmRelListagemFrigobarVendidosHotel);
  try
    frmRelListagemFrigobarVendidosHotel.ShowModal;
  finally
    FreeAndNil(frmRelListagemFrigobarVendidosHotel);
  end;

end;

procedure TFrmPrincipalNovo.act_Cad_GondolaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Gondola.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadGondola, False, act_Cad_Gondola.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Gondola_NutExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Gondola_Nut.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadGondola, FrmCadGondola);
//  try
//    FrmCadGondola.ShowModal
//  finally
//    FreeAndNil(FrmCadGondola);
//  end;
  if (not Assigned(FrmCadGondolaNut)) then
    FrmCadGondolaNut := TFrmCadGondolaNut.Create(Self);
  FrmCadGondolaNut.Show;
  FrmCadGondolaNut.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Cad_GradeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Grade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadGrade, FrmCadGrade);
//  try
//    FrmCadGrade.ShowModal
//  finally
//    FreeAndNil(FrmCadGrade);
//  end;
  if (not Assigned(FrmCadGrade)) then
    FrmCadGrade := TFrmCadGrade.Create(Self);
  FrmCadGrade.Show;
  FrmCadGrade.WindowState := wsNormal;
end;

procedure TFrmPrincipalNovo.act_Cad_Grupo_TributosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Grupo_Tributos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadNCMGrupoTrib, FrmCadNCMGrupoTrib);
//  try
//    FrmCadNCMGrupoTrib.ShowModal
//  finally
//    FreeAndNil(FrmCadNCMGrupoTrib);
//  end;
  if (not Assigned(FrmCadNCMGrupoTrib)) then
    FrmCadNCMGrupoTrib := TFrmCadNCMGrupoTrib.Create(Self);
  FrmCadNCMGrupoTrib.Show;
  FrmCadNCMGrupoTrib.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Cad_MesaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Mesa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadMesa, False, act_Cad_Mesa.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Manifesto_Eletronico_MDFeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Manifesto_eletronico_mdfe.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovManifestoEletronico, False, act_Manifesto_eletronico_mdfe.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Man_Controle_SequencialExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Man_Enviar_XML_Contador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmManSequencia, False, act_Man_Controle_Sequencial.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Man_Enviar_XML_ContadorExecute(Sender: TObject);
begin

  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Man_Enviar_XML_Contador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  Application.CreateForm(TfrmManEnviarXMLContador, frmManEnviarXMLContador);
  try
    frmManEnviarXMLContador.ShowModal;
  finally
    FreeAndnil(frmManEnviarXMLContador);
  end;
end;

procedure TFrmPrincipalNovo.act_Man_NFCe_ExpressoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Man_NFCe_Expresso.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmManCupomExpresso, False, act_Man_NFCe_Expresso.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Acerto_EstoqueExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Acerto_Estoque.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//
//
//  FTDI.MostrarFormulario(TFrmMovAcertoEstoque, False, act_Mov_Acerto_Estoque.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_AuditoriaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Auditoria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovAuditoria, False, act_Mov_Auditoria.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Boleto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBoleto, False, act_Mov_Boleto.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_ResiduoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Residuo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoResiduo, False, act_Mov_Bordero_Residuo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Boleto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoResiduo, FrmMovBorderoResiduo);
//  try
//    FrmMovBorderoResiduo.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoResiduo);
//  end;
  if (not Assigned(FrmMovBorderoBoleto)) then
    FrmMovBorderoBoleto := TFrmMovBorderoBoleto.Create(Self);
  FrmMovBorderoBoleto.Show;
  FrmMovBorderoBoleto.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_CobrancaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Cobranca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoResiduo, FrmMovBorderoResiduo);
//  try
//    FrmMovBorderoResiduo.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoResiduo);
//  end;
  if (not Assigned(FrmMovBorderoCobranca)) then
    FrmMovBorderoCobranca := TFrmMovBorderoCobranca.Create(Self);
  FrmMovBorderoCobranca.Show;
  FrmMovBorderoCobranca.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_ComissaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comissao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoComissao, False, act_Mov_Bordero_Comissao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comp_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoCompensarCartao, False, act_Mov_Bordero_Comp_Cartao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_DepositoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Deposito.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoDeposito, False, act_Mov_Bordero_Deposito.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_Folha_PagtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Folha_Pagto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoPagamento, FrmMovBorderoPagamento);
//  try
//    FrmMovBorderoPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoPagamento);
//  end;
  if (not Assigned(FrmMovBorderoFolhaPgto)) then
    FrmMovBorderoFolhaPgto := TFrmMovBorderoFolhaPgto.Create(Self);
  FrmMovBorderoFolhaPgto.Show;
  FrmMovBorderoFolhaPgto.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Negociacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoNegociacao, False, act_Mov_Bordero_Negociacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoPagamento, False, act_Mov_Bordero_Pagamento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovBorderoRecebimento, False, act_Mov_Bordero_Recebimento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_CargaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Carga.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovCarga, False, act_Mov_Carga.ImageIndex);
end;



procedure TFrmPrincipalNovo.act_Mov_Cheque_EmitidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Emitido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovChequeEmitido, False, act_Mov_Cheque_Emitido.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Cheque_RecebidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Recebido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovChequeRecebido, False, act_Mov_Cheque_Recebido.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Colaborador_OcorrenciaExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Colaborador_Ocorrencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  if (not Assigned(frmMovColaboradorOcorrencia)) then
    frmMovColaboradorOcorrencia := TfrmMovColaboradorOcorrencia.Create(Self);
  frmMovColaboradorOcorrencia.Show;
  frmMovColaboradorOcorrencia.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Conhecimento_TranspExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conhecimento_Transporte.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovConhecimentoTransporte, False, act_Mov_Conhecimento_Transporte.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_ConsignadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Consignado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;


  FTDI.MostrarFormulario(TFrmMovConsignado, False, act_Mov_Consignado.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Conta_ExtratoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conta_Extrato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmManContaExtrato, False, act_Mov_Conta_Extrato.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_CotacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cotacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovCotacao, False, act_Mov_Cotacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_DevolucaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Devolucao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovDevolucao, False, act_Mov_Devolucao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_DREExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_DRE.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovDRE, False, act_Mov_DRE.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_FCIExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_FCI.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovFCI)) then
    FrmMovFCI := TFrmMovFCI.Create(Self);
  FrmMovFCI.Show;
  FrmMovFCI.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Fechamento_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovFechamentoCaixa, False, act_Mov_Fechamento_Caixa.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Cx_Fin.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovFechamentoCxFin)) then
    FrmMovFechamentoCxFin := TFrmMovFechamentoCxFin.Create(Self);
  FrmMovFechamentoCxFin.Show;
  FrmMovFechamentoCxFin.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Fechamento_Cx_HotelExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Cx_Hotel.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovFechamentoCxHotel)) then
    FrmMovFechamentoCxHotel := TFrmMovFechamentoCxHotel.Create(Self);
  FrmMovFechamentoCxHotel.Show;
  FrmMovFechamentoCxHotel.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Ficha_ProducaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ficha_Producao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovFichaProducao)) then
    FrmMovFichaProducao := TFrmMovFichaProducao.Create(Self);
  FrmMovFichaProducao.Show;
  FrmMovFichaProducao.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Folha_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Folha_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovFolhaPagto)) then
    FrmMovFolhaPagto := TFrmMovFolhaPagto.Create(Self);
  FrmMovFolhaPagto.Show;
  FrmMovFolhaPagto.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Gerenciador_Pre_VendaExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Gerenciador_Pre_Venda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovGerenciadorPreVenda)) then
    FrmMovGerenciadorPreVenda := TFrmMovGerenciadorPreVenda.Create(Self);
  FrmMovGerenciadorPreVenda.Show;
  FrmMovGerenciadorPreVenda.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_HospedagemExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Hospedagem.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovHospedagemNovo, False, act_Mov_Hospedagem.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Hospedagem_PeriodoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Hospedagem_Periodo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovHospedagemPeriodo, False, act_Mov_Hospedagem_Periodo.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Inventario_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Inventario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmMovInventario, False, act_Gerar_Inventario.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Manifestacao_DestinatarioExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Manifestacao_Destinatario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovManifestacaoDestinatario, False, act_Mov_Manifestacao_Destinatario.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Movimentacao_ProdutosExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimentacao_Produtos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovMovimentoCaixa, FrmMovMovimentoCaixa);
//  try
//    FrmMovMovimentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovMovimentoCaixa);
//  end;
  if (not Assigned(FrmMovMovimentoProduto)) then
    FrmMovMovimentoProduto := TFrmMovMovimentoProduto.Create(Self);
  FrmMovMovimentoProduto.Show;
  FrmMovMovimentoProduto.WindowState := wsNormal;
end;

procedure TFrmPrincipalNovo.act_Mov_Movimento_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovMovimentoCaixa, False, act_Mov_Movimento_Caixa.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Movimento_ContaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Conta.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovMovimentoConta, False, act_Mov_Movimento_Conta.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_NFCeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_NFCe.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovNFCe, False, act_Mov_NFCe.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Nota_Fiscal_EmitidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Emitida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

//  end;
  FTDI.MostrarFormulario(TFrmMovNotaFiscalEmitida, False, act_Mov_Nota_Fiscal_Emitida.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Nota_Fiscal_RecebidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Recebida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovNotaFiscalRecebida, False, act_Mov_Nota_Fiscal_Recebida.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Nota_Fiscal_ServicoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Servico.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovNotaFiscalServico, False, act_Mov_Nota_Fiscal_Servico.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_OrcamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Orcamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovOrcamento, False, act_Mov_Orcamento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Ordem_ProducaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ordem_Producao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovOrdemProducao, False, act_Mov_Ordem_Producao.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Ordem_ServicoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ordem_Servico.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovOrdemServico, False, act_Mov_Ordem_Servico.ImageIndex, dxlbtnact_Mov_Ordem_Servico.Links[0].caption);
end;

procedure TFrmPrincipalNovo.act_Mov_Outras_MovimentacoesExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimentacao_Produtos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovMovimentoProduto, False, act_Mov_Movimentacao_Produtos.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovPagamento, False, act_Mov_Pagamento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Pedido_CompraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pedido_Compra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovPedidoCompra, False, act_Mov_Pedido_Compra.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Pedido_VendaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pedido_Venda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovPedidoVenda, False, act_Mov_Pedido_Venda.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPedidoVenda, FrmMovPedidoVenda);
//  try
//    FrmMovPedidoVenda.ShowModal
//  finally
//    FreeAndNil(FrmMovPedidoVenda);
//  end;
  if (not Assigned(FrmManSaldoPlanoContas)) then
    Application.CreateForm(TFrmManSaldoPlanoContas, FrmManSaldoPlanoContas);
  FrmManSaldoPlanoContas.Show;
  FrmManSaldoPlanoContas.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Mov_Carga_BalancaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Carga_Balanca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovCargaBalanca, False, act_Mov_Carga_Balanca.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovRecebimento, False, act_Mov_Recebimento.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Recepcao_PedidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recepcao_Pedido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovRecepcaoPedido, False, act_Mov_Recepcao_Pedido.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_SintegraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sintegra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovSintegra, False, act_Mov_Sintegra.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Sped_FiscalExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sped_Fiscal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovSpedFiscal, False, act_Mov_Sped_Fiscal.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Sped_Pis_CofinsExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sped_Pis_Cofins.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovSpedPisCofins, False, act_Mov_Sped_Pis_Cofins.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Mov_Transf_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Transf_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovTransfEstoque, False, act_Mov_Transf_Estoque.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Painel_iMendesExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Painel_iMendes.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  Application.CreateForm(TFrmManPainelIMendesNovo, FrmManPainelIMendesNovo);
  try
    FrmManPainelIMendesNovo.ShowModal;
  finally
    FreeAndnil(FrmManPainelIMendesNovo);
  end;
end;

procedure TFrmPrincipalNovo.act_RelatoriosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Relatorios.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmManRelatorios, False, act_Relatorios.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Rel_Contas_Receber_HotelExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Receber_Hotel.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelListagemContasReceberHotel, frmRelListagemContasReceberHotel);
  try
    frmRelListagemContasReceberHotel.ShowModal;
  finally
    FreeAndNil(frmRelListagemContasReceberHotel);
  end;

end;

procedure TFrmPrincipalNovo.act_Rel_Estoque_HotelExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Estoque_Hotel.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelEstoqueHotel, frmRelEstoqueHotel);
  try
    frmRelEstoqueHotel.ShowModal;
  finally
    FreeAndNil(frmRelEstoqueHotel);
  end;

end;

procedure TFrmPrincipalNovo.act_Rel_GeradorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Gerador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmGeradorRelatorio, False, act_Rel_Gerador.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Rel_Produtos_Vendidos_HotelExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Produtos_Vendidos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelListagemProdutosVendidosHotel, frmRelListagemProdutosVendidosHotel);
  try
    frmRelListagemProdutosVendidosHotel.ShowModal;
  finally
    FreeAndNil(frmRelListagemProdutosVendidosHotel);
  end;

end;

procedure TFrmPrincipalNovo.act_Sis_BackupExecute(Sender: TObject);
begin
  if not(FileExists(ExtractFilePath(Application.ExeName) + 'Backup.exe')) then
  begin
    MessageDlg('Não foi possível encontrar a Ferramenta de Backup - Verifique!', mtInformation, [mbOK], 0);
    exit;
  end;
  ShellExecute(Handle,'open',pchar(ExtractFilePath(Application.ExeName) + 'Backup.exe'),nil,nil,sw_show);
  MessageDlg('Ferramenta de Backup inicializada com sucesso!', mtInformation, [mbOK], 0);
end;

procedure TFrmPrincipalNovo.act_Sis_Controle_VersaoExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmControleVersao, FrmControleVersao);
  try
    //FrmControleVersao.vControleAbrir := False;
    FrmControleVersao.ShowModal;
  finally
    FreeAndNil(FrmControleVersao);
  end;
end;

procedure TFrmPrincipalNovo.act_Sis_Fast_ReportExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmManFastReport, FrmManFastReport);
  try
    FrmManFastReport.ShowModal;
  finally
    FreeAndNil(FrmManFastReport);
  end;
end;

procedure TFrmPrincipalNovo.act_Sis_LogoffExecute(Sender: TObject);
var
  Count : word;
begin
  //UClassDashboard.FecharQueryConf;

  UClassUsuario.FinalizarUsuarioLogin;

  // DIEGO 08/12/2022
  // fechar as telas antes é importante pois vai salvar
  // os layouts dos usuarios antes do  login do novo usuario
  // não tirar essa linha abaixo
  FTDI.Fechar(True);

  if TGlobal.GetInstance.AbrirLoginSistema(Self) then
  begin
    LockWindowUpdate(Self.Handle);
    try
      //DMBase.AtualizarInformacoes;
      CarregarParametrosSistema;
      giroHorario := 1;

      if Assigned(FTDI) then
      FTDI.Destroy;

      FTDI := TTDI.Create(Self, TFrmHome);
      FTDI.MostrarMenuPopup := False;
      FTDI.PageControl.Images := DMBase.ilImagensPrincipal;
      FTDI.PageControl.Properties.CloseButtonMode := cbmActiveTab;
      FTDI.PageControl.Properties.AllowTabDragDrop := True;
      FTDI.PageControl.Options := [pcoAlwaysShowGoDialogButton,pcoCloseButton,pcoGoDialog,pcoGradient,pcoGradientClientArea,pcoRedrawOnResize];
    finally
      LockWindowUpdate(0);
    end;
  end
  else
  begin
    Application.Terminate;
    KillTask(Application.ExeName);
  end;
//var
//  Count : word;
//begin
////  // Fechar todas as janelas
//  for Count := 0 to ComponentCount - 1 do
//    if Components[Count] is TForm then
//      TForm(Components[Count]).Close;
//
////  if Assigned(FTDI) then
////    FTDI.Fechar(True);
//
//  UClassUsuario.FinalizarUsuarioLogin;
//
//  AbrirloginSistema;
//
//  if (FrmSplashAbertura.active) then
//  begin
//    FrmSplashAbertura.Hide;
//    FrmSplashAbertura.Close;
//    FrmSplashAbertura.Release;
//  end;
//
//  FreeAndNil(FrmSplashAbertura);
end;

procedure TFrmPrincipalNovo.act_Sis_Registro_UtilizadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Registro_Utilizado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmManRegistroUtilizado, False, act_Sis_Registro_Utilizado.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Sis_SairExecute(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmPrincipalNovo.act_Cad_Senha_SolicitacaoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Permissao_Usuario.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  FTDI.MostrarFormulario(TfrmCadPermissoesECF, False, act_Cad_Permissao_Usuario.ImageIndex);
end;

procedure TFrmPrincipalNovo.act_Cad_Setor_MovExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Setor_Mov.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (not Assigned(frmCadSetorMov)) then
    frmCadSetorMov := TfrmCadSetorMov.Create(Self);
  frmCadSetorMov.Show;
  frmCadSetorMov.WindowState := wsNormal;

end;

procedure TFrmPrincipalNovo.act_Cad_SituacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Situacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadSituacao, False, act_Cad_Situacao.ImageIndex);

end;

procedure TFrmPrincipalNovo.act_SkinExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManSkins, frmManSkins);
  try
    frmManSkins.ShowModal;
  finally
    FreeAndNil(frmManSkins);
  end;
end;

procedure TFrmPrincipalNovo.act_Skin_CyanDuskExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Cyan Dusk');
end;

procedure TFrmPrincipalNovo.act_Skin_IcebergClassicoExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Iceberg Classico');
end;

procedure TFrmPrincipalNovo.act_Skin_LavenderClassicoExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Lavender Classico');
end;

procedure TFrmPrincipalNovo.act_Skin_LunaExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Luna');
end;

procedure TFrmPrincipalNovo.act_Skin_ShapphireKamriExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Sapphire Kamri');
end;

procedure TFrmPrincipalNovo.act_Skin_SilverExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Silver');
end;

procedure TFrmPrincipalNovo.act_Skin_SlateClassicoExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Slate Classico');
end;

procedure TFrmPrincipalNovo.act_Skin_SmokeyQuartzExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Smokey Quartz Kamri');
end;

procedure TFrmPrincipalNovo.act_Skin_TurquoiseGrayExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Turquoise Gray');
end;

procedure TFrmPrincipalNovo.act_Skin_WindowsExecute(Sender: TObject);
begin
  TStyleManager.SetStyle('Windows');
//  FTDI.MostrarFormulario(TFrmAgenda, False, act_Sis_Registro_Utilizado.ImageIndex);
end;

function TFrmPrincipalNovo.AlertarMovEstoquePendente: boolean;
begin
  Result := False;
end;

function TFrmPrincipalNovo.AlertarNFCeOffLine: boolean;
begin

end;

function TFrmPrincipalNovo.AlertarNotasPendentes: boolean;
begin

end;

procedure TFrmPrincipalNovo.AlertarVencimentoCertificado;
begin

end;

function TFrmPrincipalNovo.AletarOSGarantiaVencida: boolean;
begin

end;

//function TFrmPrincipalNovo.AlertarNotasPendentes: Boolean;
//begin
//  Result := False;
//  if not(TGlobal.GetInstance.EmpnAlertarNotasPendentes = 'S') then
//    Exit;
//
//  //  existe Nfe pendente de retorno
//  TNotaFiscalEmitidaPendente.AbrirNotasFiscaisPendentes;
//  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_PENDENTE.RecordCount > 0) then
//  begin
//    if (act_Mov_Nota_Fiscal_Pendente.Enabled) then
//    begin
//      Application.ProcessMessages;
//      if MessageDlg('Existe Notas Fiscais Pendentes de Retorno.' + sLineBreak + 'Deseja abrir a tela para transmitir ou inutilizar as notas pendentes?', mtInformation, mbYesNo, 0) = mrYes then
//      begin
//        Result := True;
//        act_Mov_Nota_Fiscal_PendenteExecute(Self);
//      end;
//    end
//    else
//      MessageDlg('Existe Notas Fiscais Pendentes de Retorno.' + sLineBreak + 'Comunique ao usuário responsável', mtInformation, [mbOk], 0);
//  end;
//end;

//procedure TFrmPrincipalNovo.AlertarVencimentoCertificado;
//var
//  diasRestantes: Integer;
//begin
//   try
//     DMEmpresa.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX  := TGlobal.GetInstance.EmpnCertificadoCaminho;
//     DMEmpresa.ACBrNFeNota.Configuracoes.Certificados.Senha       := TGlobal.GetInstance.EmpnCertificadoSenha;
//     DMEmpresa.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie := TGlobal.GetInstance.EmpnCertificadoSerial;
//
//     diasRestantes := Trunc(TDate(DMEmpresa.ACBrNFeNota.SSL.CertDataVenc) - getDate);
//     if ((DMEmpresa.ACBrNFeNota.SSL.CertDataVenc > 0) and (diasRestantes < 30)) then
//        MessageDlg('Data de vencimento do certificado: ' + FormatDateTime('dd/mm/yyyy', DMEmpresa.ACBrNFeNota.SSL.CertDataVenc) + sLineBreak
//                   + iif((diasRestantes <= 0), 'Certificado Vencido','Faltam : ' + IntToStr(diasRestantes) + ' dias.'), mtWarning, [mbOk], 0);
//   except
//
//   end;
//end;

procedure TFrmPrincipalNovo.AplicarAparencia(pSkinName: String);
var
  vApenasRibbon, vMostrarCapition: Boolean;
  vComboBox: TCxCombobox;
begin
  vApenasRibbon := barlblSkinRibbon.EditValue;
  DisableAero := barlblDesabilitarAero.EditValue;

  rbnMenu.Style := TdxRibbonStyle(vStyleSkin);

  if (pSkinName <> EmptyStr) then
  begin
    vSkinName := pSkinName;
    if (vApenasRibbon) then
    begin
      DMBase.dxskncntrlr1.NativeStyle := True;
      DMBase.dxskncntrlr1.SkinName := 'UserSkin';
    end
    else
    begin
      DMBase.dxskncntrlr1.NativeStyle := (UpperCase(pSkinName) = 'NATIVE');
      DMBase.dxskncntrlr1.SkinName := pSkinName;
    end;
    dxBarManager1.BeginUpdate;
    try
      dxBarManager1.LookAndFeel.NativeStyle := False;
      if (UpperCase(pSkinName) = 'NATIVE')  then
      begin
        if (vStyleSkin = 0) then
        begin
          rbnMenu.ColorSchemeName := 'UserSkin';
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end
        else
        if (vStyleSkin = 1) then
        begin
          rbnMenu.ColorSchemeName := 'Silver';
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end
        else
        if (vStyleSkin = 2) then
        begin
          rbnMenu.ColorSchemeName := 'White';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 3) then
        begin
          rbnMenu.ColorSchemeName := 'LightGray';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 4) then
        begin
          rbnMenu.ColorSchemeName := 'ColoFul';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 5) then
        begin
          rbnMenu.ColorSchemeName := 'White';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end;

      end
      else
      if (UpperCase(pSkinName) = 'BLACK') or (UpperCase(pSkinName) = 'SIVER') or (UpperCase(pSkinName) = 'SILVER')  then
      begin
        dxBarManager1.LookAndFeel.SkinName := 'Black';
        rbnMenu.ColorSchemeName := 'UserSkin';
      end
      else
      begin
        rbnMenu.ColorSchemeName := pSkinName;
        try
          dxBarManager1.LookAndFeel.SkinName := pSkinName;
        except
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end;
      end;
    finally
      dxBarManager1.EndUpdate();
    end;
  end;

  DMBase.dxskncntrlr1.Refresh;

  Self.Repaint;
end;

procedure TFrmPrincipalNovo.ArvoreKeyPress(Sender: TObject; var Key: Char);
begin

end;

procedure TFrmPrincipalNovo.ArvoreSQLKeyPress(Sender: TObject; var Key: Char);
begin

end;

procedure TFrmPrincipalNovo.AvisarAgendamentoEnvioRelatorio;
begin

end;

procedure TFrmPrincipalNovo.AvisarDocumentosFiscais;
begin

end;

procedure TFrmPrincipalNovo.AvisarProdutosAlteradosIMendes;
begin

end;

procedure TFrmPrincipalNovo.AvisarRemessaPendente;
begin

end;

procedure TFrmPrincipalNovo.barlblCaptionToolBarPropertiesChange(Sender: TObject);
begin
  AplicarAparencia(vSkinName);
end;

procedure TFrmPrincipalNovo.barlblDesabilitarAeroPropertiesChange(Sender: TObject);
begin
  AplicarAparencia(vSkinName);
end;

procedure TFrmPrincipalNovo.barlblSkinRibbonPropertiesChange(Sender: TObject);
begin
  AplicarAparencia(vSkinName);
end;

procedure TFrmPrincipalNovo.barlblStyleRibbonPropertiesChange(Sender: TObject);
begin
  vStyleSkin := (TcxBarEditItemControl(barlblStyleRibbon.Links[0].Control).Edit as TcxComboBox).ItemIndex;
  AplicarAparencia(vSkinName);
end;

procedure TFrmPrincipalNovo.CarregarAparencia;
var
  vComboBox: TcxComboBox;
  vMenu: TMemoryStream;
begin
  DMBase.fdqryUSU_CONF.Close;
  DMBase.fdqryUSU_CONF.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMBase.fdqryUSU_CONF.Open;

  rbnMenu.ShowTabGroups := False;

  if not(DMBase.fdqryUSU_CONFUSU_SKIN.AsString = EmptyStr) then
  begin
    if not(DMBase.fdqryUSU_CONFUSU_MENU.AsString = EmptyStr) then
    begin
      vMenu := TMemoryStream.Create;
      try
        try
          DMBase.fdqryUSU_CONFUSU_MENU.SaveToStream(vMenu);
          vMenu.Position := 0;
          dxBarManager1.LoadFromStream(vMenu);
        except
        end;
      finally
        FreeAndNil(vMenu);
      end;
    end;
    vSkinName := DMBase.fdqryUSU_CONFUSU_SKIN.AsString;
    barlblSkinRibbon.EditValue := (DMBase.fdqryUSU_CONFUSU_APENAS_RIBBON.AsString = 'S');
    barlblDesabilitarAero.EditValue := (DMBase.fdqryUSU_CONFUSU_DESABILITAR_AERO.AsString = 'S');
    vStyleSkin := DMBase.fdqryUSU_CONFUSU_STYLE.AsInteger;
    barlblStyleRibbon.EditValue := TcxComboBoxProperties(barlblStyleRibbon.Properties).Items[vStyleSkin];
    cxBarLinguas.EditValue := TcxComboBoxProperties(cxBarLinguas.Properties).Items[0];
  end
  else
  begin
    vSkinName := 'NATIVE';
    barlblSkinRibbon.EditValue := False;
    barlblDesabilitarAero.EditValue := False;
    vStyleSkin := 5;
    barlblStyleRibbon.EditValue := TcxComboBoxProperties(barlblStyleRibbon.Properties).Items[vStyleSkin];
  end;

  AplicarAparencia(vSkinName);
  rbnMenu.ActiveTab := rbnMenu.Tabs[0];
end;

procedure TFrmPrincipalNovo.CarregarParametrosSistema;
var
  vTitulo: String;
begin
  Timer.Enabled := false;
  try
    rbnmenu.BarManager := dxBarManager1;
    rbnmenu.Visible := True;
    rbnmenu.Enabled := True;

    CarregarAparencia;        // ← MOVE PRA ANTES
    rbnmenu.Refresh;          // ← E AGORA DEPOIS

    CarregarAparencia;

    vTitulo := TGlobal.GetInstance.EmpFantasia + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'A') then
      vTitulo := 'Autônomo - '+ TGlobal.GetInstance.EmpFantasia + ' - ' + TGlobal.GetInstance.FormatarCampo('CPF', TGlobal.GetInstance.EmpCnpj)
    else
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'M') then
      vTitulo := 'MEI - MICRO EMPREENDEDOR INDIVIDUAL - '+ TGlobal.GetInstance.EmpFantasia + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);

    FrmPrincipalNovo.Caption := vTitulo;

    // Carregar informações da barra de status na página inicial
    statPrincipal.Panels[0].Text := 'Empresa: ' + TGlobal.GetInstance.EmpFantasia;
    statPrincipal.Panels[1].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;

    statPrincipal.Panels[5].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];

    if (TGlobal.GetInstance.StatusLicenca = 'A') then
      statPrincipal.Panels[2].Text := 'Licença ATIVADA até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.ValidadeLicenca)
    else
    if (TGlobal.GetInstance.StatusLicenca = 'B') then
      statPrincipal.Panels[2].Text := 'Sistema Bloqueado'
    else
    if (TGlobal.GetInstance.StatusLicenca = 'V') then
    begin
      statPrincipal.Panels[2].Text := 'Licença valida até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.ValidadeLicenca);
      statPrincipal.Panels[2]
    end;

    TGlobal.GetInstance.CarregarPermissoesUsuarioNovo(Acoes);

    textoPanel := statPrincipal.Panels[0].Text;

    if (TGlobal.GetInstance.UsuAdministrador = 'S') then
    begin
      rbnmenu.PopupMenuItems := [rpmiItems,rpmiMoreCommands,rpmiQATPosition,rpmiQATAddRemoveItem,rpmiMinimizeRibbon,rpmiCustomizeRibbon,rpmiCustomizeQAT];
      dxBarManager1.canCustomize := True;
      dxbrBarraRapida.AllowCustomizing := True;
      dxbrBarraRapida.AllowQuickCustomizing := True;
    end
    else
    begin
      rbnmenu.PopupMenuItems := [];
      dxBarManager1.canCustomize := False;
      dxbrBarraRapida.AllowCustomizing := False;
      dxbrBarraRapida.AllowQuickCustomizing := False;
    end;

    Application.ProcessMessages;
  finally
  //  FreeAndNil(FrmSplash);
    Timer.Enabled := true;
  end;
end;

procedure TFrmPrincipalNovo.dxbrbtnResetarSkinClick(Sender: TObject);
begin
  ResetarAparencia;
end;

procedure TFrmPrincipalNovo.dxbrbtnSalvarSkinClick(Sender: TObject);
begin
  SalvarAparencia;
end;

procedure TFrmPrincipalNovo.dxbrlrgbtnact_Mov_PDVClick(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pedido_Venda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmMovPedidoVenda, False, act_Mov_Pedido_Venda.ImageIndex);
end;

procedure TFrmPrincipalNovo.dxlbtnact_Cad_Prod_LigacaoClick(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Ligacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o suporte.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TFrmCadProdLigacao, False, act_Cad_Prod_Ligacao.ImageIndex);
end;

procedure TFrmPrincipalNovo.dxlbtnact_Cad_Cartao_CreditoClick(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Adm_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o Desenvolvedor.', mtInformation, [mbOk], 0);
    Exit;
  end;

  FTDI.MostrarFormulario(TfrmCadAdmCartao, False, act_Cad_Adm_Cartao.ImageIndex);
end;

procedure TFrmPrincipalNovo.dxSkinChooserGalleryItem1SkinChanged(
  Sender: TObject; const ASkinName: string);
begin
  AplicarAparencia(ASkinName);
end;

procedure TFrmPrincipalNovo.FormActivate(Sender: TObject);
begin
 //   tmrValidarLicenca.enabled := True;
end;

procedure TFrmPrincipalNovo.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;

  if (Self.AlertarMovEstoquePendente) then
   Exit;

  if (MessageDlg('Tem certeza que deseja sair do sistema?', TMsgDlgType.mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
  end;
end;

procedure TFrmPrincipalNovo.FormCreate(Sender: TObject);
var
  cArqIni : String;
  Retorno: TModalResult;
  vContinuar: Boolean;
begin
  vContinuar := False;

  SalvarMenuPadrao;
  DisableAero := True;

  try
    // Atualizar scripts
    UClassControleVersao.AtualizarScript;

    // Verificar versão pendente
    if (UClassControleVersao.VerificarAtualizacaoPendente) then
    begin
      Application.CreateForm(TFrmControleVersao, FrmControleVersao);
      try
        FrmControleVersao.ShowModal;
      finally
        FreeAndNil(FrmControleVersao);
      end;
    end;

    cArqIni := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';

    if not FileExists(cArqIni) then
    begin
      Application.CreateForm(TFrmBemVindo, FrmBemVindo);
      try
        Retorno := FrmBemVindo.ShowModal;

        if (Retorno = mrRetry) then
        begin
          TGlobal.GetInstance.Demo := False;

          Application.CreateForm(TfrmManSolicitaLicenca, frmManSolicitaLicenca);
          try
            frmManSolicitaLicenca.ShowModal;
          finally
            FreeAndNil(frmManSolicitaLicenca);
          end;

          Application.Terminate;
          Exit;
        end
        else
        if (Retorno = mrOk) then
        begin
          TGlobal.GetInstance.Demo := True;

          vContinuar := AbrirLoginSistema;

          if not vContinuar then
          begin
            Application.Terminate;
            Exit;
          end;

          giroHorario := 1;
        end
        else
        begin
          Application.Terminate;
          Exit;
        end;

      finally
        FreeAndNil(FrmBemVindo);
      end;
    end
    else
    begin
      TGlobal.GetInstance.Demo := False;

      vContinuar := AbrirLoginSistema;

      if not vContinuar then
      begin
        Application.Terminate;
        Exit;
      end;

      giroHorario := 1;
    end;

    // NÃO chame CarregarParametrosSistema aqui.
    // Ele já foi chamado dentro de AbrirLoginSistema.

    FTDI := TTDI.Create(Self, TFrmHome);
    FTDI.MostrarMenuPopup := True;
    FTDI.PageControl.Images := DMBase.ilImagensPrincipal;
    FTDI.PageControl.Properties.CloseButtonMode := cbmActiveTab;
    FTDI.PageControl.Properties.AllowTabDragDrop := True;
    FTDI.PageControl.Options := [
      pcoAlwaysShowGoDialogButton,
      pcoCloseButton,
      pcoGoDialog,
      pcoGradient,
      pcoGradientClientArea,
      pcoRedrawOnResize
    ];

    pnlAgendamento.Visible := False;

    Position := poDefault;
    WindowState := wsMaximized;
    pgcControle.Align := alClient;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmPrincipalNovo.FormDestroy(Sender: TObject);
begin
  Application.Terminate;
  KillTask(Application.ExeName);
end;

procedure TFrmPrincipalNovo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
  begin
    self.Close;
  end
end;

procedure TFrmPrincipalNovo.FormResize(Sender: TObject);
begin
//  if (TGlobal.MaquinaDesenvolvedor) then
//     exit;
//
//  if not(vAvisouAgendamento) then
//  begin
//    Application.ProcessMessages;
//
//    AvisarAgendamentoEnvioRelatorio();
//
//    AlertarNotasPendentes;
//
//    ResolverPendencias;
//
//    AletarOSGarantiaVencida;
//
//    AlertarVencimentoCertificado;
//
//    AvisarDocumentosFiscais;
//
//    UGeradorSQL.AlertarTelaPersonalizada;
//
//    AvisarProdutosAlteradosIMendes;
//
//    AvisarRemessaPendente;
//
//    vAvisouAgendamento := True;
//  end;


end;

procedure TFrmPrincipalNovo.FormShow(Sender: TObject);
begin
//  if Assigned(FrmSplashAbertura) then
//  begin
//    if FrmSplashAbertura.Active then
//    begin
//      FrmSplashAbertura.Hide;
//      FrmSplashAbertura.Close;
//    end;
//    FreeAndNil(FrmSplashAbertura);
//  end;
//
//  // Força ocupar a tela toda
//  Position := poDefault;
//  //WindowState := wsMaximized;
//
//  // Garante que o PageControl ocupe toda área útil abaixo do Ribbon
//  pgcControle.Align := alClient;
//
//  // Painel de agendamento, se não estiver usando, deixa escondido
//  pnlAgendamento.Visible := False;

  if Assigned(FrmSplashAbertura) then
  begin
    if FrmSplashAbertura.Active then
    begin
      FrmSplashAbertura.Hide;
      FrmSplashAbertura.Close;
    end;
    FreeAndNil(FrmSplashAbertura);
  end;
end;

procedure TFrmPrincipalNovo.LavenderClassico1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Lavender Classico');
end;

procedure TFrmPrincipalNovo.Luna1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Luna');
end;

procedure TFrmPrincipalNovo.ResetarAparencia;
var
  vComboBox: TCxCombobox;
  AItemIndex: Integer;
  AProperties: TcxComboBoxProperties;
  AValue: string;
begin
  if (MessageDlg('Tem certeza que deseja resetar a Aparência?', mtInformation, [mbYes, mbNo], 0) <> mrYes) then
    exit;

  vSkinName := 'Native';
  vStyleSkin := 5;
  barlblSkinRibbon.EditValue :=  False;
  barlblDesabilitarAero.EditValue :=  False;
//  barlblCaptionToolBar.EditValue := False;


  barlblStyleRibbon.EditValue := TcxComboBoxProperties(barlblStyleRibbon.Properties).Items[vStyleSkin];
  vMenuPadrao.Position := 0;
  dxBarManager1.LoadFromStream(vMenuPadrao);
  AplicarAparencia(vSkinName);

  DMBase.fdqryUSU_CONF.Close;
  DMBase.fdqryUSU_CONF.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMBase.fdqryUSU_CONF.Open;
  DMBase.fdqryUSU_CONF.Edit;
  DMBase.fdqryUSU_CONFUSU_SKIN.AsString             := vSkinName;
  DMBase.fdqryUSU_CONFUSU_STYLE.AsInteger           := vStyleSkin;
  DMBase.fdqryUSU_CONFUSU_APENAS_RIBBON.AsString    := iif(barlblSkinRibbon.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_DESABILITAR_AERO.AsString := iif(barlblDesabilitarAero.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_MENU.Clear;
  DMBase.fdqryUSU_CONF.Post;

  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TFrmPrincipalNovo.SalvarAparencia;
var
  vMenu: TMemoryStream;
begin
  DMBase.fdqryUSU_CONF.Close;
  DMBase.fdqryUSU_CONF.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMBase.fdqryUSU_CONF.Open;
  DMBase.fdqryUSU_CONF.Edit;
  DMBase.fdqryUSU_CONFUSU_SKIN.AsString             := vSkinName;
  DMBase.fdqryUSU_CONFUSU_STYLE.AsInteger           := vStyleSkin;
  DMBase.fdqryUSU_CONFUSU_APENAS_RIBBON.AsString    := iif(barlblSkinRibbon.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_DESABILITAR_AERO.AsString := iif(barlblDesabilitarAero.EditValue, 'S', 'N');

  vMenu := TMemoryStream.Create;
  try
    dxBarManager1.SaveToStream(vMenu);
    vMenu.Position := 0;
    DMBase.fdqryUSU_CONFUSU_MENU.LoadFromStream(vMenu);
  finally
    FreeAndNil(vMenu);
  end;

  DMBase.fdqryUSU_CONF.Post;

  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

procedure TFrmPrincipalNovo.SalvarMenuPadrao;
begin
  vMenuPadrao := TMemoryStream.Create;
  try
    vMenuPadrao.Position := 0;
    dxBarManager1.SaveToStream(vMenuPadrao);
  finally
  end;
end;

procedure TFrmPrincipalNovo.statPrincipalDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
var dias: Integer;
begin
  with StatPrincipal.Canvas do
  begin
    case Panel.Index of
      0: // Primeiro Panel
      begin

      end;
      1: // Segundo panel
      begin

      end;
      2: // Terceiro panel
      begin
        if (TGlobal.GetInstance.StatusLicenca = 'A') then
        begin
          Font.Color := clBlack;
          Font.Style := [fsBold];
        end
        else
        if (TGlobal.GetInstance.StatusLicenca = 'B') then
        begin
          Font.Color := clRed;
          Font.Style := [fsBold];
        end
        else
        if (TGlobal.GetInstance.StatusLicenca = 'V') then
        begin
          dias := DaysBetween(Date,TGlobal.GetInstance.ValidadeLicenca);
          if (dias in [0,1,2] ) then
          begin
            Font.Color := clRed;
            Font.Style := [fsBold];
            Font.Size := 10;
          end
          else
          if (dias in [3,4,5] ) then
          begin
            Font.Color := clWebDarkOrange;
            Font.Style := [fsBold];
            Font.Size := 10;
          end
          else
          begin
            Font.Color := clBlack;
            Font.Style := [fsBold];
            Font.Size := 10;
          end;
        end;
      end;
    end;
    FillRect(Rect);
    // Alinhamento do Texto, para modificar altere os números
    TextRect(Rect, 2 + Rect.Left, 0 + Rect.Top, Panel.Text);
  end;
end;

procedure TFrmPrincipalNovo.TimerTimer(Sender: TObject);
procedure _giroHorario();
  begin
    case giroHorario of
      1 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   -';
            giroHorario := 2;
            Exit;
          end;
      2 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   \';
            giroHorario := 3;
            Exit;
          end;
      3 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   |';
            giroHorario := 4;
            Exit;
          end;
      4 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   /';
            giroHorario := 1;
            Exit;
          end;
    end;
  end;
begin
  try
    statPrincipal.Panels[4].Text := TGlobal.getInstance.mostradata() + ' ' + TGlobal.getInstance.mostrahora();
    _giroHorario();
  except
    on E : Exception do
    begin
      Timer.Enabled := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOK], 0);
      Timer.Enabled := True;
    end;
  end;
end;

procedure TFrmPrincipalNovo.tmrValidarLicencaTimer(Sender: TObject);
begin

//  if TGlobal.getInstance.ValidadeLicenca < getDate then
//  begin
//    tmrValidarLicenca.enabled := false;
//    MessageDlg('Sistema com Licença inválida! Por favor entrar em contato com administrador do sistema!', mtInformation, [mbOK], 0);
//    act_Sis_LogoffExecute(self);
//  end;
end;

procedure TFrmPrincipalNovo.tvwPrincipalDblClick(Sender: TObject);
var
  i: integer;
begin
//  for i := 0 to Pred(Acoes.ActionCount) do
//  begin
//    if (tvwPrincipal.Selected.Text = TAction(Acoes.Actions[i]).Caption) then
//      TAction(Acoes.Actions[i]).Execute;
//  end;
end;

function TFrmPrincipalNovo.BuscarCaption(Sender: TObject): String;
var
  RttiCtx: TRttiContext;
  RttiType: TRttiType;
  Prop: TRttiProperty;
  Valor: TValue;
begin
  RttiType := RttiCtx.GetType(Sender.ClassType);
  ShowMessage(RttiType.ToString);
  ShowMessage((Sender as TdxBarLargeButton).caption);
  Prop := RttiType.GetProperty('Caption');
  if Assigned(Prop) then
  begin
    Valor := Prop.GetValue(Sender);
    Result := Valor.ToString;
  end
  else
    Result := '';
end;


procedure TFrmPrincipalNovo.ListarPropriedades(Componente: TObject);
var
  Contexto: TRttiContext;
  Tipo: TRttiType;
  Prop: TRttiProperty;
  Propriedades: TStringList;
begin
  Propriedades := TStringList.create;

  Contexto := TRttiContext.Create;
  try
    Tipo := Contexto.GetType(Componente.ClassType);
    Propriedades.Add('Propriedades de ' + Componente.ClassName + ':');
    for Prop in Tipo.GetProperties do
    begin
      if Prop.IsReadable then
      begin
        try
          Propriedades.add(' - ' + Prop.Name + ' = ' + Prop.GetValue(Componente).ToString);
        except
          Propriedades.add(' - ' + Prop.Name + ' = <erro ao ler>');
        end;
      end
      else
        Propriedades.add(' - ' + Prop.Name + ' (não legível)');
    end;
  finally
    Contexto.Free;
    ShowMessage(Propriedades.text);
    FreeandNil(propriedades);
  end;
end;
end.
