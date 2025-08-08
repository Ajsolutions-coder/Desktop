unit UPrincipal;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  Vcl.CustomizeDlg, System.Actions,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnMenus, Vcl.ActnCtrls,
  Vcl.ComCtrls, UClassGlobal,
  UCadProdLigacao, UCadProdCor, UCadTransportador,
   Vcl.Themes,  dxSkinsForm, cxClasses, cxLookAndFeels, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ToolWin, dxGDIPlusClasses,
  Vcl.Buttons,
  System.ImageList, FireDAC.UI.Intf, FireDAC.Stan.Async,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Comp.Script,
  URelGeolocalizacaoPedido, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxLocalization, UCadLicencas, UDMLicencas, UMovFCI,
  UMovRCPE, UMovRecepcaoCompra, UCadClassificacao, UManSaldoPlanoContasRealizado,
  UCadSeguradora, UCadFamilia, UMovBorderoComissao, UMovMovimentoContaRealizado,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxCore;

type
  TFrmPrincipal = class(TForm)
    BarraPadrao: TActionToolBar;
    ActionMainMenuBar: TActionMainMenuBar;
    Acoes: TActionManager;
    CustomizeDlg: TCustomizeDlg;
    PopupMenu: TPopupMenu;
    Personalizar1: TMenuItem;
    Timer: TTimer;
    act_Cad_Cliente: TAction;
    act_Cad_Fornecedor: TAction;
    act_Cad_Usuario: TAction;
    act_Cad_Empresa: TAction;
    act_Cad_Cidade: TAction;
    act_Conf_Formulario: TAction;
    act_Sis_Sair: TAction;
    act_Sis_Logoff: TAction;
    act_Cad_Usu_Perfil: TAction;
    act_Cad_Prod_Marca: TAction;
    act_Cad_Prod_Grupo: TAction;
    act_Cad_Prod_Sub_Grupo: TAction;
    act_Mov_Recebimento: TAction;
    act_Mov_Bordero_Recebimento: TAction;
    act_Mov_Cheque_Recebido: TAction;
    act_Cad_Banco: TAction;
    act_Mov_Pagamento: TAction;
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
    act_Mov_PDV: TAction;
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
    act_Mov_Auditoria: TAction;
    act_Conf_Importacao_Wgestor: TAction;
    act_Rel_Nota_Fiscal: TAction;
    dxskncntrlr1: TdxSkinController;
    act_Rel_Faturamento_CFOP_CST: TAction;
    act_Mov_Cupom_Fiscal: TAction;
    act_Cad_Unidade_Medida: TAction;
    act_Mov_Manifestacao_Destinatario: TAction;
    tvwPrincipal: TTreeView;
    tlb1: TToolBar;
    btnMostrarArvore: TToolButton;
    btnExpandir: TToolButton;
    btnRecolher: TToolButton;
    btnFecharArvore: TToolButton;
    act_Rel_Cheque_Recebido: TAction;
    act_Cad_Colaborador: TAction;
    act_Mov_Acerto_Estoque: TAction;
    imgri: TImage;
    act_Mov_Pedido_Venda: TAction;
    act_Cad_Grade: TAction;
    act_Sis_Registro_Utilizado: TAction;
    act_Mov_Recepcao_Pedido: TAction;
    act_Mov_Pedido_Compra: TAction;
    act_Mov_Boleto: TAction;
    act_Cad_Tabela_Preco: TAction;
    act_Mov_Carga: TAction;
    act_Rel_Ped_Venda: TAction;
    act_Rel_Tabela_Preco: TAction;
    act_Mov_Devolucao: TAction;
    act_Rel_Comissao_Nayna: TAction;
    act_Cad_Ecf: TAction;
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
    act_Rel_Cliente_Resumo: TAction;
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
    act_Cad_Terminal_PDV: TAction;
    act_Sincronizacao_PDV: TAction;
    act_Rel_Venda_Caixa: TAction;
    act_Rel_Valores_Recebidos: TAction;
    act_Rel_Plano_Contas: TAction;
    act_Mov_Reducao_Z: TAction;
    act_Rel_Pedido_Venda_Etq: TAction;
    act_Cad_Regiao: TAction;
    act_Cad_Grupo_Tributos: TAction;
    act_Manifesto_eletronico_mdfe: TAction;
    act_Gerar_Arquivo_Tek_System: TAction;
    act_Rel_Itens_Compras_Cliente: TAction;
    act_Gerar_Inventario_Tek_System: TAction;
    act_Mov_Fechamento_Cx_Fin: TAction;
    act_Rel_Comissionado: TAction;
    act_Fechamento_PDV: TAction;
    act_Mov_Ordem_Producao: TAction;
    act_Mov_Bordero_Negociacao: TAction;
    act_Mov_Bordero_Cobranca: TAction;
    act_Cad_CEST: TAction;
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
    act_Rel_Cheque_Emitido: TAction;
    act_Rel_Produtos_Vendidos: TAction;
    act_Rel_Cupom_Fiscal: TAction;
    act_Sis_Gerenciamento: TAction;
    act_Mov_Movimento_Conta: TAction;
    act_Rel_Resumo_Sintegra: TAction;
    act_Fast_Report: TAction;
    act_Cad_Estado: TAction;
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
    cxLocalizer: TcxLocalizer;
    act_Gerar_Inventario: TAction;
    act_Rel_Ordem_Producao: TAction;
    act_Mov_DRE: TAction;
    act_Cad_Licencas: TAction;
    act_Listagem_Pedidos_Producao: TAction;
    act_Corrigir_Dados: TAction;
    statPrincipal: TStatusBar;
    act_Mov_FCI: TAction;
    act_Mov_RCPE: TAction;
    act_Mov_Recepcao_Compra: TAction;
    act_Cad_Classificacao: TAction;
    act_Mov_Plano_Contas_Realizado: TAction;
    act_Cad_Seguradora: TAction;
    act_Rel_Saldo_Contas: TAction;
    act_Rel_Saldo_Contas_Diario: TAction;
    act_Rel_cliente_produto: TAction;
    act_Recibo_Avulso: TAction;
    act_Cad_Familia: TAction;
    act_Rel_Resumo_Mensal: TAction;
    act_Rel_Comissao_Vendedor: TAction;
    act_Rel_Resumo_Itens: TAction;
    act_Rel_Comissao_Supervisor: TAction;
    act_Mala_Direta: TAction;
    act_Mov_Bordero_comissao: TAction;
    act_Mov_Movimento_Conta_Realizado: TAction;
    act_Historico_Cliente: TAction;
    act_Rel_Prod_Composicao: TAction;
    act_Rel_Movimentacao_Produto: TAction;
    act_Mov_Conta_Comissao: TAction;
    act_Cad_Cotacao: TAction;
    act_Cad_Costureiro: TAction;
    act_Mov_Etq_Costureiro: TAction;
    act_Man_Recepcao_Etiquetas: TAction;
    Imagens: TImageList;
    ImagensGrandes: TImageList;
    ilTreeView: TImageList;
    act_Rel_Resumo_Ped_Compra: TAction;
    act_Cad_Msg_Sistema: TAction;
    act_Cad_Revenda: TAction;
    act_Rel_Pedido_Venda_EtqZebra: TAction;

    procedure Personalizar1Click(Sender: TObject);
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
    procedure act_Cad_AgenciaExecute(Sender: TObject);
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
    procedure act_Cad_Prod_LigacaoExecute(Sender: TObject);
    procedure act_Cad_Prod_CorExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_RecebidaExecute(Sender: TObject);
    procedure act_Cad_TransportadorExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure act_Mov_SintegraExecute(Sender: TObject);
    procedure act_ContratoExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_InutilizadaExecute(Sender: TObject);
    procedure act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
    procedure act_Cad_VendedorExecute(Sender: TObject);
    procedure btnSpedFiscalClick(Sender: TObject);
    procedure act_Mov_Sped_FiscalExecute(Sender: TObject);
    procedure act_Mov_Sped_Pis_CofinsExecute(Sender: TObject);
    procedure act_Rel_Produto_EstoqueExecute(Sender: TObject);
    procedure act_Mov_Ordem_ServicoExecute(Sender: TObject);
    procedure act_Cad_TecnicoExecute(Sender: TObject);
    procedure act_Rel_Comissao_TecnicoExecute(Sender: TObject);
    procedure act_Rel_Contas_ReceberExecute(Sender: TObject);
    procedure act_Mov_AuditoriaExecute(Sender: TObject);
    procedure act_Conf_Importacao_WgestorExecute(Sender: TObject);
    procedure act_Rel_Nota_FiscalExecute(Sender: TObject);
    procedure Windows1Click(Sender: TObject);
    procedure CyanDusk1Click(Sender: TObject);
    procedure IcebergClassico1Click(Sender: TObject);
    procedure ShapphireKamri1Click(Sender: TObject);
    procedure act_Rel_Faturamento_CFOP_CSTExecute(Sender: TObject);
    procedure act_Mov_Cupom_FiscalExecute(Sender: TObject);
    procedure act_Cad_Unidade_MedidaExecute(Sender: TObject);
    procedure act_Mov_Manifestacao_DestinatarioExecute(Sender: TObject);
    procedure btnFecharArvoreClick(Sender: TObject);
    procedure btnRecolherClick(Sender: TObject);
    procedure btnExpandirClick(Sender: TObject);
    procedure btnMostrarArvoreClick(Sender: TObject);
    procedure tvwPrincipalDblClick(Sender: TObject);
    procedure CustomizeDlgClose(Sender: TObject);
    procedure AcoesExecute(Action: TBasicAction; var Handled: Boolean);
    procedure act_Rel_Cheque_RecebidoExecute(Sender: TObject);
    procedure act_Cad_ColaboradorExecute(Sender: TObject);
    procedure act_Mov_Acerto_EstoqueExecute(Sender: TObject);
    procedure act_Mov_Pedido_VendaExecute(Sender: TObject);
    procedure act_Cad_GradeExecute(Sender: TObject);
    procedure act_Sis_Registro_UtilizadoExecute(Sender: TObject);
    procedure act_Mov_Recepcao_PedidoExecute(Sender: TObject);
    procedure act_Mov_Pedido_CompraExecute(Sender: TObject);
    procedure act_Mov_Recepcao_Pedido_CompraExecute(Sender: TObject);
    procedure act_Mov_BoletoExecute(Sender: TObject);
    procedure act_Cad_Tabela_PrecoExecute(Sender: TObject);
    procedure act_Mov_CargaExecute(Sender: TObject);
    procedure act_Rel_Ped_VendaExecute(Sender: TObject);
    procedure act_Rel_EstoqueExecute(Sender: TObject);
    procedure act_Rel_Tabela_PrecoExecute(Sender: TObject);
    procedure act_Mov_DevolucaoExecute(Sender: TObject);
    procedure act_Rel_Comissao_NaynaExecute(Sender: TObject);
    procedure act_Mov_Ficha_ProducaoExecute(Sender: TObject);
    procedure act_Cad_ContatoExecute(Sender: TObject);
    procedure act_Cad_Cliente_GrupoExecute(Sender: TObject);
    procedure act_Rel_Acerto_EstoqueExecute(Sender: TObject);
    procedure act_Rel_BoletosExecute(Sender: TObject);
    procedure act_Rel_Contas_PagarExecute(Sender: TObject);
    procedure act_Mov_Bordero_ResiduoExecute(Sender: TObject);
    procedure act_Rel_Boleto_ImportadosExecute(Sender: TObject);
    procedure act_Rel_Cliente_EnderecoExecute(Sender: TObject);
    procedure act_Rel_DevolucaoExecute(Sender: TObject);
    procedure act_Rel_Venda_Grupo_ClienteExecute(Sender: TObject);
    procedure act_Rel_Cliente_ResumoExecute(Sender: TObject);
    procedure act_Cad_VeiculoExecute(Sender: TObject);
    procedure act_Rel_Frota_VeiculoExecute(Sender: TObject);
    procedure act_Cad_Plano_ContasExecute(Sender: TObject);
    procedure act_Mov_Movimento_CaixaExecute(Sender: TObject);
    procedure act_Cad_CaixaExecute(Sender: TObject);
    procedure act_Mov_Carga_BalancaExecute(Sender: TObject);
    procedure act_Cad_GondolaExecute(Sender: TObject);
    procedure act_Mov_OrcamentoExecute(Sender: TObject);
    procedure act_Rel_Fechamento_CaixaExecute(Sender: TObject);
    procedure act_Cad_Terminal_PDVExecute(Sender: TObject);
    procedure act_Sincronizacao_PDVExecute(Sender: TObject);
    procedure act_Rel_Venda_CaixaExecute(Sender: TObject);
    procedure act_Rel_Valores_RecebidosExecute(Sender: TObject);
    procedure act_Rel_Plano_ContasExecute(Sender: TObject);
    procedure act_Mov_Reducao_ZExecute(Sender: TObject);
    procedure act_Rel_Pedido_Venda_EtqExecute(Sender: TObject);
    procedure act_Cad_RegiaoExecute(Sender: TObject);
    procedure act_Cad_Grupo_TributosExecute(Sender: TObject);
    procedure act_Manifesto_eletronico_mdfeExecute(Sender: TObject);
    procedure act_Gerar_Arquivo_Tek_SystemExecute(Sender: TObject);
    procedure act_Exportacao_Busca_PrecoExecute(Sender: TObject);
    procedure act_Rel_Itens_Compras_ClienteExecute(Sender: TObject);
    procedure act_Gerar_Inventario_Tek_SystemExecute(Sender: TObject);
    procedure act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
    procedure act_Cad_ComissionadoExecute(Sender: TObject);
    procedure act_Fechamento_PDVExecute(Sender: TObject);
    procedure act_Mov_Ordem_ProducaoExecute(Sender: TObject);
    procedure act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
    procedure act_Mov_Bordero_CobrancaExecute(Sender: TObject);
    procedure act_Cad_CESTExecute(Sender: TObject);
    procedure act_Mov_Colaborador_OcorrenciaExecute(Sender: TObject);
    procedure act_Cad_OcorrenciasExecute(Sender: TObject);
    procedure act_Mov_Bordero_BoletoExecute(Sender: TObject);
    procedure act_Gerar_Financeiro_Tek_SystemExecute(Sender: TObject);
    procedure act_Mov_Transf_EstoqueExecute(Sender: TObject);
    procedure act_Cad_FeriadoExecute(Sender: TObject);
    procedure act_Cupons_Forma_PgtoExecute(Sender: TObject);
    procedure act_Mov_Movimentacao_ProdutosExecute(Sender: TObject);
    procedure act_Cad_Senha_LiberacaoExecute(Sender: TObject);
    procedure act_Rel_Residuo_RcbtoExecute(Sender: TObject);
    procedure act_Tipo_ServicoExecute(Sender: TObject);
    procedure act_Cad_Peca_ClienteExecute(Sender: TObject);
    procedure act_Rel_Cheque_EmitidoExecute(Sender: TObject);
    procedure act_Rel_Produtos_VendidosExecute(Sender: TObject);
    procedure act_Rel_Cupom_FiscalExecute(Sender: TObject);
    procedure act_Sis_GerenciamentoExecute(Sender: TObject);
    procedure act_Mov_Movimento_ContaExecute(Sender: TObject);
    procedure act_Rel_Resumo_SintegraExecute(Sender: TObject);
    procedure act_Fast_ReportExecute(Sender: TObject);
    procedure act_Cad_EstadoExecute(Sender: TObject);
    procedure act_Rel_Faturamento_Pis_CofinsExecute(Sender: TObject);
    procedure act_Rel_OSExecute(Sender: TObject);
    procedure act_Mov_Conta_ExtratoExecute(Sender: TObject);
    procedure act_Cad_Devolucao_MotivoExecute(Sender: TObject);
    procedure act_Sis_Auditoria_TabletExecute(Sender: TObject);
    procedure act_Rel_Positivacao_ClientesExecute(Sender: TObject);
    procedure act_Mov_Plano_ContasExecute(Sender: TObject);
    procedure act_Rel_Produtos_CompradosExecute(Sender: TObject);
    procedure act_Rel_Geolocalizacao_PedidosExecute(Sender: TObject);
    procedure act_Mov_Nota_Fiscal_Serie_DExecute(Sender: TObject);
    procedure act_Mov_Folha_PagamentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_Folha_PagtoExecute(Sender: TObject);
    procedure act_Mov_Conhecimento_TransporteExecute(Sender: TObject);
    procedure act_Gerar_InventarioExecute(Sender: TObject);
    procedure act_Rel_Ordem_ProducaoExecute(Sender: TObject);
    procedure act_Mov_DREExecute(Sender: TObject);
    procedure act_Cad_LicencasExecute(Sender: TObject);
    procedure act_Listagem_Pedidos_ProducaoExecute(Sender: TObject);
    procedure act_Corrigir_DadosExecute(Sender: TObject);
    procedure act_Mov_FCIExecute(Sender: TObject);
    procedure act_Mov_RCPEExecute(Sender: TObject);
    procedure act_Mov_Recepcao_CompraExecute(Sender: TObject);
    procedure act_Cad_ClassificacaoExecute(Sender: TObject);
    procedure act_Mov_Plano_Contas_RealizadoExecute(Sender: TObject);
    procedure act_Cad_SeguradoraExecute(Sender: TObject);
    procedure act_Rel_Saldo_ContasExecute(Sender: TObject);
    procedure act_Rel_Saldo_Contas_DiarioExecute(Sender: TObject);
    procedure act_Rel_cliente_produtoExecute(Sender: TObject);
    procedure act_Recibo_AvulsoExecute(Sender: TObject);
    procedure act_Cad_FamiliaExecute(Sender: TObject);
    procedure act_Rel_Resumo_MensalExecute(Sender: TObject);
    procedure act_Rel_Comissao_VendedorExecute(Sender: TObject);
    procedure act_Rel_Resumo_ItensExecute(Sender: TObject);
    procedure act_Rel_Comissao_SupervisorExecute(Sender: TObject);
    procedure act_Mala_DiretaExecute(Sender: TObject);
    procedure act_Mov_Bordero_comissaoExecute(Sender: TObject);
    procedure act_Mov_Movimento_Conta_RealizadoExecute(Sender: TObject);
    procedure act_Historico_ClienteExecute(Sender: TObject);
    procedure act_Rel_Prod_ComposicaoExecute(Sender: TObject);
    procedure act_Rel_Movimentacao_ProdutoExecute(Sender: TObject);
    procedure act_Mov_Conta_ComissaoExecute(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure act_Cad_CotacaoExecute(Sender: TObject);
    procedure act_Cad_CostureiroExecute(Sender: TObject);
    procedure act_Mov_Etq_CostureiroExecute(Sender: TObject);
    procedure act_Man_Recepcao_EtiquetasExecute(Sender: TObject);
    procedure act_Rel_Resumo_Ped_CompraExecute(Sender: TObject);
    procedure act_Cad_Msg_SistemaExecute(Sender: TObject);
    procedure act_Cad_RevendaExecute(Sender: TObject);
    procedure act_Rel_Pedido_Venda_EtqZebraExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirloginSistema();
    procedure ConstruirArvore;
    function EncontrarNo(const aNome: string): TTreeNode;

  public
    { Public declarations }
    procedure CarregarParametrosSistema();
  end;

var
  FrmPrincipal: TFrmPrincipal;
  TextoPanel: String;
  giroHorario: Integer;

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
  URelContasReceber, UMovAuditoria, UManImportacaoWGestor,
  URelNotaFiscal, URelFaturamentoCFOPCST, UMovCupomFiscal, UCadUnidadeMedida,
  UManManifestacaoDestinatario, URelChequeRecebido, UCadColaborador,
  UMovAcertoEstoque, UDMBase, UMovPedidoVenda, UCadGrade, UManRegistroUtilizado,
  UMovRecepcaoPedido, UMovPedidoCompra, UMovBoleto,
  UCadTabelaPreco, UMovCarga, URelPedidoVenda, URelProdutoEstoqueValor, URelTabelaPreco,
  UMovDevolucao, URelComissaoNayna, UMovFichaProducao,
  UCadContato, UCadClienteGrupo, URelAcertoEstoque, URelBoletos,
  URelClienteEndereco, URelDevolucao, URelVendasGrupoClientes,
  URelContasPagar, UMovBorderoResiduo, URelBoletosImportados,
  URelClienteResumo, UCadVeiculo, URelFrotaVeiculo,
  UCadPlanoContas, UMovMovimentoCaixa, UCadCaixa, UClassUsuario,
  UMovCargaBalanca, UCadGondola, UCadTerminalPDV, UManComunicaPDV, URelVendaCaixa,
  URelPlanoContas, URelValoresRecebidos, UMovReducaoZ, URelPedidoVendaEtq, UCadRegiao,
  UCadNCMGrupoTrib,  UMovManifestoEletronico, UMovExportacaoTekSystem, URelResumoItens,
  URelItensComprasCliente, UMovInventarioTekSystem, UMovFechamentoCxFin, UMovOrdemProducao, UMovBorderoNegociacao,
  UFrmMovBorderoCobranca, UCadCEST,
  UMovColaboradorOcorrencia, UCadOcorrencia, UMovBorderoBoleto,
  UMovFinanceiroTekSystem, UMovTransfEstoque, UCadFeriado, URelBorderoResiduo,
  UMovMovimentoProduto, UCadSenhaLiberacao, URelComissaoMensalista, UClassAtivacao,
  UManSolicitaLicenca, URelChequeEmitido,
  URelVendasProdutos, URelCupomFiscal, UManGerenciamento, UMovMovimentoConta, URelSintegraResumo,
  UManFastReport, UCadEstado,
  URelFaturamentoPisCofins,
  UManContaExtrato, UCadDevolucaoMotivo, UMovAuditoriaTablet,
  URelClientePositivacao, UManSaldoPlanoContas, URelItensComprados, UBemVindo,
  UMovFolhaPagto, UMovBorderoFolhaPagto, UMovConhecimentoTransporte,
  UMovInventario, URelOrdemProducaoSintetico, UMovDRE, UManEmpresa,
  UClassLicencas, UManPedidoVendaSelItens, UManCorrigirSped, URelSaldoContas, URelSaldoContasDiario, URelClientesProduto, URelImpressaoReciboAvulso, URelResumoMensal, URelComissaoVendedor, URelComissaoSupervisor, URelMalaDireta, UManHistoricoCliente, URelProdutoComposicao, URelMovimentacaoProduto, UMovContaComissao, UManContaComissao,
  UCadCotacao, UCadCostureiro, UMovEtiqueta, UFrmManRecepcaoEtiquetas, URelPedidoCompra, UManRevenda, UManMsgSistema, UCadRevenda, UCadMsgSistema,
  URelPedidoVendaEtqZebra;

procedure TFrmPrincipal.AbrirloginSistema;
var
  vParametroEmpresa: TParametro;
  vMensagem: String;
begin
  FrmLogin := TFrmLogin.Create(Self);
  try
    try
      if (FrmLogin.ShowModal <> mrOk) then
      begin
        Application.Terminate;
      end
      else
      begin
        CarregarParametrosSistema;

        // Se não for Demo e não for usuario de configuração valida Licença
        if not(TGlobal.GetInstance.Demo) and not(TGlobal.GetInstance.UsuarioSistema) then
        begin
           // Se a Empresa Logada não possuir CNPJ/CPF Abre o Cadastro de Empresa para atualizar os dados
          if (TGlobal.GetInstance.EmpCnpj = EmptyStr) then
          begin
            MessageDlg('É necessário atualizar os dados da empresa para utilizar o sistema.', mtInformation, [mbOk], 0);
            try
              vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
              FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vParametroEmpresa);
              if not(FrmManEmpresa.ShowModal = mrOk) then
              begin
                Application.Terminate;
                exit;
              end;
            finally
              FreeAndNil(FrmManEmpresa);
            end;
          end;

          vMensagem := EmptyStr;
          // ValidarLicenca
          // Se passar na validação Grava Serial
//          if (UClassLicencas.ValidarLicenca(vMensagem)) then
//          begin
//            CarregarParametrosSistema();
//            if (vMensagem <> EmptyStr) then
//              MessageDlg(vMensagem, mtInformation, [mbOk], 0);
//          end
//          else
//          begin
//            raise Exception.Create(vMensagem);
//          end;
        end;
        ActionMainMenuBar.ActionClient.Items[Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count)].Visible := TGlobal.GetInstance.UsuarioSistema;
        ConstruirArvore;
        btnFecharArvoreClick(Self);
      end;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk],0);
        Application.Terminate;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;
end;

procedure TFrmPrincipal.AcoesExecute(Action: TBasicAction;
  var Handled: Boolean);
var
  no: TTreeNode;
begin
  no := EncontrarNo(TAction (Action).Caption);
  tvwPrincipal.Select(no, []);
end;

procedure TFrmPrincipal.Action1Execute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conta_Comissao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmMovContaComissao, frmMovContaComissao);
  try
    frmMovContaComissao.ShowModal
  finally
    FreeAndNil(frmMovContaComissao);
  end;
end;

procedure TFrmPrincipal.act_Listagem_Pedidos_ProducaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Listagem_Pedidos_Producao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmManPedidoVendaSelItens, frmManPedidoVendaSelItens);
  try
    frmManPedidoVendaSelItens.ShowModal
  finally
    FreeAndNil(frmManPedidoVendaSelItens);
  end;
end;

procedure TFrmPrincipal.act_Rel_Resumo_ItensExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelResumoItens, FrmRelResumoItens);
  try
    FrmRelResumoItens.ShowModal;
  finally
    FreeAndNil(FrmRelResumoItens);
  end;
end;

procedure TFrmPrincipal.act_Rel_Resumo_MensalExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Resumo_Mensal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (not Assigned(FrmRelResumoMensal)) then
    FrmRelResumoMensal := TFrmRelResumoMensal.Create(nil);

  FrmRelResumoMensal.Show;
  FrmRelResumoMensal.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Rel_Resumo_Ped_CompraExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Resumo_Ped_Compra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (not Assigned(frmRelPedidoCompra)) then
    frmRelPedidoCompra := TfrmRelPedidoCompra.Create(nil);

  frmRelPedidoCompra.Show;
  frmRelPedidoCompra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_AgenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Agencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadAgencia, FrmCadAgencia);
//  try
//    FrmCadAgencia.ShowModal
//  finally
//    FreeAndNil(FrmCadAgencia);
//  end;
  if (not Assigned(FrmCadAgencia)) then
    FrmCadAgencia := TFrmCadAgencia.Create(nil);
  FrmCadAgencia.Show;
  FrmCadAgencia.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_BancoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Banco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadBanco, FrmCadBanco);
//  try
//    FrmCadBanco.ShowModal
//  finally
//    FreeAndNil(FrmCadBanco);
//  end;
  if (not Assigned(FrmCadBanco)) then
    FrmCadBanco := TFrmCadBanco.Create(nil);
  FrmCadBanco.Show;
  FrmCadBanco.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadCaixa, frmCadCaixa);
  try
    frmCadCaixa.ShowModal
  finally
    FreeAndNil(frmCadCaixa);
  end;
end;

procedure TFrmPrincipal.act_Cad_CESTExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_CEST.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCFOP, FrmCadCFOP);
//  try
//    FrmCadCFOP.ShowModal
//  finally
//    FreeAndNil(FrmCadCFOP);
//  end;
  if (not Assigned(FrmCadCEST)) then
    FrmCadCEST := TFrmCadCEST.Create(nil);
  FrmCadCEST.Show;
  FrmCadCEST.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_CFOPExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_CFOP.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCFOP, FrmCadCFOP);
//  try
//    FrmCadCFOP.ShowModal
//  finally
//    FreeAndNil(FrmCadCFOP);
//  end;
  if (not Assigned(FrmCadCFOP)) then
    FrmCadCFOP := TFrmCadCFOP.Create(nil);
  FrmCadCFOP.Show;
  FrmCadCFOP.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_CidadeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cidade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCidade, FrmCadCidade);
//  try
//    FrmCadCidade.ShowModal
//  finally
//    FreeAndNil(FrmCadCidade);
//  end;
  if (not Assigned(FrmCadCidade)) then
    FrmCadCidade := TFrmCadCidade.Create(nil);
  FrmCadCidade.Show;
  FrmCadCidade.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ClassificacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Classificacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCliente, FrmCadCliente);
//  try
//    FrmCadCliente.ShowModal
//  finally
//    FreeAndNil(FrmCadCliente);
//  end;
  if (not Assigned(FrmCadClassificacao)) then
    FrmCadClassificacao := TFrmCadClassificacao.Create(Self);
  FrmCadClassificacao.Show;
  FrmCadClassificacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCliente, FrmCadCliente);
//  try
//    FrmCadCliente.ShowModal
//  finally
//    FreeAndNil(FrmCadCliente);
//  end;
  if (not Assigned(FrmCadCliente)) then
    FrmCadCliente := TFrmCadCliente.Create(Self);
  FrmCadCliente.Show;
  FrmCadCliente.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Cliente_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente_Grupo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadClienteGrupo, frmCadClienteGrupo);
//  try
//    frmCadClienteGrupo.ShowModal
//  finally
//    FreeAndNil(frmCadClienteGrupo);
//  end;
  if (not Assigned(frmCadClienteGrupo)) then
    frmCadClienteGrupo := TfrmCadClienteGrupo.Create(Self);
  frmCadClienteGrupo.Show;
  frmCadClienteGrupo.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ColaboradorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Colaborador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadColaborador, FrmCadColaborador);
//  try
//    FrmCadColaborador.ShowModal
//  finally
//    FreeAndNil(FrmCadColaborador);
//  end;
  if (not Assigned(FrmCadColaborador)) then
    FrmCadColaborador := TFrmCadColaborador.Create(nil);
  FrmCadColaborador.Show;
  FrmCadColaborador.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ComissionadoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Comissionado.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmCadComissionado, FrmCadComissionado);
//  try
//    FrmCadComissionado.ShowModal
//  finally
//    FreeAndNil(FrmCadComissionado);
//  end;
end;

procedure TFrmPrincipal.act_Cad_ContatoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Contato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadContato, FrmCadContato);
  try
    FrmCadContato.ShowModal
  finally
    FreeAndNil(FrmCadContato);
  end;
end;

procedure TFrmPrincipal.act_Cad_Conta_BancariaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Conta_Bancaria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadContaBancaria, FrmCadContaBancaria);
//  try
//    FrmCadContaBancaria.ShowModal
//  finally
//    FreeAndNil(FrmCadContaBancaria);
//  end;
  if (not Assigned(FrmCadContaBancaria)) then
    FrmCadContaBancaria := TFrmCadContaBancaria.Create(nil);
  FrmCadContaBancaria.Show;
  FrmCadContaBancaria.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_CostureiroExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Costureiro.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadCostureiro, frmCadCostureiro);
  try
    frmCadCostureiro.ShowModal
  finally
    FreeAndNil(frmCadCostureiro);
  end;
end;

procedure TFrmPrincipal.act_Cad_CotacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cotacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadCotacao, FrmCadCotacao);
  try
    FrmCadCotacao.ShowModal
  finally
    FreeAndNil(FrmCadCotacao);
  end;
end;

procedure TFrmPrincipal.act_Cad_Devolucao_MotivoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Devolucao_Motivo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadDevolucaoMotivo, frmCadDevolucaoMotivo);
  try
    frmCadDevolucaoMotivo.ShowModal
  finally
    FreeAndNil(frmCadDevolucaoMotivo);
  end;
end;

procedure TFrmPrincipal.act_Cad_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadEmpresa, FrmCadEmpresa);
  try
    FrmCadEmpresa.ShowModal
  finally
    FreeAndNil(FrmCadEmpresa);
  end;
//  if (not Assigned(FrmCadEmpresa)) then
//    FrmCadEmpresa := TFrmCadEmpresa.Create(nil);
//  FrmCadEmpresa.Show;
end;

procedure TFrmPrincipal.act_Cad_EstadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Estado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmCadEstado)) then
    frmCadEstado := TfrmCadEstado.Create(Self);
  frmCadEstado.Show;
  frmCadEstado.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_FamiliaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Familia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadFormaPagto, FrmCadFormaPagto);
//  try
//    FrmCadFormaPagto.ShowModal
//  finally
//    FreeAndNil(FrmCadFormaPagto);
//  end;
  if (not Assigned(FrmCadFamilia)) then
    FrmCadFamilia := TFrmCadFamilia.Create(Self);
  FrmCadFamilia.Show;
  FrmCadFamilia.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_FeriadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Feriado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadFormaPagto, FrmCadFormaPagto);
//  try
//    FrmCadFormaPagto.ShowModal
//  finally
//    FreeAndNil(FrmCadFormaPagto);
//  end;
  if (not Assigned(frmCadFeriado)) then
    frmCadFeriado := TfrmCadFeriado.Create(Self);
  frmCadFeriado.Show;
  frmCadFeriado.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Forma_PagtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Forma_Pagto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadFormaPagto, FrmCadFormaPagto);
//  try
//    FrmCadFormaPagto.ShowModal
//  finally
//    FreeAndNil(FrmCadFormaPagto);
//  end;
  if (not Assigned(FrmCadFormaPagto)) then
    FrmCadFormaPagto := TFrmCadFormaPagto.Create(Self);
  FrmCadFormaPagto.Show;
  FrmCadFormaPagto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_FornecedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Fornecedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadFornecedor, FrmCadFornecedor);
//  try
//    FrmCadFornecedor.ShowModal
//  finally
//    FreeAndNil(FrmCadFornecedor);
//  end;
  if (not Assigned(FrmCadFornecedor)) then
    FrmCadFornecedor := TFrmCadFornecedor.Create(Self);
  FrmCadFornecedor.Show;
  FrmCadFornecedor.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Conf_Importacao_WgestorExecute(Sender: TObject);
begin
  try
    Application.CreateForm(TfrmImportacaoWgestor, frmImportacaoWgestor);
    frmImportacaoWgestor.ShowModal;
  finally
    FreeAndNil(frmImportacaoWgestor);
  end;
end;

procedure TFrmPrincipal.act_Cad_Natureza_OperacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Natureza_Operacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadNaturezaOperacao, FrmCadNaturezaOperacao);
//  try
//    FrmCadNaturezaOperacao.ShowModal
//  finally
//    FreeAndNil(FrmCadNaturezaOperacao);
//  end;
  if (not Assigned(FrmCadNaturezaOperacao)) then
    FrmCadNaturezaOperacao := TFrmCadNaturezaOperacao.Create(Self);
  FrmCadNaturezaOperacao.Show;
  FrmCadNaturezaOperacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_NCMExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_NCM.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadNCM, FrmCadNCM);
//  try
//    FrmCadNCM.ShowModal
//  finally
//    FreeAndNil(FrmCadNCM);
//  end;
  if (not Assigned(FrmCadNCM)) then
    FrmCadNCM := TFrmCadNCM.Create(Self);
  FrmCadNCM.Show;
  FrmCadNCM.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_OcorrenciasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Ocorrencias.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadPlanoContas, FrmCadPlanoContas);
//  try
//    FrmCadPlanoContas.ShowModal
//  finally
//    FreeAndNil(FrmCadPlanoContas);
//  end;
  if (not Assigned(frmCadOcorrencia)) then
    frmCadOcorrencia := TfrmCadOcorrencia.Create(Self);
  frmCadOcorrencia.Show;
  frmCadOcorrencia.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Peca_ClienteExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Peca_Cliente.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmCadPlanoContas, FrmCadPlanoContas);
//  try
//    FrmCadPlanoContas.ShowModal
//  finally
//    FreeAndNil(FrmCadPlanoContas);
//  end;
//  if (not Assigned(FrmCadPecasCliente)) then
//    FrmCadPecasCliente := TFrmCadPecasCliente.Create(Self);
//  FrmCadPecasCliente.Show;
//  FrmCadPecasCliente.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadPlanoContas, FrmCadPlanoContas);
//  try
//    FrmCadPlanoContas.ShowModal
//  finally
//    FreeAndNil(FrmCadPlanoContas);
//  end;
  if (not Assigned(FrmCadPlanoContas)) then
    FrmCadPlanoContas := TFrmCadPlanoContas.Create(Self);
  FrmCadPlanoContas.Show;
  FrmCadPlanoContas.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ProdutoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Produto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadProduto, FrmCadProduto);
//  try
//    FrmCadProduto.ShowModal
//  finally
//    FreeAndNil(FrmCadProduto);
//  end;
  if (not Assigned(FrmCadProduto)) then
    FrmCadProduto := TFrmCadProduto.Create(Self);
  FrmCadProduto.Show;
  FrmCadProduto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Prod_CorExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Cor.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmCadProdCor, FrmCadProdCor);
//  try
//    FrmCadProdCor.ShowModal
//  finally
//    FreeAndNil(FrmCadProdCor);
//  end;
//  if (not Assigned(FrmCadProdCor)) then
//    FrmCadProdCor := TFrmCadProdCor.Create(Self);
//  FrmCadProdCor.Show;
//  FrmCadProdCor.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Prod_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Grupo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadProdGrupo, FrmCadProdGrupo);
//  try
//    FrmCadProdGrupo.ShowModal
//  finally
//    FreeAndNil(FrmCadProdGrupo);
//  end;
  if (not Assigned(FrmCadProdGrupo)) then
    FrmCadProdGrupo := TFrmCadProdGrupo.Create(Self);
  FrmCadProdGrupo.Show;
  FrmCadProdGrupo.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Prod_LigacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Ligacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadProdLigacao, FrmCadProdLigacao);
//  try
//    FrmCadProdLigacao.ShowModal
//  finally
//    FreeAndNil(FrmCadProdLigacao);
//  end;
  if (not Assigned(FrmCadProdLigacao)) then
    FrmCadProdLigacao := TFrmCadProdLigacao.Create(Self);
  FrmCadProdLigacao.Show;
  FrmCadProdLigacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Prod_MarcaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Prod_Marca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadProdMarca, FrmCadProdMarca);
//  try
//    FrmCadProdMarca.ShowModal
//  finally
//    FreeAndNil(FrmCadProdMarca);
//  end;
  if (not Assigned(FrmCadProdMarca)) then
    FrmCadProdMarca := TFrmCadProdMarca.Create(Self);
  FrmCadProdMarca.Show;
  FrmCadProdMarca.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Prod_Sub_GrupoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadProdSubGrupo, FrmCadProdSubGrupo);
//  try
//    FrmCadProdSubGrupo.ShowModal
//  finally
//    FreeAndNil(FrmCadProdSubGrupo);
//  end;
  if (not Assigned(FrmCadProdSubGrupo)) then
    FrmCadProdSubGrupo := TFrmCadProdSubGrupo.Create(Self);
  FrmCadProdSubGrupo.Show;
  FrmCadProdSubGrupo.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_RegiaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Regiao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadRegiao, FrmCadRegiao);
//  try
//    FrmCadRegiao.ShowModal
//  finally
//    FreeAndNil(FrmCadRegiao);
//  end;
  if (not Assigned(FrmCadRegiao)) then
    FrmCadRegiao := TFrmCadRegiao.Create(Self);
  FrmCadRegiao.Show;
  FrmCadRegiao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_RevendaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Revenda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  DMLicencas.fdconTestarConexao.Connected := False;
  DMLicencas.fdconTestarConexao.Connected := True;
  if not(DMLicencas.fdconTestarConexao.Connected) then
    exit;

  Application.CreateForm(TfrmCadRevenda, frmCadRevenda);
  try
    frmCadRevenda.ShowModal
  finally
    FreeAndNil(frmCadRevenda);
  end;
end;

procedure TFrmPrincipal.act_Cad_SeguradoraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Seguradora.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadTabelaPreco, frmCadTabelaPreco);
//  try
//    frmCadTabelaPreco.ShowModal
//  finally
//    FreeAndNil(frmCadTabelaPreco);
//  end;
  if (not Assigned(FrmCadSeguradora)) then
    FrmCadSeguradora := TFrmCadSeguradora.Create(Self);
  FrmCadSeguradora.Show;
  FrmCadSeguradora.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Senha_LiberacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Senha_Liberacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadTabelaPreco, frmCadTabelaPreco);
//  try
//    frmCadTabelaPreco.ShowModal
//  finally
//    FreeAndNil(frmCadTabelaPreco);
//  end;
  if (not Assigned(FrmCadSenhaLiberacao)) then
    FrmCadSenhaLiberacao := TFrmCadSenhaLiberacao.Create(Self);
  FrmCadSenhaLiberacao.Show;
  FrmCadSenhaLiberacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Tabela_PrecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tabela_Preco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadTabelaPreco, frmCadTabelaPreco);
//  try
//    frmCadTabelaPreco.ShowModal
//  finally
//    FreeAndNil(frmCadTabelaPreco);
//  end;
  if (not Assigned(frmCadTabelaPreco)) then
    frmCadTabelaPreco := TfrmCadTabelaPreco.Create(Self);
  frmCadTabelaPreco.Show;
  frmCadTabelaPreco.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_TecnicoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tecnico.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadTecnico, FrmCadTecnico);
//  try
//    FrmCadTecnico.ShowModal
//  finally
//    FreeAndNil(FrmCadTecnico);
//  end;
  if (not Assigned(FrmCadTecnico)) then
    FrmCadTecnico := TFrmCadTecnico.Create(Self);
  FrmCadTecnico.Show;
  FrmCadTecnico.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Terminal_PDVExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Terminal_PDV.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadTerminalPDV, FrmCadTerminalPDV);
  try
    FrmCadTerminalPDV.ShowModal
  finally
    FreeAndNil(FrmCadTerminalPDV);
  end;
end;

procedure TFrmPrincipal.act_Cad_TransportadorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Transportador.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadTransportador, FrmCadTransportador);
//  try
//    FrmCadTransportador.ShowModal
//  finally
//    FreeAndNil(FrmCadTransportador);
//  end;
  if (not Assigned(FrmCadTransportador)) then
    frmCadTransportador := TfrmCadTransportador.Create(Self);
  frmCadTransportador.Show;
  FrmCadTransportador.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Unidade_MedidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Unidade_Medida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadUnidadeMedida, FrmCadUnidadeMedida);
//  try
//    FrmCadUnidadeMedida.ShowModal
//  finally
//    FreeAndNil(FrmCadUnidadeMedida);
//  end;
  if (not Assigned(FrmCadUnidadeMedida)) then
    FrmCadUnidadeMedida := TFrmCadUnidadeMedida.Create(Self);
  FrmCadUnidadeMedida.Show;
  FrmCadUnidadeMedida.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_UsuarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadUsuario, FrmCadUsuario);
//  try
//    FrmCadUsuario.ShowModal
//  finally
//    FreeAndNil(FrmCadUsuario);
//  end;
  if (not Assigned(FrmCadUsuario)) then
    FrmCadUsuario := TFrmCadUsuario.Create(Self);
  FrmCadUsuario.Show;
  FrmCadUsuario.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Usu_PerfilExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadUsuPerfil, FrmCadUsuPerfil);
//  try
//    FrmCadUsuPerfil.ShowModal
//  finally
//    FreeAndNil(FrmCadUsuPerfil);
//  end;
  if (not Assigned(FrmCadUsuPerfil)) then
    FrmCadUsuPerfil := TFrmCadUsuPerfil.Create(Self);
  FrmCadUsuPerfil.Show;
  FrmCadUsuPerfil.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_VeiculoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Veiculo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadVeiculo, FrmCadVeiculo);
//  try
//    FrmCadVeiculo.ShowModal
//  finally
//    FreeAndNil(FrmCadVeiculo);
//  end;
  if (not Assigned(FrmCadVeiculo)) then
    FrmCadVeiculo := TFrmCadVeiculo.Create(Self);
  FrmCadVeiculo.Show;
  FrmCadVeiculo.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_VendedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Vendedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
  if (not Assigned(frmCadVendedor)) then
    frmCadVendedor := TfrmCadVendedor.Create(Self);
  frmCadVendedor.Show;
  frmCadVendedor.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Rel_Comissao_SupervisorExecute(Sender: TObject);
begin
if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Comissao_Supervisor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelComissaoSupervisor, frmRelComissaoSupervisor);
  try
    frmRelComissaoSupervisor.ShowModal;
  finally
    FreeAndNil(frmRelComissaoSupervisor);
  end;
end;

procedure TFrmPrincipal.act_Conf_FormularioExecute(Sender: TObject);
begin
  try
    FrmConfFormulario := TFrmConfFormulario.Create (Self, Acoes);
    FrmConfFormulario.ShowModal;
  finally
    FreeAndNil(FrmConfFormulario);
  end;
end;

procedure TFrmPrincipal.act_ContratoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Contrato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmContratoCompraVenda, frmContratoCompraVenda);
  try
    frmContratoCompraVenda.ShowModal
  finally
    FreeAndNil(frmContratoCompraVenda);
  end;
end;

procedure TFrmPrincipal.act_Corrigir_DadosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Corrigir_Dados.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmManCorrigirSped, frmManCorrigirSped);
  try
    frmManCorrigirSped.ShowModal;
  finally
    FreeAndNil(frmManCorrigirSped);
  end;
end;

procedure TFrmPrincipal.act_Cupons_Forma_PgtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cupons_Forma_Pgto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  if (not Assigned(FrmRelVendasCupomFormaPgto)) then
//    FrmRelVendasCupomFormaPgto := TFrmRelVendasCupomFormaPgto.Create(Self);
//  FrmRelVendasCupomFormaPgto.Show;

end;

procedure TFrmPrincipal.act_Exportacao_Busca_PrecoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Exportacao_Busca_Preco.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
//  if (not Assigned(frmMovExportacaoTekSystem)) then
//    frmMovBuscaPreco := TfrmMovBuscaPreco.Create(Self);
//  frmMovBuscaPreco.Show;
//  frmMovBuscaPreco.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Fast_ReportExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManFastReport, frmManFastReport);
  try
    frmManFastReport.ShowModal
  finally
    FreeAndNil(frmManFastReport);
  end;
end;

procedure TFrmPrincipal.act_Fechamento_PDVExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFechamentoCaixa, FrmMovFechamentoCaixa);
//  try
//    FrmMovFechamentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovFechamentoCaixa);
//  end;
//  if (not Assigned(FrmMovFechamentoCaixa)) then
//    FrmMovFechamentoCaixa := TFrmMovFechamentoCaixa.Create(Self);
//  FrmMovFechamentoCaixa.Show;
//  FrmMovFechamentoCaixa.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Gerar_Arquivo_Tek_SystemExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Arquivo_Tek_System.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
  if (not Assigned(frmMovExportacaoTekSystem)) then
    frmMovExportacaoTekSystem := TfrmMovExportacaoTekSystem.Create(Self);
  frmMovExportacaoTekSystem.Show;
  frmMovExportacaoTekSystem.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Gerar_Financeiro_Tek_SystemExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Financeiro_Tek_System.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
  if (not Assigned(frmMovFinanceiroTekSystem)) then
    frmMovFinanceiroTekSystem := TfrmMovFinanceiroTekSystem.Create(Self);
  frmMovFinanceiroTekSystem.Show;
  frmMovFinanceiroTekSystem.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Gerar_Inventario_Tek_SystemExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Inventario_Tek_System.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmCadVendedor, frmCadVendedor);
//  try
//    frmCadVendedor.ShowModal
//  finally
//    FreeAndNil(frmCadVendedor);
//  end;
  if (not Assigned(frmMovInventarioTekSystem)) then
    frmMovInventarioTekSystem := TfrmMovInventarioTekSystem.Create(Self);
  frmMovInventarioTekSystem.Show;
  frmMovInventarioTekSystem.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Historico_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Historico_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmManHistoricoCliente, frmManHistoricoCliente);
  frmManHistoricoCliente.Show;
end;

procedure TFrmPrincipal.act_Rel_Tabela_PrecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Tabela_Preco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelTabelaPreco, frmRelTabelaPreco);
  try
    frmRelTabelaPreco.ShowModal
  finally
    FreeAndNil(frmRelTabelaPreco);
  end;
end;

procedure TFrmPrincipal.act_Rel_Valores_RecebidosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Valores_Recebidos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelValoresRecebidos, FrmRelValoresRecebidos);
  try
    FrmRelValoresRecebidos.ShowModal;
  finally
    FreeAndNil(FrmRelValoresRecebidos);
  end;
end;

procedure TFrmPrincipal.act_Rel_Venda_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Venda_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelVendaCaixa, FrmRelVendaCaixa);
  try
    FrmRelVendaCaixa.ShowModal
  finally
    FreeAndNil(FrmRelVendaCaixa);
  end;
end;

procedure TFrmPrincipal.act_Rel_Venda_Grupo_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Venda_Grupo_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelVendasGrupoClientes, FrmRelVendasGrupoClientes);
  try
    FrmRelVendasGrupoClientes.ShowModal
  finally
    FreeAndNil(FrmRelVendasGrupoClientes);
  end;
end;

procedure TFrmPrincipal.act_Cad_GondolaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Gondola.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadGondola, FrmCadGondola);
//  try
//    FrmCadGondola.ShowModal
//  finally
//    FreeAndNil(FrmCadGondola);
//  end;
  if (not Assigned(FrmCadGondola)) then
    FrmCadGondola := TFrmCadGondola.Create(Self);
  FrmCadGondola.Show;
  FrmCadGondola.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_GradeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Grade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Cad_Grupo_TributosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Grupo_Tributos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Cad_LicencasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Licencas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  DMLicencas.fdconTestarConexao.Connected := False;
  DMLicencas.fdconTestarConexao.Connected := True;
  if not(DMLicencas.fdconTestarConexao.Connected) then
    exit;

  Application.CreateForm(TFrmCadLicencas, FrmCadLicencas);
  try
    FrmCadLicencas.ShowModal
  finally
    FreeAndNil(FrmCadLicencas);
  end;
//  if (not Assigned(FrmCadLicencas)) then
//    FrmCadLicencas := TFrmCadLicencas.Create(Self);
//  FrmCadLicencas.Show;
//  FrmCadLicencas.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Msg_SistemaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Licencas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  DMLicencas.fdconTestarConexao.Connected := False;
  DMLicencas.fdconTestarConexao.Connected := True;
  if not(DMLicencas.fdconTestarConexao.Connected) then
    exit;

  Application.CreateForm(TfrmCadMsgSistema, frmCadMsgSistema);
  try
    frmCadMsgSistema.ShowModal
  finally
    FreeAndNil(frmCadMsgSistema);
  end;
end;

procedure TFrmPrincipal.act_Mala_DiretaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mala_Direta.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelMalaDireta, frmRelMalaDireta);
  try
    frmRelMalaDireta.ShowModal
  finally
    FreeAndNil(frmRelMalaDireta);
  end;
end;

procedure TFrmPrincipal.act_Manifesto_eletronico_mdfeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Manifesto_eletronico_mdfe.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBoleto, FrmMovBoleto);
//  try
//    FrmMovBoleto.ShowModal
//  finally
//    FreeAndNil(FrmMovBoleto);
//  end;
  if (not Assigned(frmMovManifestoEletronico)) then
    frmMovManifestoEletronico := TfrmMovManifestoEletronico.Create(Self);
  frmMovManifestoEletronico.Show;
  frmMovManifestoEletronico.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Man_Recepcao_EtiquetasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Man_Recepcao_Etiquetas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
    Application.CreateForm(TFrmManRecepcaoEtiquetas, FrmManRecepcaoEtiquetas);
  try
    FrmManRecepcaoEtiquetas.ShowModal
  finally
    FreeAndNil(FrmManRecepcaoEtiquetas);
  end;
end;

procedure TFrmPrincipal.act_Mov_Acerto_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Acerto_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovAcertoEstoque, FrmMovAcertoEstoque);
//  try
//    FrmMovAcertoEstoque.ShowModal
//  finally
//    FreeAndNil(FrmMovAcertoEstoque);
//  end;
  if (not Assigned(FrmMovAcertoEstoque)) then
    FrmMovAcertoEstoque := TFrmMovAcertoEstoque.Create(Self);
  FrmMovAcertoEstoque.Show;
  FrmMovAcertoEstoque.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_AuditoriaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Auditoria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmMovAuditoria, FrmMovAuditoria);
  try
    FrmMovAuditoria.ShowModal
  finally
    FreeAndNil(FrmMovAuditoria);
  end;
end;

procedure TFrmPrincipal.act_Mov_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comp_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmMovBoleto, FrmMovBoleto);
  try
    FrmMovBoleto.ShowModal
  finally
    FreeAndNil(FrmMovBoleto);
  end;
//  if (not Assigned(FrmMovBoleto)) then
//    FrmMovBoleto := TFrmMovBoleto.Create(Self);
//  FrmMovBoleto.Show;
//  FrmMovBoleto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_ResiduoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Residuo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoResiduo, FrmMovBorderoResiduo);
//  try
//    FrmMovBorderoResiduo.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoResiduo);
//  end;
  if (not Assigned(FrmMovBorderoResiduo)) then
    FrmMovBorderoResiduo := TFrmMovBorderoResiduo.Create(Self);
  FrmMovBorderoResiduo.Show;
  FrmMovBorderoResiduo.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Boleto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Bordero_CobrancaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Cobranca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Bordero_comissaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comissao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoCompensarCartao, FrmMovBorderoCompensarCartao);
//  try
//    FrmMovBorderoCompensarCartao.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoCompensarCartao);
//  end;
  if (not Assigned(FrmMovBorderoComissao)) then
    FrmMovBorderoComissao := TFrmMovBorderoComissao.Create(Self);
  FrmMovBorderoComissao.Show;
  FrmMovBorderoComissao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comp_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoCompensarCartao, FrmMovBorderoCompensarCartao);
//  try
//    FrmMovBorderoCompensarCartao.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoCompensarCartao);
//  end;
  if (not Assigned(FrmMovBorderoCompensarCartao)) then
    FrmMovBorderoCompensarCartao := TFrmMovBorderoCompensarCartao.Create(Self);
  FrmMovBorderoCompensarCartao.Show;
  FrmMovBorderoCompensarCartao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_DepositoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Deposito.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoDeposito, FrmMovBorderoDeposito);
//  try
//    FrmMovBorderoDeposito.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoDeposito);
//  end;
  if (not Assigned(FrmMovBorderoDeposito)) then
    FrmMovBorderoDeposito := TFrmMovBorderoDeposito.Create(Self);
  FrmMovBorderoDeposito.Show;
  FrmMovBorderoDeposito.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_Folha_PagtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Folha_Pagto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Negociacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoPagamento, FrmMovBorderoPagamento);
//  try
//    FrmMovBorderoPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoPagamento);
//  end;
  if (not Assigned(frmMovBorderoNegociacao)) then
    frmMovBorderoNegociacao := TfrmMovBorderoNegociacao.Create(Self);
  frmMovBorderoNegociacao.Show;
  frmMovBorderoNegociacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoPagamento, FrmMovBorderoPagamento);
//  try
//    FrmMovBorderoPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoPagamento);
//  end;
  if (not Assigned(FrmMovBorderoPagamento)) then
    FrmMovBorderoPagamento := TFrmMovBorderoPagamento.Create(Self);
  FrmMovBorderoPagamento.Show;
  FrmMovBorderoPagamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoRecebimento, FrmMovBorderoRecebimento);
//  try
//    FrmMovBorderoRecebimento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoRecebimento);
//  end;
  if (not Assigned(FrmMovBorderoRecebimento)) then
    FrmMovBorderoRecebimento := TFrmMovBorderoRecebimento.Create(Self);
  FrmMovBorderoRecebimento.Show;
  FrmMovBorderoRecebimento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_CargaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Carga.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCarga, FrmMovCarga);
//  try
//    FrmMovCarga.ShowModal
//  finally
//    FreeAndNil(FrmMovCarga);
//  end;
  if (not Assigned(FrmMovCarga)) then
    FrmMovCarga := TFrmMovCarga.Create(Self);
  FrmMovCarga.Show;
  FrmMovCarga.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cheque_EmitidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Emitido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovChequeEmitido, FrmMovChequeEmitido);
//  try
//    FrmMovChequeEmitido.ShowModal
//  finally
//    FreeAndNil(FrmMovChequeEmitido);
//  end;
  if (not Assigned(FrmMovChequeEmitido)) then
    FrmMovChequeEmitido := TFrmMovChequeEmitido.Create(Self);
  FrmMovChequeEmitido.Show;
  FrmMovChequeEmitido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cheque_RecebidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovChequeRecebido, FrmMovChequeRecebido);
//  try
//    FrmMovChequeRecebido.ShowModal
//  finally
//    FreeAndNil(FrmMovChequeRecebido);
//  end;
  if (not Assigned(FrmMovChequeRecebido)) then
    FrmMovChequeRecebido := TFrmMovChequeRecebido.Create(Self);
  FrmMovChequeRecebido.Show;
  FrmMovChequeRecebido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Colaborador_OcorrenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Colaborador_Ocorrencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Conhecimento_TransporteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conhecimento_Transporte.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  if (not Assigned(FrmMovConhecimentoTransporte)) then
    FrmMovConhecimentoTransporte := TFrmMovConhecimentoTransporte.Create(Self);
  FrmMovConhecimentoTransporte.Show;
  FrmMovConhecimentoTransporte.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Conta_ComissaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conta_Comissao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmMovContaComissao)) then
    frmMovContaComissao := TfrmMovContaComissao.Create(Self);
  frmMovContaComissao.Show;
  frmMovContaComissao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Conta_ExtratoExecute(Sender: TObject);
var
  vAbertura: TParametro;
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conta_Extrato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  try
    vAbertura.pInteger01 := 0;
    vAbertura.pData01 := getDate;
    vAbertura.pData02 := getDate;
    FrmManContaExtrato := TFrmManContaExtrato.Create(Self, EmptyStr, vAbertura);
    FrmManContaExtrato.ShowModal;
  finally
    FrmManContaExtrato.Release;
  end;
//  if (not Assigned(FrmManContaExtrato)) then
//    FrmManContaExtrato := TFrmManContaExtrato.Create(Self);
//  FrmManContaExtrato.Show;
//  FrmManContaExtrato.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cupom_FiscalExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cupom_Fiscal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  if (not Assigned(FrmMovCupomFiscal)) then
    FrmMovCupomFiscal := TFrmMovCupomFiscal.Create(Self);
  FrmMovCupomFiscal.Show;
  FrmMovCupomFiscal.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_DevolucaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Devolucao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmMovDevolucao, frmMovDevolucao);
//  try
//    frmMovDevolucao.ShowModal
//  finally
//    FreeAndNil(frmMovDevolucao);
//  end;
  if (not Assigned(frmMovDevolucao)) then
    frmMovDevolucao := TfrmMovDevolucao.Create(Self);
  frmMovDevolucao.Show;
  frmMovDevolucao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_DREExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_DRE.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovDRE)) then
    FrmMovDRE := TFrmMovDRE.Create(Self);
  FrmMovDRE.Show;
  FrmMovDRE.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Etq_CostureiroExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Etq_Costureiro.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
    Application.CreateForm(TFrmMovEtiqueta, FrmMovEtiqueta);
  try
    FrmMovEtiqueta.ShowModal
  finally
    FreeAndNil(FrmMovEtiqueta);
  end;
end;

procedure TFrmPrincipal.act_Mov_FCIExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_FCI.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Cx_Fin.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Ficha_ProducaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ficha_Producao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Folha_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Folha_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Gerar_InventarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Gerar_Inventario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmMovInventario)) then
    frmMovInventario := TfrmMovInventario.Create(Self);
  frmMovInventario.Show;
  frmMovInventario.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Manifestacao_DestinatarioExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Manifestacao_Destinatario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManManifestacaoDestinatario, FrmManManifestacaoDestinatario);
  try
    FrmManManifestacaoDestinatario.ShowModal
  finally
    FreeAndNil(FrmManManifestacaoDestinatario);
  end;
//  if (not Assigned(FrmManManifestacaoDestinatario)) then
//    FrmManManifestacaoDestinatario := TFrmManManifestacaoDestinatario.Create(Self);
//  FrmManManifestacaoDestinatario.Show;
end;

procedure TFrmPrincipal.act_Mov_Movimentacao_ProdutosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimentacao_Produtos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Movimento_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovMovimentoCaixa, FrmMovMovimentoCaixa);
//  try
//    FrmMovMovimentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovMovimentoCaixa);
//  end;
  if (not Assigned(FrmMovMovimentoCaixa)) then
    FrmMovMovimentoCaixa := TFrmMovMovimentoCaixa.Create(Self);
  FrmMovMovimentoCaixa.Show;
  FrmMovMovimentoCaixa.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Movimento_ContaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Conta.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovMovimentoCaixa, FrmMovMovimentoCaixa);
//  try
//    FrmMovMovimentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovMovimentoCaixa);
//  end;
  if (not Assigned(FrmMovMovimentoConta)) then
    FrmMovMovimentoConta := TFrmMovMovimentoConta.Create(Self);
  FrmMovMovimentoConta.Show;
  FrmMovMovimentoConta.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Movimento_Conta_RealizadoExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Conta_Realizado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovReducaoZ, FrmMovReducaoZ);
//  try
//    FrmMovReducaoZ.ShowModal
//  finally
//    FreeAndNil(FrmMovReducaoZ);
//  end;
  if (not Assigned(FrmMovMovimentoContaRealizado)) then
    FrmMovMovimentoContaRealizado := TFrmMovMovimentoContaRealizado.Create(Self);
  FrmMovMovimentoContaRealizado.Show;
  FrmMovMovimentoContaRealizado.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Reducao_ZExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Reducao_Z.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovReducaoZ, FrmMovReducaoZ);
//  try
//    FrmMovReducaoZ.ShowModal
//  finally
//    FreeAndNil(FrmMovReducaoZ);
//  end;
  if (not Assigned(FrmMovReducaoZ)) then
    FrmMovReducaoZ := TFrmMovReducaoZ.Create(Self);
  FrmMovReducaoZ.Show;
  FrmMovReducaoZ.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Nota_Fiscal_EmitidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Emitida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovNotaFiscalEmitida)) then
    FrmMovNotaFiscalEmitida := TFrmMovNotaFiscalEmitida.Create(Self);
  FrmMovNotaFiscalEmitida.Show;
  FrmMovNotaFiscalEmitida.WindowState := wsNormal;
//  Application.CreateForm(TFrmMovNotaFiscalEmitida, FrmMovNotaFiscalEmitida);
//  try
//    FrmMovNotaFiscalEmitida.ShowModal
//  finally
//    FreeAndNil(FrmMovNotaFiscalEmitida);
//  end;
end;

procedure TFrmPrincipal.act_Mov_Nota_Fiscal_InutilizadaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Inutilizada.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManNotaFiscalInutilizada, FrmManNotaFiscalInutilizada);
  try
    FrmManNotaFiscalInutilizada.ShowModal
  finally
    FreeAndNil(FrmManNotaFiscalInutilizada);
  end;
end;

procedure TFrmPrincipal.act_Mov_Nota_Fiscal_RecebidaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Recebida.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovNotaFiscalRecebida, FrmMovNotaFiscalRecebida);
//  try
//    FrmMovNotaFiscalRecebida.ShowModal
//  finally
//    FreeAndNil(FrmMovNotaFiscalRecebida);
//  end;
  if (not Assigned(FrmMovNotaFiscalRecebida)) then
    FrmMovNotaFiscalRecebida := TFrmMovNotaFiscalRecebida.Create(Self);
  FrmMovNotaFiscalRecebida.Show;
  FrmMovNotaFiscalRecebida.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_OrcamentoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Orcamento.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
////  Application.CreateForm(TFrmMovOrcamento, FrmMovOrcamento);
////  try
////    FrmMovOrcamento.ShowModal
////  finally
////    FreeAndNil(FrmMovOrcamento);
////  end;
//  if (not Assigned(FrmMovOrcamento)) then
//    FrmMovOrcamento := TFrmMovOrcamento.Create(Self);
//  FrmMovOrcamento.Show;
//  FrmMovOrcamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Ordem_ProducaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ordem_Producao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovOrdemServico, FrmMovOrdemServico);
//  try
//    FrmMovOrdemServico.ShowModal
//  finally
//    FreeAndNil(FrmMovOrdemServico);
//  end;
  if (not Assigned(FrmMovOrdemProducao)) then
    FrmMovOrdemProducao := TFrmMovOrdemProducao.Create(Self);
  FrmMovOrdemProducao.Show;
  FrmMovOrdemProducao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Ordem_ServicoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Ordem_Servico.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmMovOrdemServico, FrmMovOrdemServico);
//  try
//    FrmMovOrdemServico.ShowModal
//  finally
//    FreeAndNil(FrmMovOrdemServico);
//  end;
//  if (not Assigned(FrmMovOrdemServico)) then
//    FrmMovOrdemServico := TFrmMovOrdemServico.Create(Self);
//  FrmMovOrdemServico.Show;
//  FrmMovOrdemServico.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPagamento, FrmMovPagamento);
//  try
//    FrmMovPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovPagamento);
//  end;
  if (not Assigned(FrmMovPagamento)) then
    FrmMovPagamento := TFrmMovPagamento.Create(Self);
  FrmMovPagamento.Show;
  FrmMovPagamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Pedido_CompraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pedido_Compra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPedidoCompra, FrmMovPedidoCompra);
//  try
//    FrmMovPedidoCompra.ShowModal
//  finally
//    FreeAndNil(FrmMovPedidoCompra);
//  end;
  if (not Assigned(FrmMovPedidoCompra)) then
    FrmMovPedidoCompra := TFrmMovPedidoCompra.Create(Self);
  FrmMovPedidoCompra.Show;
  FrmMovPedidoCompra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Pedido_VendaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pedido_Venda.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPedidoVenda, FrmMovPedidoVenda);
//  try
//    FrmMovPedidoVenda.ShowModal
//  finally
//    FreeAndNil(FrmMovPedidoVenda);
//  end;
  if (not Assigned(FrmMovPedidoVenda)) then
    FrmMovPedidoVenda := TFrmMovPedidoVenda.Create(Self);
  FrmMovPedidoVenda.Show;
  FrmMovPedidoVenda.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Mov_Plano_Contas_RealizadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Plano_Contas_Realizado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPedidoVenda, FrmMovPedidoVenda);
//  try
//    FrmMovPedidoVenda.ShowModal
//  finally
//    FreeAndNil(FrmMovPedidoVenda);
//  end;
  if (not Assigned(FrmManSaldoPlanoContasRealizado)) then
    Application.CreateForm(TFrmManSaldoPlanoContasRealizado, FrmManSaldoPlanoContasRealizado);
  FrmManSaldoPlanoContasRealizado.Show;
  FrmManSaldoPlanoContasRealizado.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Carga_BalancaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Carga_Balanca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCargaBalanca, FrmMovCargaBalanca);
//  try
//    FrmMovCargaBalanca.ShowModal
//  finally
//    FreeAndNil(FrmMovCargaBalanca);
//  end;
  if (not Assigned(FrmMovCargaBalanca)) then
    FrmMovCargaBalanca := TFrmMovCargaBalanca.Create(Self);
  FrmMovCargaBalanca.Show;
  FrmMovCargaBalanca.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_RCPEExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_RCPE.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovRecebimento, FrmMovRecebimento);
//  try
//    FrmMovRecebimento.ShowModal
//  finally
//    FreeAndNil(FrmMovRecebimento);
//  end;
  if (not Assigned(FrmMovRCPE)) then
    FrmMovRCPE := TFrmMovRCPE.Create(Self);
  FrmMovRCPE.Show;
  FrmMovRCPE.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovRecebimento, FrmMovRecebimento);
//  try
//    FrmMovRecebimento.ShowModal
//  finally
//    FreeAndNil(FrmMovRecebimento);
//  end;
  if (not Assigned(FrmMovRecebimento)) then
    FrmMovRecebimento := TFrmMovRecebimento.Create(Self);
  FrmMovRecebimento.Show;
  FrmMovRecebimento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Recepcao_CompraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recepcao_Compra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovRecepcaoCompra, FrmMovRecepcaoCompra);
//  try
//    FrmMovRecepcaoCompra.ShowModal
//  finally
//    FreeAndNil(FrmMovRecepcaoCompra);
//  end;
  if (not Assigned(FrmMovRecepcaoCompra)) then
    FrmMovRecepcaoCompra := TFrmMovRecepcaoCompra.Create(Self);
  FrmMovRecepcaoCompra.Show;
  FrmMovRecepcaoCompra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Recepcao_PedidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recepcao_Pedido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovRecepcaoPedido, FrmMovRecepcaoPedido);
//  try
//    FrmMovRecepcaoPedido.ShowModal
//  finally
//    FreeAndNil(FrmMovRecepcaoPedido);
//  end;
  if (not Assigned(FrmMovRecepcaoPedido)) then
    FrmMovRecepcaoPedido := TFrmMovRecepcaoPedido.Create(Self);
  FrmMovRecepcaoPedido.Show;
  FrmMovRecepcaoPedido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Recepcao_Pedido_CompraExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recepcao_Pedido_Compra.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmMovRecepcaoPedidoCompra, FrmMovRecepcaoPedidoCompra);
//  try
//    FrmMovRecepcaoPedidoCompra.ShowModal
//  finally
//    FreeAndNil(FrmMovRecepcaoPedidoCompra);
//  end;
//  if (not Assigned(FrmMovRecepcaoPedidoCompra)) then
//    FrmMovRecepcaoPedidoCompra := TFrmMovRecepcaoPedidoCompra.Create(Self);
//  FrmMovRecepcaoPedidoCompra.Show;
//  FrmMovRecepcaoPedidoCompra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_SintegraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sintegra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovSintegra, FrmMovSintegra);
//  try
//    FrmMovSintegra.ShowModal
//  finally
//    FreeAndNil(FrmMovSintegra);
//  end;
  if (not Assigned(FrmMovSintegra)) then
    FrmMovSintegra := TFrmMovSintegra.Create(Self);
  FrmMovSintegra.Show;
  FrmMovSintegra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Sped_FiscalExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sped_Fiscal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovSpedFiscal, FrmMovSpedFiscal);
//  try
//    FrmMovSpedFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovSpedFiscal);
//  end;
  if (not Assigned(FrmMovSpedFiscal)) then
    FrmMovSpedFiscal := TFrmMovSpedFiscal.Create(Self);
  FrmMovSpedFiscal.Show;
  FrmMovSpedFiscal.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Sped_Pis_CofinsExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sped_Pis_Cofins.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovSpedPisCofins, FrmMovSpedPisCofins);
//  try
//    FrmMovSpedPisCofins.ShowModal
//  finally
//    FreeAndNil(FrmMovSpedPisCofins);
//  end;
  if (not Assigned(FrmMovSpedPisCofins)) then
    FrmMovSpedPisCofins := TFrmMovSpedPisCofins.Create(Self);
  FrmMovSpedPisCofins.Show;
  FrmMovSpedPisCofins.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Transf_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Transf_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovSpedPisCofins, FrmMovSpedPisCofins);
//  try
//    FrmMovSpedPisCofins.ShowModal
//  finally
//    FreeAndNil(FrmMovSpedPisCofins);
//  end;
  if (not Assigned(FrmMovTransfEstoque)) then
    FrmMovTransfEstoque := TFrmMovTransfEstoque.Create(Self);
  FrmMovTransfEstoque.Show;
  FrmMovTransfEstoque.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Nota_Fiscal_Serie_DExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Nota_Fiscal_Serie_D.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  if (not Assigned(frmMovNotaSerieD)) then
//    frmMovNotaSerieD := TfrmMovNotaSerieD.Create(Self);
//  frmMovNotaSerieD.Show;
//  frmMovNotaSerieD.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Recibo_AvulsoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Recibo_Avulso.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelImpressaoReciboAvulso, frmRelImpressaoReciboAvulso);
  try
    frmRelImpressaoReciboAvulso.ShowModal;
  finally
    FreeAndNil(frmRelImpressaoReciboAvulso);
  end;
end;

procedure TFrmPrincipal.act_Rel_Acerto_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Acerto_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelAcertoEstoque, frmRelAcertoEstoque);
  try
    frmRelAcertoEstoque.ShowModal;
  finally
    FreeAndNil(frmRelAcertoEstoque);
  end;
end;

procedure TFrmPrincipal.act_Rel_BoletosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Boletos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelBoletos, frmRelBoletos);
  try
    frmRelBoletos.ShowModal;
  finally
    FreeAndNil(frmRelBoletos);
  end;
end;

procedure TFrmPrincipal.act_Rel_Boleto_ImportadosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Boleto_Importados.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelBoletosImportados, FrmRelBoletosImportados);
  try
    FrmRelBoletosImportados.ShowModal;
  finally
    FreeAndNil(FrmRelBoletosImportados);
  end;
end;

procedure TFrmPrincipal.act_Rel_Cheque_EmitidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Cheque_Emitido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelChequeEmitido, frmRelChequeEmitido);
  try
    frmRelChequeEmitido.ShowModal;
  finally
    FreeAndNil(frmRelChequeEmitido);
  end;
end;

procedure TFrmPrincipal.act_Rel_Cheque_RecebidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Cheque_Recebido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelChequeRecebido, FrmRelChequeRecebido);
  try
    FrmRelChequeRecebido.ShowModal;
  finally
    FreeAndNil(FrmRelChequeRecebido);
  end;
end;

procedure TFrmPrincipal.act_Rel_Cliente_EnderecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Cliente_Endereco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelClienteEndereco, frmRelClienteEndereco);
  try
    frmRelClienteEndereco.ShowModal;
  finally
    FreeAndNil(frmRelClienteEndereco);
  end;
end;

procedure TFrmPrincipal.act_Rel_cliente_produtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_cliente_produto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelClientesProduto, frmRelClientesProduto);
  try
    frmRelClientesProduto.ShowModal
  finally
    FreeAndNil(frmRelClientesProduto);
  end;
end;

procedure TFrmPrincipal.act_Rel_Cliente_ResumoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Cliente_Resumo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelClienteResumo, frmRelClienteResumo);
  try
    frmRelClienteResumo.ShowModal
  finally
    FreeAndNil(frmRelClienteResumo);
  end;
end;

procedure TFrmPrincipal.act_Rel_Comissao_TecnicoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Comissao_Tecnico.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelComissaoTecnico, FrmRelComissaoTecnico);
  try
    FrmRelComissaoTecnico.ShowModal;
  finally
    FreeAndNil(FrmRelComissaoTecnico);
  end;
end;

procedure TFrmPrincipal.act_Rel_Comissao_VendedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Comissao_Vendedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelComissaoVendedor, frmRelComissaoVendedor);
  try
    frmRelComissaoVendedor.ShowModal
  finally
    FreeAndNil(frmRelComissaoVendedor);
  end;
end;

procedure TFrmPrincipal.act_Rel_Comissao_NaynaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Comissao_Nayna.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelComissaoNayna, frmRelComissaoNayna);
  try
    frmRelComissaoNayna.ShowModal
  finally
    FreeAndNil(frmRelComissaoNayna);
  end;
end;

procedure TFrmPrincipal.act_Rel_Contas_PagarExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Pagar.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelContasPagar, frmRelContasPagar);
  try
    frmRelContasPagar.ShowModal
  finally
    FreeAndNil(frmRelContasPagar);
  end;
end;

procedure TFrmPrincipal.act_Rel_Contas_ReceberExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Receber.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelContasReceber, FrmRelContasReceber);
  try
    FrmRelContasReceber.ShowModal
  finally
    FreeAndNil(FrmRelContasReceber);
  end;
end;

procedure TFrmPrincipal.act_Rel_Cupom_FiscalExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Cupom_Fiscal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelCupomFiscal, frmRelCupomFiscal);
  try
    frmRelCupomFiscal.ShowModal;
  finally
    FreeAndNil(frmRelCupomFiscal);
  end;
end;

procedure TFrmPrincipal.act_Rel_DevolucaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Devolucao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelDevolucao, frmRelDevolucao);
  try
    frmRelDevolucao.ShowModal;
  finally
    FreeAndNil(frmRelDevolucao);
  end;
end;

procedure TFrmPrincipal.act_Rel_EstoqueExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmRelProdutoEstoque, frmRelProdutoEstoque);
  try
    frmRelProdutoEstoque.ShowModal;
  finally
    FreeAndNil(frmRelProdutoEstoque);
  end;
end;

procedure TFrmPrincipal.act_Rel_Faturamento_CFOP_CSTExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Faturamento_CFOP_CST.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelFaturamentoCFOPCST, FrmRelFaturamentoCFOPCST);
  try
    FrmRelFaturamentoCFOPCST.ShowModal
  finally
    FreeAndNil(FrmRelFaturamentoCFOPCST);
  end;
end;

procedure TFrmPrincipal.act_Rel_Faturamento_Pis_CofinsExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Faturamento_Pis_Cofins.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelFaturamentoPisCofins, frmRelFaturamentoPisCofins);
  try
    frmRelFaturamentoPisCofins.ShowModal
  finally
    FreeAndNil(frmRelFaturamentoPisCofins);
  end;
end;

procedure TFrmPrincipal.act_Rel_Fechamento_CaixaExecute(Sender: TObject);
begin
//  Application.CreateForm(TFrmRelFechamentoCaixa, FrmRelFechamentoCaixa);
//  try
//    FrmRelFechamentoCaixa.ShowModal;
//  finally
//    FreeAndNil(FrmRelFechamentoCaixa);
//  end;
end;

procedure TFrmPrincipal.act_Rel_Frota_VeiculoExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelVeiculo, FrmRelVeiculo);
  try
    FrmRelVeiculo.ShowModal;
  finally
    FreeAndNil(FrmRelVeiculo);
  end;
end;

procedure TFrmPrincipal.act_Rel_Geolocalizacao_PedidosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Geolocalizacao_Pedidos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelGeolocalizacaoPedido, FrmRelGeolocalizacaoPedido);
  try
    FrmRelGeolocalizacaoPedido.ShowModal
  finally
    FreeAndNil(FrmRelGeolocalizacaoPedido);
  end;
end;

procedure TFrmPrincipal.act_Rel_Itens_Compras_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Itens_Compras_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelItensComprasCliente, FrmRelItensComprasCliente);
  try
    FrmRelItensComprasCliente.ShowModal
  finally
    FreeAndNil(FrmRelItensComprasCliente);
  end;
end;

procedure TFrmPrincipal.act_Rel_Movimentacao_ProdutoExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Movimentacao_Produto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (not Assigned(frmRelMovimentacaoProduto)) then
    frmRelMovimentacaoProduto := TfrmRelMovimentacaoProduto.Create(nil);

  frmRelMovimentacaoProduto.Show;
  frmRelMovimentacaoProduto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Rel_Nota_FiscalExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelNotaFiscal, FrmRelNotaFiscal);
  try
    FrmRelNotaFiscal.ShowModal;
  finally
    FreeAndNil(FrmRelNotaFiscal);
  end;
end;

procedure TFrmPrincipal.act_Rel_Ordem_ProducaoExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmRelOrdemProducaoSintetico, frmRelOrdemProducaoSintetico);
  try
    frmRelOrdemProducaoSintetico.ShowModal;
  finally
    FreeAndNil(frmRelOrdemProducaoSintetico);
  end;
end;

procedure TFrmPrincipal.act_Rel_OSExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_OS.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TfrmRelOS, frmRelOS);
//  try
//    frmRelOS.ShowModal
//  finally
//    FreeAndNil(frmRelOS);
//  end;

end;

procedure TFrmPrincipal.act_Rel_Pedido_Venda_EtqExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelPedidoVendaEtq, FrmRelPedidoVendaEtq);
  try
    FrmRelPedidoVendaEtq.ShowModal;
  finally
    FreeAndNil(FrmRelPedidoVendaEtq);
  end;
end;

procedure TFrmPrincipal.act_Rel_Pedido_Venda_EtqZebraExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelPedidoVendaEtqZebra, FrmRelPedidoVendaEtqZebra);
  try
    FrmRelPedidoVendaEtqZebra.ShowModal;
  finally
    FreeAndNil(FrmRelPedidoVendaEtqZebra);
  end;
end;

procedure TFrmPrincipal.act_Rel_Ped_VendaExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelPedidoVenda, FrmRelPedidoVenda);
  try
    FrmRelPedidoVenda.ShowModal;
  finally
    FreeAndNil(FrmRelPedidoVenda);
  end;
end;

procedure TFrmPrincipal.act_Rel_Plano_ContasExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelPlanoContas, FrmRelPlanoContas);
  try
    FrmRelPlanoContas.ShowModal;
  finally
    FreeAndNil(FrmRelPlanoContas);
  end;
end;

procedure TFrmPrincipal.act_Rel_Positivacao_ClientesExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmRelClientePositivacao, frmRelClientePositivacao);
  try
    frmRelClientePositivacao.ShowModal;
  finally
    FreeAndNil(frmRelClientePositivacao);
  end;
end;

procedure TFrmPrincipal.act_Rel_Produtos_CompradosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Produtos_Comprados.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelItensComprados, FrmRelItensComprados);
  try
    FrmRelItensComprados.ShowModal
  finally
    FreeAndNil(FrmRelItensComprados);
  end;
end;

procedure TFrmPrincipal.act_Rel_Produtos_VendidosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Produtos_Vendidos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelVendasProdutos, frmRelVendasProdutos);
  try
    frmRelVendasProdutos.ShowModal
  finally
    FreeAndNil(frmRelVendasProdutos);
  end;
end;

procedure TFrmPrincipal.act_Rel_Produto_EstoqueExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelProdutoEstoqueValor, FrmRelProdutoEstoqueValor);
  try
    FrmRelProdutoEstoqueValor.ShowModal;
  finally
    FreeAndNil(FrmRelProdutoEstoqueValor);
  end;
end;

procedure TFrmPrincipal.act_Rel_Prod_ComposicaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Prod_Composicao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelProdutoComposicao, frmRelProdutoComposicao);
  try
    frmRelProdutoComposicao.ShowModal
  finally
    FreeAndNil(frmRelProdutoComposicao);
  end;
end;

procedure TFrmPrincipal.act_Rel_Residuo_RcbtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Residuo_Rcbto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelBorderoResiduo, frmRelBorderoResiduo);
  try
    frmRelBorderoResiduo.ShowModal
  finally
    FreeAndNil(frmRelBorderoResiduo);
  end;
end;

procedure TFrmPrincipal.act_Rel_Resumo_SintegraExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmRelSintegraResumo, frmRelSintegraResumo);
  try
    frmRelSintegraResumo.ShowModal;
  finally
    FreeAndNil(frmRelSintegraResumo);
  end;
end;

procedure TFrmPrincipal.act_Rel_Saldo_ContasExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Saldo_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelSaldoContas, frmRelSaldoContas);
  try
    frmRelSaldoContas.ShowModal
  finally
    FreeAndNil(frmRelSaldoContas);
  end;
end;

procedure TFrmPrincipal.act_Rel_Saldo_Contas_DiarioExecute(Sender: TObject);
begin
 if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Saldo_Contas_Diario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelSaldoContasDiario, frmRelSaldoContasDiario);
  try
    frmRelSaldoContasDiario.ShowModal
  finally
    FreeAndNil(frmRelSaldoContasDiario);
  end;
end;

procedure TFrmPrincipal.act_Sincronizacao_PDVExecute(Sender: TObject);
begin
//act_Sincronizacao_PDV
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sincronizacao_PDV.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmManComunicaPDV, frmManComunicaPDV);
  try
    frmManComunicaPDV.ShowModal
  finally
    FreeAndNil(frmManComunicaPDV);
  end;
end;

procedure TFrmPrincipal.act_Sis_Auditoria_TabletExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Auditoria_Tablet.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmMovAuditoriaTablet, FrmMovAuditoriaTablet);
  try
    FrmMovAuditoriaTablet.ShowModal
  finally
    FreeAndNil(FrmMovAuditoriaTablet);
  end;
end;

procedure TFrmPrincipal.act_Sis_GerenciamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Gerenciamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmManGerenciamento)) then
    Application.CreateForm(TFrmManGerenciamento, FrmManGerenciamento);
  FrmManGerenciamento.Show;
  FrmManGerenciamento.WindowState := wsNormal;
//  Application.CreateForm(TFrmManGerenciamento, FrmManGerenciamento);
//  try
//    FrmManGerenciamento.ShowModal
//  finally
//    FreeAndNil(FrmManGerenciamento);
//  end;
end;

procedure TFrmPrincipal.act_Sis_LogoffExecute(Sender: TObject);
var
  Count : word;
begin
  // Fechar todas as janelas
  for Count := 0 to ComponentCount - 1 do
    if Components[Count] is TForm then
      TForm(Components[Count]).Close;
  UClassUsuario.FinalizarUsuarioLogin;
  AbrirloginSistema;
end;

procedure TFrmPrincipal.act_Sis_Registro_UtilizadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Registro_Utilizado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManRegistroUtilizado, FrmManRegistroUtilizado);
  try
    FrmManRegistroUtilizado.ShowModal
  finally
    FreeAndNil(FrmManRegistroUtilizado);
  end;
end;

procedure TFrmPrincipal.act_Sis_SairExecute(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end;
end;

procedure TFrmPrincipal.act_Tipo_ServicoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Tipo_Servico.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  if (not Assigned(FrmCadTipoServico)) then
//    FrmCadTipoServico := TFrmCadTipoServico.Create(Self);
//  FrmCadTipoServico.Show;
//  FrmCadTipoServico.WindowState := wsNormal;
end;

procedure TFrmPrincipal.btnExpandirClick(Sender: TObject);
begin
  tvwPrincipal.FullExpand;
end;

procedure TFrmPrincipal.btnFecharArvoreClick(Sender: TObject);
begin
  tvwPrincipal.FullCollapse;
  tvwPrincipal.Visible := false;
  btnExpandir.Visible := false;
  btnRecolher.Visible := false;
  btnFecharArvore.Visible := false;
  btnMostrarArvore.Visible := true;
end;

procedure TFrmPrincipal.btnMostrarArvoreClick(Sender: TObject);
begin
  tvwPrincipal.Visible := true;
  btnExpandir.Visible := true;
  btnRecolher.Visible := true;
  btnFecharArvore.Visible := true;
  btnMostrarArvore.Visible := False;
end;

procedure TFrmPrincipal.btnRecolherClick(Sender: TObject);
begin
  tvwPrincipal.Select(tvwPrincipal.Items.GetFirstNode,[]);
  tvwPrincipal.FullCollapse;
end;

procedure TFrmPrincipal.btnSpedFiscalClick(Sender: TObject);
begin
  Application.CreateForm(TFrmManSpedFiscal, FrmManSpedFiscal);
  try
    FrmManSpedFiscal.ShowModal;
  finally
    FreeAndNil(FrmManSpedFiscal);
  end;
end;

procedure TFrmPrincipal.CarregarParametrosSistema;
begin
  FrmPrincipal.Caption := 'Gestor Industrial Parmasoft Ltda <--> '+ TGlobal.GetInstance.EmpRazao_social + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
  // Carregar informações da barra de status na página inicial
  // Carregar informações da barra de status na página inicial
  statPrincipal.Panels[0].Text := 'Empresa: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[1].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe;//'V1.0A';
  statPrincipal.Panels[5].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];

  if (TGlobal.GetInstance.StatusLicenca = 'A') then
    statPrincipal.Panels[2].Text := 'LICENÇA ATIVADA'
  else
  if (TGlobal.GetInstance.StatusLicenca = 'B') then
    statPrincipal.Panels[2].Text := 'Sistema Bloqueado'
  else
  if (TGlobal.GetInstance.StatusLicenca = 'V') then
    statPrincipal.Panels[2].Text := 'Licença valida até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.ValidadeLicenca);
  TGlobal.GetInstance.CarregarPermissoesUsuario(Acoes);
  //ConstruirArvore;
  //btnFecharArvoreClick(Self);
  textoPanel := statPrincipal.Panels[0].Text;
end;

procedure TFrmPrincipal.ConstruirArvore;
var
  i, j: Integer;
  noPai, no: TTreeNode;

  procedure Filho(pNoPai: TTreeNode; pMenu: TActionClientItem);
  var
    i: Integer;
  begin
    for i := 0 to Pred(pMenu.Items[0].ActionClients.Count) do
    begin
      if not(pMenu.Items[i].Visible) then
        Continue;
      no := tvwPrincipal.Items.AddChild(pNoPai, TGlobal.GetInstance.RemoveMascara(pMenu.Items[i].Caption));
      if (Assigned(pMenu.Items[i].Action)) then
        no.Enabled := TAction(pMenu.Items[i].Action).Enabled;
      no.ImageIndex := pMenu.Items[i].ImageIndex;
      no.SelectedIndex := pMenu.Items[i].ImageIndex;
      if pMenu.Items[i].HasItems then
        Filho(no, TActionClientItem(pMenu.Items[i]));
    end;
  end;
begin
 tvwPrincipal.Items.Clear;
  for i := 0 to Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count) do
  begin
    if not(ActionMainMenuBar.ActionClient.Items[i].Visible) then
      Continue;
    noPai := tvwPrincipal.Items.Add(tvwPrincipal.Items.GetFirstNode, TGlobal.GetInstance.RemoveMascara(ActionMainMenuBar.ActionClient.Items[i].Caption));
    noPai.ImageIndex := -1;
    noPai.SelectedIndex := -1;
    Filho(noPai, ActionMainMenuBar.ActionClient.Items[i]);
  end;
end;

procedure TFrmPrincipal.CustomizeDlgClose(Sender: TObject);
begin
  ConstruirArvore;
end;

procedure TFrmPrincipal.CyanDusk1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Cyan Dusk');
end;

function TFrmPrincipal.EncontrarNo(const aNome: string): TTreeNode;
var
  i: Integer;
begin
  Result := nil;
  with tvwPrincipal.Items do
  begin
    for i := 0 to Pred(Count) do
    begin
      if (Item[i].Text = aNome) then
      begin
        Result := Item[i];
        Break;
      end;
    end;
  end;
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    // Finalizar Login do Usuário
    UClassUsuario.FinalizarUsuarioLogin;
    Application.Terminate;
  end;
end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
var
  handle: Thandle;
  cArqIni : String;
  Retorno: TModalResult;
begin
  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName)+'\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
   cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName)+'\UpBr.ini');
   cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
   cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
    cxLocalizer.Active := False;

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
      end
      else
      if (Retorno = mrOk) then
      begin
        TGlobal.GetInstance.Demo := True;
        AbrirLoginSistema();
        giroHorario := 1;
      end
      else
      begin
        Application.Terminate;
      end;
    finally
      FreeAndNil(FrmBemVindo);
    end;
  end
  else
  begin
    if (UClassAtivacao.ValidaChave) then
    begin
      TGlobal.GetInstance.Demo := False;
      AbrirLoginSistema();
      giroHorario := 1;
    end;
  end;
end;

procedure TFrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and( MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end
end;

procedure TFrmPrincipal.IcebergClassico1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Luna');
end;

procedure TFrmPrincipal.Personalizar1Click(Sender: TObject);
var
  a: string;
begin
  CustomizeDlg.Show;
end;

procedure TFrmPrincipal.ShapphireKamri1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Sapphire Kamri');
end;

procedure TFrmPrincipal.TimerTimer(Sender: TObject);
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

procedure TFrmPrincipal.tvwPrincipalDblClick(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to Pred(Acoes.ActionCount) do
  begin
    if (tvwPrincipal.Selected.Text = TAction(Acoes.Actions[i]).Caption) then
      TAction(Acoes.Actions[i]).Execute;
  end;
end;

procedure TFrmPrincipal.Windows1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Windows');
end;

end.
