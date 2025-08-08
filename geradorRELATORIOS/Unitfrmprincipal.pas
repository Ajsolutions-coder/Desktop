unit Unitfrmprincipal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBClient, ComCtrls, ExtCtrls, ImgList, Menus, ToolWin,
  rxPlacemnt, ActnList, StdStyleActnCtrls, ActnMan, XPStyleActnCtrls,
  ActnCtrls, ActnMenus, BandActn, ActnColorMaps, tUnit, rxAnimate,
  rxGIFCtrl,

  SqlExpr, frxClass, frxRich, frxBarcode, frxCross,
  frxDMPExport, frxDCtrl, frxOLE, frxChBox, frxDesgn, frxExportCSV,
  frxExportImage, frxExportMail, frxGZip, frxCrypt, frxExportODF, frxExportPDF,
  frxExportXML, frxExportXLS, frxExportHTML, frxExportText, frxExportRTF,
  frxDBXComponents, FMTBcd, Provider, frxGradient,CommCtrl, IdIOHandler,
  IdIOHandlerSocket, IdIOHandlerStack, IdTCPConnection, IdTCPClient,
  IdServerIOHandler, IdServerIOHandlerSocket, IdServerIOHandlerStack,
  IdBaseComponent, IdComponent, IdCustomTCPServer, IdTCPServer,IdContext,
  xmldom, XMLIntf, msxmldom, XMLDoc, IdHTTP;

const
  maxConnections = 2;
  clOn = clLime;
  clOff = clGreen;
  HintConectado = 'Servidor Conectado!|Esse servidor é usado para enviar/receber mensagem(s) e abrir Chats com outros usuários';
  HintDesconectado = 'Servidor Desconectado!|Esse servidor é usado para enviar/receber mensagem(s) e abrir Chats com outros usuários';

type

  AShape = array of TShape;

  TConfiguracao = record
    EmpresaNome: String;
    EmpresaCodigo: integer;
    UsuarioNome: String;
    UsuarioCodigo: integer;
    Data: TDate;
    Enterportab: Boolean;
    Administrador: Boolean;
    NomeSoftware: string;
    SloganSoftware: string;
    Versao: string;
    Registrado: boolean;
    RazaoSocial: String;
    NomeFantasia: String;
    Telefone: String;
    Responsavel: String;
    Licencas: integer;
    LinkPublicidade1: integer;
    LinkPublicidade2: integer;
    Pro_CampoConfiguravel:String;
  End;

  TfrmPrincipal = class(TForm)
    StB_Principal: TStatusBar;
    imgmainmenu: TImageList;
    imgtoolbar: TImageList;
    imgstatusbar: TImageList;
    imgfundo: TImage;
    MM_Principal: TMainMenu;
    Arquivos1: TMenuItem;
    Movimentos1: TMenuItem;
    Sair1: TMenuItem;
    lbldiasemana: TLabel;
    fst_Tamanhoform: TFormStorage;
    AMToolBar: TActionManager;
    trocausuario: TAction;
    ContaReceberRecebimento2: TAction;
    ContaPagarPagamento2: TAction;
    lancamentocaixa: TAction;
    lancamentobancario: TAction;
    contatosetelefones: TAction;
    agendacompromisso: TAction;
    sair: TAction;
    NBPrimeiro: TAction;
    NBAnterior: TAction;
    NBProximo: TAction;
    NBUltimo: TAction;
    NBAdicionar: TAction;
    NBExcluir: TAction;
    NBGravar: TAction;
    NBCancelar: TAction;
    AMMainmenu: TActionManager;
    CliBairro: TAction;
    Classe: TAction;
    Cliente: TAction;
    Profissoes: TAction;
    CliLimite: TAction;
    Cadastrofornecedor: TAction;
    CaixaConta: TAction;
    Transportadora: TAction;
    PlanoPagamento: TAction;
    Cartaoeconvenio: TAction;
    Centroinformacaocliente: TAction;
    Centroinformacaofornecedor: TAction;
    Produtos: TAction;
    Funcionario: TAction;
    Centrocusto: TAction;
    Banco: TAction;
    BancoHistorico: TAction;
    BancoConta: TAction;
    Empresas: TAction;
    caixaconfig: TAction;
    sistemaconfig: TAction;
    Fabricante: TAction;
    Familia: TAction;
    Naturezaoperacao: TAction;
    Grupo: TAction;
    Equipamento: TAction;
    Tipoatendimento: TAction;
    Modalidadeatendimento: TAction;
    Statusatendimento: TAction;
    Usuariosistema: TAction;
    Fechar: TAction;
    Login: TAction;
    Grade: TAction;
    Centroinformacaoestoque: TAction;
    alterasenha: TAction;
    Calendario: TAction;
    Recado: TAction;
    Lembretes: TAction;
    ConfigImpressora: TAction;
    Chequesuspeito: TAction;
    Editortexto: TAction;
    SituacaoSPC: TAction;
    LancCaixa: TAction;
    Caixafechamento: TAction;
    Alteraempresa: TAction;
    Contareceber: TAction;
    Contatos: TAction;
    AgendaComp: TAction;
    ClasseEstoque: TAction;
    ClasseFornecedor: TAction;
    CartaoLanc: TAction;
    CartaoLancBaixa: TAction;
    Controletel: TAction;
    FuncionarioVale: TAction;
    MovEstoque: TAction;
    AcertoEstoque: TAction;
    ContaReceberDupl: TAction;
    ContasVencidasRec: TAction;
    ContasVencerRec: TAction;
    ContasPreviRec: TAction;
    ContasRecebidasRec: TAction;
    Contapagar: TAction;
    ContasVencidasPag: TAction;
    ContasVencerPag: TAction;
    ContasPreviPag: TAction;
    ContasRecebidasPag: TAction;
    ContaPagarDupl: TAction;
    BancoChequeRecebido: TAction;
    LancBancario: TAction;
    BancoFechamento: TAction;
    ChePreEmiCons: TAction;
    BancoCompensacao: TAction;
    BancoCompensacaoCancela: TAction;
    BancoChequeBaixa: TAction;
    ZerarMovimento: TAction;
    ContaPagarPagamento: TAction;
    ContaReceberRecebimento: TAction;
    ContaReceberCancela: TAction;
    ContaPagarCancela: TAction;
    ordemservico: TAction;
    Dicadia: TAction;
    PDV: TAction;
    Registrar: TAction;
    Sobre: TAction;
    Calculadora: TAction;
    NPrimeiro: TAction;
    NAnterior: TAction;
    NProximo: TAction;
    NUltimo: TAction;
    NIncluir: TAction;
    NExcluir: TAction;
    NGravar: TAction;
    NCancelar: TAction;
    FechaComESC: TAction;
    FluxoCaixa: TAction;
    PedidoFornecedor: TAction;
    OrcamentoCondicional: TAction;
    DevolucaoCondicional: TAction;
    CalculaEstoqueMinimo: TAction;
    EtiquetasProdutos: TAction;
    ReajustePreco: TAction;
    Clientes1: TMenuItem;
    Fornecedores1: TMenuItem;
    Bancos1: TMenuItem;
    Servios1: TMenuItem;
    PlanodeContasdoCaixa1: TMenuItem;
    CentrosdeCustos1: TMenuItem;
    Empresas1: TMenuItem;
    Funcionrios1: TMenuItem;
    PlanosdePagamentos1: TMenuItem;
    CarteseConvnios1: TMenuItem;
    ransportadoras1: TMenuItem;
    UsuriosdoSistema1: TMenuItem;
    N1: TMenuItem;
    sair2: TMenuItem;
    FontDialog1: TFontDialog;
    configurarimpressora: TPrinterSetupDialog;
    SPM_FonteData: TPopupMenu;
    MudaraFonte1: TMenuItem;
    ControledeEstoque1: TMenuItem;
    ContasaReceber1: TMenuItem;
    ContasaPagar1: TMenuItem;
    Caixa1: TMenuItem;
    ControleBancrio1: TMenuItem;
    CarteseConvnio1: TMenuItem;
    OrdensdeServio1: TMenuItem;
    N2: TMenuItem;
    ControleTelefnico1: TMenuItem;
    ValesdeFuncionrios1: TMenuItem;
    SituaonoSPC1: TMenuItem;
    N3: TMenuItem;
    PDV1: TMenuItem;
    Utilitrios1: TMenuItem;
    Ajuda1: TMenuItem;
    Dicadodia1: TMenuItem;
    Registrar1: TMenuItem;
    N4: TMenuItem;
    Sobre1: TMenuItem;
    Configurar1: TMenuItem;
    trocausuario1: TMenuItem;
    OpesdeUsurio1: TMenuItem;
    N5: TMenuItem;
    EnviarMensagem1: TMenuItem;
    ConversarChat1: TMenuItem;
    Calendrio1: TMenuItem;
    CalculadoraMultiFuno1: TMenuItem;
    Lembretes1: TMenuItem;
    ConfigurarImpressora1: TMenuItem;
    N6: TMenuItem;
    ChequesSuspeitos1: TMenuItem;
    N7: TMenuItem;
    AlternarEmpresa1: TMenuItem;
    N8: TMenuItem;
    Caixa2: TMenuItem;
    OpesdoSistema1: TMenuItem;
    ProdutosServios1: TMenuItem;
    GradesdeProdutos1: TMenuItem;
    FabricantesMarcas1: TMenuItem;
    Classes1: TMenuItem;
    Famlias1: TMenuItem;
    Grupos1: TMenuItem;
    NaturezadeOperao1: TMenuItem;
    CentrodeInformaes1: TMenuItem;
    CadastroFsicaJurdica1: TMenuItem;
    Bairros1: TMenuItem;
    Classes2: TMenuItem;
    Profisses1: TMenuItem;
    LimitedeCrdito1: TMenuItem;
    CentrodeInformaes2: TMenuItem;
    Cadastro1: TMenuItem;
    Classes3: TMenuItem;
    CentrodeInformaes3: TMenuItem;
    CadastrodeBancos1: TMenuItem;
    Contas1: TMenuItem;
    Histricos1: TMenuItem;
    EntradaseSaidas1: TMenuItem;
    PedidosaoFornecedor1: TMenuItem;
    N9: TMenuItem;
    ClculodeEstoqueMnimo1: TMenuItem;
    ReajustedePreos1: TMenuItem;
    EtiquetasdeProdutosemEstoque1: TMenuItem;
    CadastrodeContasaReceber1: TMenuItem;
    DuplicaodeContas1: TMenuItem;
    N11: TMenuItem;
    RecebimentodeContas1: TMenuItem;
    CancelamentodeRecebimentos1: TMenuItem;
    ImpressodeBoletos1: TMenuItem;
    N12: TMenuItem;
    ContasaReceber2: TMenuItem;
    ContasaReceber3: TMenuItem;
    ContasPreviso1: TMenuItem;
    ContasRecebidas1: TMenuItem;
    CadastrodeContasaPagar1: TMenuItem;
    DuplicaodeContas2: TMenuItem;
    N13: TMenuItem;
    PagamentodeContas1: TMenuItem;
    CancelamentodePagamentos1: TMenuItem;
    N14: TMenuItem;
    ContasVencidas1: TMenuItem;
    ContasaPagar2: TMenuItem;
    ContasPagas1: TMenuItem;
    ContasPreviso2: TMenuItem;
    lancamentobancario1: TMenuItem;
    FluxodeCaixa1: TMenuItem;
    LanamentosBancrios1: TMenuItem;
    FechamentoBancrio1: TMenuItem;
    N15: TMenuItem;
    BaixadeChequesRecebidos1: TMenuItem;
    ChequesPrDatadosEmitidos1: TMenuItem;
    N16: TMenuItem;
    CompensaodeLctosBancrios1: TMenuItem;
    CancelamentodeCompensao1: TMenuItem;
    N17: TMenuItem;
    ChequesPrDatadosEmitidos2: TMenuItem;
    CarteseConvnios2: TMenuItem;
    BaixadeLanamentos1: TMenuItem;
    SPM_PapeldeParedePopup: TPopupMenu;
    PapeldeParede1: TMenuItem;
    Proporcional1: TMenuItem;
    Centralizado1: TMenuItem;
    Stretch1: TMenuItem;
    BarradeFerramenta1: TMenuItem;
    BarradeAtalhosRpidos1: TMenuItem;
    mm_navegacao: TMenuItem;
    NBPrimeiro1: TMenuItem;
    Anterior1: TMenuItem;
    Prximo1: TMenuItem;
    ltimo1: TMenuItem;
    Incluir1: TMenuItem;
    Excluir1: TMenuItem;
    N18: TMenuItem;
    Gravar1: TMenuItem;
    Cancelar1: TMenuItem;
    tmrlogout: TTimer;
    LanamentodoCaixa1: TMenuItem;
    tmropcoes: TTimer;
    img_calculadora: TImage;
    img_calendario: TImage;
    img_pesquisar: TImage;
    img_email: TImage;
    img_homepage: TImage;
    consultaordemservico: TAction;
    RapidView: TAction;
    N19: TMenuItem;
    RapidView1: TMenuItem;
    ContatoseTelefones1: TMenuItem;
    agendadeCompromissos1: TMenuItem;
    SubGrupos1: TMenuItem;
    SubGrupos: TAction;
    Rotas: TAction;
    pnl_foto: TPanel;
    lbl_nomeusuario: TLabel;
    img_usuario: TImage;
    Label2: TLabel;
    imgProcuraDisabled: TImage;
    EmissodeRecibosRpidos1: TMenuItem;
    ControledeTarefas1: TMenuItem;
    ConferenciaEstoque: TAction;
    NotaComplementar: TAction;
    AlteracaoLote: TAction;
    ConsultaProdutoVencimento: TAction;
    AlteracaoLoteContaReceber: TAction;
    RenegociaContaReceber: TAction;
    ImpressaoBoletos: TAction;
    AlteracaoLotePagar: TAction;
    RenegociaContaPagar: TAction;
    ConciliacaoBancaria: TAction;
    EmiteReciboRapido: TAction;
    ControlePontoFuncionario: TAction;
    ControleTarefas: TAction;
    EnviarMensagem: TAction;
    Chat: TAction;
    InfoSistema: TAction;
    ImportarDadosEntreEmpresas: TAction;
    SincronizarDados: TAction;
    AcionarTEF: TAction;
    AcionarTECBAN: TAction;
    AcionarCrediShop: TAction;
    LogOperacoes: TAction;
    Observacoes: TAction;
    Observaes1: TMenuItem;
    AcertosnoEstoque2: TMenuItem;
    AlteraoemLote1: TMenuItem;
    ConsultaProdutosPorVencimento1: TMenuItem;
    AlteraoExclusoemLote1: TMenuItem;
    RenegociaodeContas1: TMenuItem;
    AlteraoExclusoemLote2: TMenuItem;
    RenegociaodeContas2: TMenuItem;
    ConciliaoBancria1: TMenuItem;
    LogdeOperaes1: TMenuItem;
    tbcontareceber: TAction;
    tbcontapagar: TAction;
    imgtoolbardisable: TImageList;
    tb_botoes: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton10: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    ToolButton15: TToolButton;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    tb_SeparaSair: TToolButton;
    CedenteCheque: TAction;
    GeradorRelatorio: TAction;
    GroupBox1: TGroupBox;
    frxBMPExport1: TfrxBMPExport;
    frxJPEGExport1: TfrxJPEGExport;
    frxTIFFExport1: TfrxTIFFExport;
    frxRTFExport1: TfrxRTFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxXLSExport1: TfrxXLSExport;
    frxXMLExport1: TfrxXMLExport;
    frxPDFExport1: TfrxPDFExport;
    frxODSExport1: TfrxODSExport;
    frxODTExport1: TfrxODTExport;
    frxMailExport1: TfrxMailExport;
    frxGIFExport1: TfrxGIFExport;
    frxCSVExport1: TfrxCSVExport;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    frxPreview: TfrxReport;
    frxDBXComponents1: TfrxDBXComponents;
    cds_relatorio: TClientDataSet;
    dtsp_relatorio: TDataSetProvider;
    dts_relatorio: TSQLDataSet;
    cds_relatorioCDARQUIVO: TStringField;
    cds_relatorioCDPASTAMAE: TStringField;
    cds_relatorioNOME: TStringField;
    cds_relatorioDESCRICAO: TStringField;
    cds_relatorioARQUIVO: TBlobField;
    tmrPegaTecladas: TTimer;
    RotasdeVendas1: TMenuItem;
    Ceps: TAction;
    tmrAbreFormsIniciais: TTimer;
    NBOrdem: TAction;
    pmOrdenaCampos: TPopupMenu;
    ToolButton9: TToolButton;
    tbFiltro: TToolButton;
    NBFiltro: TAction;
    cds_Filtro: TClientDataSet;
    dts_Filtro: TSQLDataSet;
    dtsp_Filtro: TDataSetProvider;
    cds_FiltroCDEMPRESA: TIntegerField;
    cds_FiltroFORM: TStringField;
    cds_FiltroATIVO: TStringField;
    cds_FiltroSQLAMIGA: TBlobField;
    cds_FiltroSQL: TBlobField;
    Label3: TLabel;
    pmFiltro: TPopupMenu;
    EditaFiltro1: TMenuItem;
    cdsSQLFormPadrao: TClientDataSet;
    cdsSQLFormPadraoFORM: TStringField;
    cdsSQLFormPadraoSQL: TBlobField;
    cdsSQLFormPadraoCAPTION: TStringField;
    IdTCPClient: TIdTCPClient;
    tmr_AtivaServidorTCP: TTimer;
    ledListening: TShape;
    cdsComandosTCPIP: TClientDataSet;
    cdsComandosTCPIPTIPO: TStringField;
    cdsComandosTCPIPCOMANDO: TStringField;
    IdTCPServer: TIdTCPServer;
    tmr_VerificaSeTemComandos: TTimer;
    tmrVerificaAgenda: TTimer;
    ConciliaoBancriaArquivodeRetorno1: TMenuItem;
    ConciliacaoBancariaRetorno: TAction;
    Motivo: TAction;
    VisitasdosTcnicos1: TMenuItem;
    iposdevisitas1: TMenuItem;
    VisitaTecnico: TAction;
    AgendadeVisitasdosTcnicos1: TMenuItem;
    N21: TMenuItem;
    CedentesdoCheque1: TMenuItem;
    ToolButton22: TToolButton;
    ToolButton23: TToolButton;
    EmissorNFe: TAction;
    emissorNFeGrande: TAction;
    AbreEmissorNotaFiscalEletrnicaNFe1: TMenuItem;
    IdHTTP1: TIdHTTP;
    XMLDocument1: TXMLDocument;
    Frota1: TMenuItem;
    Veculos1: TMenuItem;
    FrotaModelo: TAction;
    Modelo1: TMenuItem;
    FrotaCombustivel: TAction;
    FrotaTipoVeiculo: TAction;
    FrotaTipoCarroceria: TAction;
    FrotaVeiculo: TAction;
    Combustvel1: TMenuItem;
    ipoVeculo1: TMenuItem;
    ipoCarroceria1: TMenuItem;
    N22: TMenuItem;
    Veculos2: TMenuItem;
    FrotaPneus: TAction;
    FrotaInfracao: TAction;
    Pneus1: TMenuItem;
    Infraes1: TMenuItem;
    FrotaMotorista: TAction;
    Motoristas1: TMenuItem;
    FrotaPlanoManutencao: TAction;
    PlanosdeManuteno1: TMenuItem;
    FrotaBomba: TAction;
    Bombas1: TMenuItem;
    ControledeFrota1: TMenuItem;
    Infraes: TMenuItem;
    FrotaLancInfracao: TAction;
    FrotaLancImposto: TAction;
    AcertosnoEstoque3: TMenuItem;
    NovoCadastro: TAction;
    EnviaEmail: TAction;
    EnviarEMail1: TMenuItem;
    procedure InsereLog(Operacao,Tela,Item: String);
    procedure AbreServidorTcp;
    procedure LogaUsuarioNoSistema(CodigoNovo,CodigoAntigo:integer;NomeUsuario:String);
    procedure VerificaSeFormTemFiltro;
    procedure VerificaFiltroForm(NomeForm:String; SQLFiltro:TSQLDataSet);
    procedure ClicaMenuDeOrdenacao(Sender: TObject);
    procedure MontaMenuDeOrdenacao;
    procedure MontaMenuRelatorio;
    procedure StB_PrincipalDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const Rect: TRect);
    procedure StB_PrincipalDblClick(Sender: TObject);
    procedure StB_PrincipalClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MostraHint(Sender: TObject);
    procedure sairExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sair2Click(Sender: TObject);
    procedure FecharExecute(Sender: TObject);
    procedure MudaraFonte1Click(Sender: TObject);
    procedure Proporcional1Click(Sender: TObject);
    procedure Centralizado1Click(Sender: TObject);
    procedure Stretch1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure imgPublicidade1Click(Sender: TObject);
    procedure imgPublicidade2Click(Sender: TObject);
    procedure tmrlogoutTimer(Sender: TObject);
    procedure LerRecado;
    procedure NBPrimeiroExecute(Sender: TObject);
    procedure NBAnteriorExecute(Sender: TObject);
    procedure NBProximoExecute(Sender: TObject);
    procedure NBUltimoExecute(Sender: TObject);
    procedure NBAdicionarExecute(Sender: TObject);
    procedure NBExcluirExecute(Sender: TObject);
    procedure NBGravarExecute(Sender: TObject);
    procedure NBCancelarExecute(Sender: TObject);
    procedure trocausuarioExecute(Sender: TObject);
    procedure NPrimeiroExecute(Sender: TObject);
    procedure NAnteriorExecute(Sender: TObject);
    procedure NProximoExecute(Sender: TObject);
    procedure NUltimoExecute(Sender: TObject);
    procedure NIncluirExecute(Sender: TObject);
    procedure NExcluirExecute(Sender: TObject);
    procedure NGravarExecute(Sender: TObject);
    procedure NCancelarExecute(Sender: TObject);
    procedure FechaComESCExecute(Sender: TObject);
    procedure VerificaBarraNavegacao;
    procedure DicadiaExecute(Sender: TObject);
    procedure LoginExecute(Sender: TObject);
    procedure RegistrarExecute(Sender: TObject);
    procedure tmropcoesTimer(Sender: TObject);
    procedure SobreExecute(Sender: TObject);
    procedure EmpresasExecute(Sender: TObject);
    procedure ProfissoesExecute(Sender: TObject);
    procedure FuncionarioExecute(Sender: TObject);
    procedure UsuariosistemaExecute(Sender: TObject);
    procedure TransportadoraExecute(Sender: TObject);
    procedure alterasenhaExecute(Sender: TObject);
    procedure CentrocustoExecute(Sender: TObject);
    procedure CartaoeconvenioExecute(Sender: TObject);
    procedure PlanoPagamentoExecute(Sender: TObject);
    procedure BancoExecute(Sender: TObject);
    procedure AlteraempresaExecute(Sender: TObject);
    procedure CalendarioExecute(Sender: TObject);
    procedure BancoContaExecute(Sender: TObject);
    procedure BancoHistoricoExecute(Sender: TObject);
    procedure CadastrofornecedorExecute(Sender: TObject);
    procedure ClasseExecute(Sender: TObject);
    procedure ClasseEstoqueExecute(Sender: TObject);
    procedure ClasseFornecedorExecute(Sender: TObject);
    procedure RapidViewExecute(Sender: TObject);
    procedure CalculadoraExecute(Sender: TObject);
    procedure CliLimiteExecute(Sender: TObject);
    procedure ClienteExecute(Sender: TObject);
    procedure CalculaEstoqueMinimoExecute(Sender: TObject);
    procedure CliBairroExecute(Sender: TObject);
    procedure GradeExecute(Sender: TObject);
    procedure FabricanteExecute(Sender: TObject);
    procedure FamiliaExecute(Sender: TObject);
    procedure GrupoExecute(Sender: TObject);
    procedure SubGruposExecute(Sender: TObject);
    procedure NaturezaoperacaoExecute(Sender: TObject);
    procedure ProdutosExecute(Sender: TObject);
    procedure CentroinformacaoclienteExecute(Sender: TObject);
    procedure CentroinformacaoestoqueExecute(Sender: TObject);
    procedure CentroinformacaofornecedorExecute(Sender: TObject);
    procedure ContatosExecute(Sender: TObject);
    procedure contatosetelefonesExecute(Sender: TObject);
    procedure BancoChequeRecebidoExecute(Sender: TObject);
    procedure RotasExecute(Sender: TObject);
    procedure imgfundoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure StB_PrincipalMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure pnl_fotoResize(Sender: TObject);
    procedure ConfigImpressoraExecute(Sender: TObject);
    procedure CartaoLancExecute(Sender: TObject);
    procedure tbcontareceberExecute(Sender: TObject);
    procedure AcertoEstoqueExecute(Sender: TObject);
    procedure ContareceberExecute(Sender: TObject);
    procedure ContapagarExecute(Sender: TObject);
    procedure tbcontapagarExecute(Sender: TObject);
    procedure ReajustePrecoExecute(Sender: TObject);
    procedure LancBancarioExecute(Sender: TObject);
    procedure lancamentobancarioExecute(Sender: TObject);
    procedure BancoCompensacaoExecute(Sender: TObject);
    procedure LembretesExecute(Sender: TObject);
    procedure BancoCompensacaoCancelaExecute(Sender: TObject);
    procedure ChePreEmiConsExecute(Sender: TObject);
    procedure CaixaContaExecute(Sender: TObject);
    procedure BarradeAtalhosRpidos1Click(Sender: TObject);
    procedure LancCaixaExecute(Sender: TObject);
    procedure lancamentocaixaExecute(Sender: TObject);
    procedure CaixafechamentoExecute(Sender: TObject);
    procedure BancoChequeBaixaExecute(Sender: TObject);
    procedure caixaconfigExecute(Sender: TObject);
    procedure CedenteChequeExecute(Sender: TObject);
    procedure GeradorRelatorioExecute(Sender: TObject);
    procedure ClicaMenuRelatorio(Sender: TObject);
    procedure VerificaAcessoMenu(Usuario:String);
    procedure tmrPegaTecladasTimer(Sender: TObject);
    procedure ConferenciaEstoqueExecute(Sender: TObject);
    procedure AlteracaoLoteExecute(Sender: TObject);
    procedure ConsultaProdutoVencimentoExecute(Sender: TObject);
    procedure ObservacoesExecute(Sender: TObject);
    procedure CepsExecute(Sender: TObject);
    procedure ControletelExecute(Sender: TObject);
    procedure SituacaoSPCExecute(Sender: TObject);
    procedure EmiteReciboRapidoExecute(Sender: TObject);
    procedure FuncionarioValeExecute(Sender: TObject);
    procedure ControleTarefasExecute(Sender: TObject);
    procedure AlteracaoLotePagarExecute(Sender: TObject);
    procedure ContasVencidasPagExecute(Sender: TObject);
    procedure ContasVencerPagExecute(Sender: TObject);
    procedure ContasPreviPagExecute(Sender: TObject);
    procedure ContasRecebidasPagExecute(Sender: TObject);
    procedure ContasVencidasRecExecute(Sender: TObject);
    procedure ContasVencerRecExecute(Sender: TObject);
    procedure ContasPreviRecExecute(Sender: TObject);
    procedure ContasRecebidasRecExecute(Sender: TObject);
    procedure AlteracaoLoteContaReceberExecute(Sender: TObject);
    procedure RenegociaContaPagarExecute(Sender: TObject);
    procedure RenegociaContaReceberExecute(Sender: TObject);
    procedure tmrAbreFormsIniciaisTimer(Sender: TObject);
    procedure sistemaconfigExecute(Sender: TObject);
    procedure NBOrdemExecute(Sender: TObject);
    procedure NBFiltroExecute(Sender: TObject);
    procedure EditaFiltro1Click(Sender: TObject);
    procedure StB_PrincipalMouseEnter(Sender: TObject);
    procedure StB_PrincipalMouseLeave(Sender: TObject);
    procedure tmr_AtivaServidorTCPTimer(Sender: TObject);
    procedure IdTCPServerExecute(AContext: TIdContext);
    procedure EnviarMensagemExecute(Sender: TObject);
    procedure tmr_VerificaSeTemComandosTimer(Sender: TObject);
    procedure ChatExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ContaPagarPagamentoExecute(Sender: TObject);
    procedure ContaPagarPagamento2Execute(Sender: TObject);
    procedure ContaReceberRecebimentoExecute(Sender: TObject);
    procedure ContaReceberRecebimento2Execute(Sender: TObject);
    procedure ContaPagarDuplExecute(Sender: TObject);
    procedure ContaReceberDuplExecute(Sender: TObject);
    procedure AgendaCompExecute(Sender: TObject);
    procedure agendacompromissoExecute(Sender: TObject);
    procedure BancoFechamentoExecute(Sender: TObject);
    procedure CartaoLancBaixaExecute(Sender: TObject);
    procedure LogOperacoesExecute(Sender: TObject);
    procedure ConciliacaoBancariaExecute(Sender: TObject);
    procedure tmrVerificaAgendaTimer(Sender: TObject);
    procedure ImpressaoBoletosExecute(Sender: TObject);
    procedure ConciliacaoBancariaRetornoExecute(Sender: TObject);
    procedure FluxoCaixaExecute(Sender: TObject);
    procedure ContaPagarCancelaExecute(Sender: TObject);
    procedure ContaReceberCancelaExecute(Sender: TObject);
    procedure PedidoFornecedorExecute(Sender: TObject);
    procedure MovEstoqueExecute(Sender: TObject);
    procedure ChequesuspeitoExecute(Sender: TObject);
    procedure OrcamentoCondicionalExecute(Sender: TObject);
    procedure PDVExecute(Sender: TObject);
    procedure MotivoExecute(Sender: TObject);
    procedure VisitaTecnicoExecute(Sender: TObject);
    procedure AplicaDireitosUsuarioNoForm(NumeroDoForm: Integer);
    procedure NaoEditaBanco(DataSet: TDataSet);
    procedure emissorNFeGrandeExecute(Sender: TObject);
    procedure EmissorNFeExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FrotaModeloExecute(Sender: TObject);
    procedure FrotaInfracaoExecute(Sender: TObject);
    procedure FrotaCombustivelExecute(Sender: TObject);
    procedure FrotaTipoVeiculoExecute(Sender: TObject);
    procedure FrotaTipoCarroceriaExecute(Sender: TObject);
    procedure FrotaPlanoManutencaoExecute(Sender: TObject);
    procedure FrotaBombaExecute(Sender: TObject);
    procedure FrotaPneusExecute(Sender: TObject);
    procedure FrotaMotoristaExecute(Sender: TObject);
    procedure FrotaVeiculoExecute(Sender: TObject);
    procedure FrotaLancInfracaoExecute(Sender: TObject);
    procedure FrotaLancImpostoExecute(Sender: TObject);
    procedure NovoCadastroExecute(Sender: TObject);
    procedure EnviaEmailExecute(Sender: TObject);
    procedure InformaesdoSistema1Click(Sender: TObject);
  private
    ledConnected: AShape;
  public
    Configuracao: TConfiguracao;
    mem_chave: Tmemo;
    BancoNavegacao: TClientDataSet;
    FH_HintdoSistema: TFlatHint;
    JaEstavaLogado: Boolean;
    ChamarChatAtivo: Boolean;
    PonteiroDoMouseSQL: PAnsiChar;
    CodigoMenuForm: Integer;
    CodigoNovoCadastro: String;

    //Colocar os forms transparentes
    hForeground: THandle;
    FTransp: byte;
    JHook: THandle;
    FLista: TStringList;
    procedure Transparente(Gral: byte; hw: THandle);
    procedure Mensagem(var Msg: tagMSG;   var Handled: Boolean);
    procedure IncEspecial(var x: byte;qtd:byte=1);
    procedure DecEspecial(var x: byte;qtd:byte=1);
    //fim colocar os forms transparentes
  end;

  //colocar os forms transparentes
  TMSLLHOOKSTRUCT = packed record
    pt: TPoint;
    mouseData: Integer;
    flags: DWORD;
    time: DWORD;
    dwExtraInfo: PULONG;
  end;
  PTMSLLHOOKSTRUCT = ^TMSLLHOOKSTRUCT;

  const
    WH_MOUSE_LL = 14;
  //fim colocar os forms transparentes

var
  frmPrincipal: TfrmPrincipal;
  p,p1: TPoint;
  Teclou, IncluiBanco, ExcluiBanco: Boolean;
  FormPrincipalTop, FormPrincipalLeft: integer;
  dts_RelPasta, dts_RelSubPasta, dts_Rel, dtsConsulta: TSQLDataSet;

//Colocar os forms transparentes
procedure SetAlphaBlend(hTransp: hwnd; semitransp, cortransp: boolean; niveltransp: byte; numcortransp: cardinal);
function JournalProc(Code: Integer; wParam, lParam:DWORD): Integer;
stdcall;
//fim colocar os forms transparentes

implementation

{$R *.dfm}

uses
  UnitDeclaracoes, UnitDMSisgem, UnitfrmBackup, inifiles,
  Unitfrmconfigbd, Unitfrmsplash, Unitfrmlogin, Unitfrmaniversariante,
  Unitfrmlembretedia, Unitfrmdicadia, Unitfrmregistro, Unitfrmabout,
  Unitfrmempresa, Unitfrmprofissao, Unitfrmfuncionario, Unitfrmusuariosistema,
  Unitfrmtransportadora, Unitfrmalterasenha, Unitfrmcentrocusto,
  Unitfrmcartaoconvenio, Unitfrmplanopagamento, Unitfrmbanco,
  Unitfrmalteraempresa, Unitfrmcalendario,
  Unitfrmbancohistorico, Unitfrmfornecedor, Unitfrmclasse,
  frmAgendaResumoMensal, Unitfrmcalculadora, Unitfrmlimitecliente,
  UnitfrmCliente, UnitfrmCalculoEstoqueMinimo, Unitfrmbairro, UnitfrmGrades,
  Unitfrmfabricantes, Unitfrmfamilias, Unitfrmgrupos, Unitfrmsubgrupos,
  Unitfrmnaturezaoperacao, Unitfrmprodutos, Unitfrmlistaclientes,
  Unitfrmlistaprodutos, Unitfrmlistafornecedores, Unitfrmcontatos,
  UnitfrmChequesRecebidos, Unitfrmrotas, Unitfrmlancamentoscartoes,
  UnitfrmAcertosEstoque,
  UnitfrmContasReceber, UnitfrmContasPagar, UnitfrmReajustePreco,
  UnitfrmLancamentosBancarios, UnitfrmBaixaLctosBancarios,
  UnitfrmCancelamentoBaixaLctosBancarios, UnitfrmConsultaPreDatados,
  UnitfrmContasCaixa, UnitfrmLancamentosCaixa, UnitfrmFechamentoCaixa,
  UnitfrmBaixaChequesRecebidos, UnitfrmConfiguracoesCaixa,
  UnitfrmGeradorRelatorio, UnitfrmContagemEstoque, UnitfrmProdutosAlteracaoLote,
  UnitfrmConsultaProdutosVencidos, UnitfrmObservacoesMovimento, UnitfrmCeps,
  UnitfrmChamadasTelefonicas, UnitfrmPDV_ConsultaSPC, UnitfrmRecibos,
  UnitfrmValesFuncionarios, UnitfrmTarefas, UnitfrmContasPagarAlteraLote,
  UnitfrmConsultaContasPgRc, UnitfrmContasReceberAlteraLote,
  UnitfrmContasPagarRenegociacao, UnitfrmContasReceberRenegociacao,
  UnitfrmConfiguracoes, UnitfrmFiltro, SqlTimSt, UnitfrmCedenteCheque,
  UnitfrmEnviarMensagens, UnitfrmConversar, UnitfrmPagamentoContas,
  UnitfrmRecebimentoContas, UnitfrmDuplicacaoContas, UnitfrmAgenda,
  UnitfrmFechamentoBancario, UnitfrmBaixaCartoesCredito, UnitfrmLog,
  UnitfrmConciliacaoBancaria, UnitfrmAgendaAvisos,
  UnitfrmAniversarianteFuncionario, UnitfrmContasBancarias,
  UnitfrmImpressaoBoletos, UnitfrmConciliacaoBancariaRetorno, UnitfrmFluxo,
  UnitfrmCancelamentoPagamentoContas, UnitfrmCancelamentoRecebimentoContas,
  UnitfrmPedidos, UnitfrmMovimentoEstoque, UnitfrmChequesRoubados,
  UnitfrmOrcamentos, UnitfrmFuncionariosPagamentos, UnitfrmAgendaTecnicoMotivo,
  UnitfrmAgendaTecnico, UnitfrmFrotaModelo, UnitfrmFrotaInfracao,
  UnitfrmFrotaCombustivel, UnitfrmFrotaTipoVeiculo, UnitfrmFrotaTipoCarroceria,
  UnitfrmFrotaManutencaoPreventiva, UnitfrmFrotaBomba, UnitfrmFrotaPneu,
  UnitfrmFrotaMotorista, UnitfrmFrotaVeiculo, UnitfrmFrotaLancamentoInfracao,
  UnitfrmFrotaLancamentoImpostos, UnitfrmEnviaEmail;

//Colocar os forms transparentes
//nossa hook proc, só funciona com a tecla de ataloh pressionadafunction
function JournalProc(Code: Integer; wParam, lParam:DWORD): LongInt;stdcall;
var
  TeclaAtalho: BOOL;
begin
  TeclaAtalho := (GetKeyState(VK_SHIFT) < 0);
  if not TeclaAtalho then
  begin
    Result := CallNextHookEx(frmPrincipal.JHook, Code, wParam, lParam);
    Exit;
  end;

  if Code < 0 then
  begin
    Result := 0;
    Exit;
  end;  {Cancelar operação}

  if Code = HC_SYSMODALON then
  begin
    Result := 0;
    Exit;
  end;

  if Code = HC_ACTION then
  begin
    if (wParam = WM_MOUSEWHEEL) then
    begin
      //frmPrincipal.Edit1.Text := IntToStr(PTMSLLHOOKSTRUCT(lParam)^.mouseData);
      if TeclaAtalho then
      begin
        if PTMSLLHOOKSTRUCT(lParam)^.mouseData > 0 then
        begin
          frmPrincipal.hForeground := GetForegroundWindow;
          frmPrincipal.IncEspecial(frmPrincipal.FTransp, 10);
          frmPrincipal.Transparente(255-frmPrincipal.FTransp, frmPrincipal.hForeground);
        end else
        begin
          frmPrincipal.hForeground := GetForegroundWindow;
          frmPrincipal.DecEspecial(frmPrincipal.FTransp, 10);
          frmPrincipal.Transparente(255-frmPrincipal.FTransp, frmPrincipal.hForeground);
        end;
        Exit;
      end;
    end;
  end;

  Result := CallNextHookEx(frmPrincipal.JHook, Code, wParam, lParam);
end;

procedure TfrmPrincipal.Mensagem(var Msg: tagMSG;   var Handled: Boolean);
var
  Funcao: TFuncoes;
begin
  //esse appevents monitora as mensagens do sistema procurando por mensagens de hotkey para saber que uma key foi pressionada
  if Msg.message = wm_hotkey   then
  begin
    //faz a janela ativa ficar transparente, ou reaparecer se o id for 0
    hForeground := GetForegroundWindow;
    //wparam é o id da hotkey pressionada
    case Msg.wParam of
      0..9:		Transparente(byte(255-(Msg.wParam*25)), hForeground);
    end;
    Exit;
  end;

  if (Msg.message = WM_CANCELJOURNAL) and (JHook > 0)  then
    JHook := SetWindowsHookEx(WH_MOUSE_LL, @JournalProc, 0, 0);

  Funcao.MudarComEnter(Msg, Handled);
end;

procedure TfrmPrincipal.Transparente(Gral: byte; hw: THandle);
begin
  if (FLista.IndexOf(IntToStr(hw)) < 0) then
    FLista.Add(IntToStr(hw));
  if (Gral = 0) then
    setAlphaBlend(hw, false, false, 255, 0)
  else
    setAlphaBlend(hw, true, false, Gral, 0);
end;

procedure TfrmPrincipal.DecEspecial(var x: byte;qtd:byte=1);
begin
  if (x-qtd) <0 then
    x := 0
  else
    dec(x, qtd);
end;

procedure TfrmPrincipal.IncEspecial(var x: byte;qtd:byte=1);
begin
  if (x+qtd) > 255 then
    x := 255
  else
    inc(x, qtd);
end;

procedure TfrmPrincipal.InformaesdoSistema1Click(Sender: TObject);
begin

end;

//esta função usa a api do windows para deixar um handle semi-transparente. Foi inspirado em units do proprio delphi, procure dar uma olhada no que acontece dentro do source da classe form quando você seta o seu alphablend  pra true e dá um alphablendvalue pra ela
procedure SetAlphaBlend(hTransp: hwnd; semitransp, cortransp: boolean; niveltransp: byte; numcortransp: cardinal);
const
  cUseAlpha: array[Boolean] of Integer = (0, LWA_ALPHA);
  cUseColorKey: array[Boolean] of Integer = (0, LWA_COLORKEY);
var
  AStyle: Integer;
begin
  AStyle := GetWindowLong(htransp, GWL_EXSTYLE);
  SetWindowLong(htransp, GWL_EXSTYLE, AStyle or WS_EX_LAYERED);
  SetLayeredWindowAttributes(htransp, numcortransp, niveltransp, cUseAlpha[semitransp] or cUseColorKey[cortransp]);
end;
//Fim colocar os forms transparentes

procedure TfrmPrincipal.AplicaDireitosUsuarioNoForm(NumeroDoForm: Integer);
begin
  if Configuracao.UsuarioCodigo = 0 then
  begin
    IncluiBanco := True;
    ExcluiBanco := True;
  end else
  begin
    dtsConsulta := TSQLDataSet.Create(Self);
    dtsConsulta.CommandType := ctQuery;
    dtsConsulta.SQLConnection := DMSisgem.SQL_BDSisgem;

    dtsConsulta.Close;
    dtsConsulta.CommandText := 'SELECT * FROM USUARIOACESSO WHERE USUARIO = ' + IntToStr(frmPrincipal.Configuracao.UsuarioCodigo) +
      ' and TAG = ' + IntToStr(NumeroDoForm);
    dtsConsulta.Open;

    if dtsConsulta.FieldByName('INCLUSAO').Value = 1 then
      IncluiBanco := True else IncluiBanco := False;

    if dtsConsulta.FieldByName('ALTERACAO').Value = 0 then
      BancoNavegacao.BeforeEdit := NaoEditaBanco;

    if dtsConsulta.FieldByName('EXCLUSAO').Value = 1 then
      ExcluiBanco := True else ExcluiBanco := False;

    dtsConsulta.Free;
  end;
end;

procedure TfrmPrincipal.NaoEditaBanco(DataSet: TDataSet);
begin
  Abort;
end;

procedure TfrmPrincipal.ImpressaoBoletosExecute(Sender: TObject);
begin
  frmImpressaoBoletos := TfrmImpressaoBoletos.Create(Application);
  frmImpressaoBoletos.Show;
  ImpressaoBoletos.Enabled := false;
end;

procedure TfrmPrincipal.InsereLog(Operacao,Tela,Item: String);
var
  Trans: TTransactionDesc;
  dts_Log : TSQLDataSet;
begin
  dts_Log:=TSQLDataSet.Create(Self);
  dts_Log.CommandType := ctQuery;
  dts_Log.SQLConnection := DMSisgem.SQL_BDSisgem;
  Trans.TransactionID := HInstance;
  Trans.IsolationLevel := xilREADCOMMITTED;
  if not DMSisgem.SQL_BDSisgem.InTransaction then
    DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
  try
    dts_Log.Close;
    dts_Log.CommandText := 'insert into LOGOPERACOES (CDEMPRESA,CDUSUARIO,TELA,OPERACAO,ITEM,DATA,HORA) values(:cdEmpresa,:cdUsuario,:tela,:operacao,:item,:data,:hora)';
    dts_Log.ParamByName('cdEmpresa').asInteger:= frmPrincipal.Configuracao.EmpresaCodigo;
    dts_Log.ParamByName('cdUsuario').asInteger := frmPrincipal.Configuracao.UsuarioCodigo;
    dts_Log.ParamByName('tela').asString := Tela;
    dts_Log.ParamByName('operacao').asString := Operacao;
    dts_Log.ParamByName('item').asString := Item;
    dts_Log.ParamByName('data').AsSQLTimeStamp := DateTimeToSqlTimeStamp(Date);
    dts_Log.ParamByName('hora').AsTime := Time;
    dts_Log.ExecSQL;

    if DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.Commit(Trans);
  except
    if DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.Rollback(Trans);
  end;
  dts_Log.Free;
end;

procedure TfrmPrincipal.AbreServidorTcp;
var
  i, x: integer;
begin
  IdTCPServer.MaxConnections:= maxConnections;

  setLength(ledConnected,maxConnections);

  x:= ledListening.left + 45;//225;
  for i:= 0 to (maxConnections - 1) do begin
    ledConnected[i]:= TShape.create(frmPrincipal);
    with ledConnected[i] do begin
      parent:= frmPrincipal;
      height:= 8;
      width:= 20;
      top:= 41;
      left:= x;  inc(x,25);
      hint := 'Usuário conectado: Nenhum!';
      ShowHint := True;
      brush.color:= clOff;
    end; { do with ledConnected[i] }
  end; { for i:= 0 to (maxConnections - 1) }

  tmr_AtivaServidorTCP.Enabled := True;
end;

procedure TfrmPrincipal.LogaUsuarioNoSistema(CodigoNovo,CodigoAntigo:integer;NomeUsuario:String);
var
  Funcao: TFuncoes;
  Trans: TTransactionDesc;
begin
  DMSisgem.cds_UsuarioLogado.Open;
  DMSisgem.cds_UsuarioLogado.Filtered := true;
  DMSisgem.cds_UsuarioLogado.Filter := 'NOMECOMPUTADOR=''' + Funcao.NomeComputador + '''';

  if (not DMSisgem.cds_UsuarioLogado.isEmpty) and (JaEstavaLogado = False) then
  begin
    case MessageDlg('Foi detectado que o ' + Configuracao.NomeSoftware + ' já está sendo executado nesse computador !' + #13 +
      'Se houve queda de energia ou o sistema foi finalizado de maneira inexperada substitua o usuário anteriormente logado.' + #13 +
      'Caso deseja abrir outra instância do ' + Configuracao.NomeSoftware + ' logue como um novo usuário.' + #13 + #13 +
      'Deseja substituir o usuário logado?' + #13 + #13 +
      'Obs: Se essa é uma segunda instância do sistema, as funções de abrir chat com outro usuário e de enviar mensagens para outro usuário ficarão desabilitadas.', mtConfirmation, mbyesno, 0) of
      mryes:begin
        while not DMSisgem.cds_UsuarioLogado.eof do
        begin
          DMSisgem.cds_UsuarioLogado.delete;
        end;
        DMSisgem.cds_UsuarioLogado.Append;
        DMSisgem.cds_UsuarioLogadoCDFUNCIONARIO.value := CodigoNovo;
        DMSisgem.cds_UsuarioLogadoNOMEUSUARIO.value := NomeUsuario;
        DMSisgem.cds_UsuarioLogadoDATA.Value := DateTimetoSqlTimeStamp(Date);
        DMSisgem.cds_UsuarioLogadoHORA.Value := DateTimeToSqlTimeStamp(Time);
        DMSisgem.cds_UsuarioLogadoNOMECOMPUTADOR.Value := Funcao.NomeComputador;
        DMSisgem.cds_UsuarioLogado.Post;
      end;
      mrno:begin
        DMSisgem.cds_UsuarioLogado.Append;
        DMSisgem.cds_UsuarioLogadoCDFUNCIONARIO.value := CodigoNovo;
        DMSisgem.cds_UsuarioLogadoNOMEUSUARIO.value := NomeUsuario;
        DMSisgem.cds_UsuarioLogadoDATA.Value := DateTimetoSqlTimeStamp(Date);
        DMSisgem.cds_UsuarioLogadoHORA.Value := DateTimeToSqlTimeStamp(Time);
        DMSisgem.cds_UsuarioLogadoNOMECOMPUTADOR.Value := Funcao.NomeComputador;
        DMSisgem.cds_UsuarioLogado.Post;
      end;
    end;
  end else if JaEstavaLogado = False then           
  begin
    DMSisgem.cds_UsuarioLogado.Append;
    DMSisgem.cds_UsuarioLogadoCDFUNCIONARIO.value := CodigoNovo;
    DMSisgem.cds_UsuarioLogadoNOMEUSUARIO.value := NomeUsuario;
    DMSisgem.cds_UsuarioLogadoDATA.Value := DateTimetoSqlTimeStamp(Date);
    DMSisgem.cds_UsuarioLogadoHORA.Value := DateTimeToSqlTimeStamp(Time);
    DMSisgem.cds_UsuarioLogadoNOMECOMPUTADOR.Value := Funcao.NomeComputador;
    DMSisgem.cds_UsuarioLogado.Post;
  end else if JaEstavaLogado = True then
  begin
    DMSisgem.cds_UsuarioLogado.Filter := DMSisgem.cds_UsuarioLogado.Filter + ' AND CDFUNCIONARIO=' + inttostr(CodigoAntigo);
    DMSisgem.cds_UsuarioLogado.delete;
    DMSisgem.cds_UsuarioLogado.Append;
    DMSisgem.cds_UsuarioLogadoCDFUNCIONARIO.value := CodigoNovo;
    DMSisgem.cds_UsuarioLogadoNOMEUSUARIO.value := NomeUsuario;
    DMSisgem.cds_UsuarioLogadoDATA.Value := DateTimetoSqlTimeStamp(Date);
    DMSisgem.cds_UsuarioLogadoHORA.Value := DateTimeToSqlTimeStamp(Time);
    DMSisgem.cds_UsuarioLogadoNOMECOMPUTADOR.Value := Funcao.NomeComputador;
    DMSisgem.cds_UsuarioLogado.Post;
  end;
  Trans.TransactionID := HInstance;
  Trans.IsolationLevel := xilREADCOMMITTED;
  if not DMSisgem.SQL_BDSisgem.InTransaction then
    DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
  try
    DMSisgem.cds_UsuarioLogado.ApplyUpdates(0);
    DMSisgem.SQL_BDSisgem.Commit(Trans);
  except
    if DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.Rollback(Trans);
  end;
  DMSisgem.cds_UsuarioLogado.Filtered := False;
  DMSisgem.cds_UsuarioLogado.Filter := '';
  DMSisgem.cds_UsuarioLogado.Close;
end;


procedure TfrmPrincipal.VerificaSeFormTemFiltro;
begin
  dts_Filtro.CommandText := 'select * from FILTRO where CDEMPRESA = ' + inttostr(Configuracao.EmpresaCodigo) +
    ' and FORM = ''' + MDIChildren[0].Name + '''';
  cds_Filtro.Open;
  cdsSQLFormPadrao.Filter := 'FORM = ''' + MDIChildren[0].Name + '''';
  if cds_FiltroATIVO.Value = 'S' then
  begin
    NBFiltro.ImageIndex := 20;
    NBFiltro.Hint := 'Filtro Ativado!' + #13 + 'Filtro:' + #13 + cds_FiltroSQLAmiga.text + '|Permite filtrar os registros segundo critérios definidos por você';
    if BancoNavegacao.Active = True then
      MDIChildren[0].Caption := cdsSQLFormPadraoCAPTION.Value + ' - [Total : ' + inttostr(BancoNavegacao.recordcount) + '] - Filtro Ativo';
  end else
  begin
    NBFiltro.ImageIndex := 19;
    if cds_FiltroSQL.text <> '' then
      NBFiltro.Hint := 'Filtro Desativado!' + #13 + 'Filtro:' + #13 + cds_FiltroSQLAmiga.text + '|Permite filtrar os registros segundo critérios definidos por você'
    else NBFiltro.Hint := 'Filtro Desativado!' + #13 + 'Filtro:'+ 'Sem Filtro' + '|Permite filtrar os registros segundo critérios definidos por você';
    if BancoNavegacao.Active = True then
      MDIChildren[0].Caption := cdsSQLFormPadraoCAPTION.Value + ' - [Total : ' + inttostr(BancoNavegacao.recordcount) + ']';
  end;
  cds_Filtro.Close;
end;

procedure TfrmPrincipal.VisitaTecnicoExecute(Sender: TObject);
begin
  frmAgendaTecnico := TfrmAgendaTecnico.Create(Application);
  frmAgendaTecnico.Show;
  VisitaTecnico.Enabled := False;
end;

procedure TfrmPrincipal.VerificaFiltroForm(NomeForm:String; SQLFiltro:TSQLDataSet);
var
  Trans: TTransactionDesc;
begin
  Screen.Cursor := crSQLWait;
  cdsSQLFormPadrao.Filter := 'FORM = ''' + NomeForm + '''';
  if cdsSQLFormPadrao.IsEmpty then
  begin
    cdsSQLFormPadrao.Append;
    cdsSQLFormPadraoFORM.Value := NomeForm;
    cdsSQLFormPadraoSQL.text := SQLFiltro.CommandText;
    cdsSQLFormPadraoCAPTION.Value := Tform(Application.FindComponent(NomeForm)).Caption;
    cdsSQLFormPadrao.Post;
  end;
  dts_Filtro.CommandText := 'select * from FILTRO where CDEMPRESA = ' + inttostr(Configuracao.EmpresaCodigo) +
    ' and FORM = ''' + NomeForm + '''';
  cds_Filtro.Open;
  if cds_Filtro.IsEmpty then
  begin
    cds_Filtro.Append;
    cds_FiltroCDEMPRESA.Value := Configuracao.EmpresaCodigo;
    cds_FiltroFORM.Value := NomeForm;
    cds_FiltroATIVO.Value := 'N';
    cds_FiltroSQLAMIGA.text := '';
    cds_FiltroSQL.text := '';
    cds_Filtro.Post;
    Trans.TransactionID := HInstance;
    Trans.IsolationLevel := xilREADCOMMITTED;
    if not DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
    try
      cds_Filtro.ApplyUpdates(0);
      DMSisgem.SQL_BDSisgem.Commit(Trans);
    except
      if DMSisgem.SQL_BDSisgem.InTransaction then
        DMSisgem.SQL_BDSisgem.Rollback(Trans);
    end;
    NBFiltro.ImageIndex := 19;//19 Filtro Desativado  20 Filtro Ativado
  end else
  begin
    if cds_FiltroATIVO.Value = 'S' then
    begin
      SQLFiltro.CommandText := SQLFiltro.CommandText + ' AND ' + cds_FiltroSQL.text;
      NBFiltro.ImageIndex := 20;
    end else
    begin
      NBFiltro.ImageIndex := 19;
    end;
  end;
  cds_Filtro.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmPrincipal.ClicaMenuDeOrdenacao(Sender: TObject);
var
  Funcao: TFuncoes;
  Field: TField;
  Codigo: integer;
  Codigo2: String;
begin
  try
    Codigo := BancoNavegacao.Fields.Fields[0].Value;
    Field := BancoNavegacao.FieldByName(TMenuItem(Sender).Name);
    Funcao.OrdenaClientDataSet(BancoNavegacao,Field);
    TMenuItem(Sender).Checked := True;
    BancoNavegacao.Locate(BancoNavegacao.Fields.Fields[0].FieldName, VarArrayOf([Codigo]), [loPartialKey]);
  except
    try
      Codigo2 := BancoNavegacao.Fields.Fields[0].Value;
      Field := BancoNavegacao.FieldByName(TMenuItem(Sender).Name);
      Funcao.OrdenaClientDataSet(BancoNavegacao,Field);
      TMenuItem(Sender).Checked := True;
      BancoNavegacao.Locate(BancoNavegacao.Fields.Fields[0].FieldName, VarArrayOf([Codigo2]), [loPartialKey]);
    except

    end;
  end;
end;

procedure TfrmPrincipal.MontaMenuDeOrdenacao;
var
  I: Integer;
  NovoItem : TMenuItem;
begin
  //Para aparecer no Menu é preciso estar com a TAG = 1
  pmOrdenaCampos.Items.Clear;
  for I := 0 to frmPrincipal.MDIChildren[0].ComponentCount - 1 do
  begin
    if (frmPrincipal.MDIChildren[0].Components[i] is TField) and (TField(frmPrincipal.MDIChildren[0].Components[i]).Tag = 1) then
    begin
      NovoItem := TMenuItem.Create(frmPrincipal);
      NovoItem.RadioItem := True;
      NovoItem.OnClick := ClicaMenuDeOrdenacao;
      NovoItem.Caption := TField(frmPrincipal.MDIChildren[0].Components[i]).DisplayLabel;
      NovoItem.Name := TField(frmPrincipal.MDIChildren[0].Components[i]).FieldName;
      pmOrdenaCampos.Items.Add(NovoItem);
      NovoItem := nil;
    end;
  end;
  if pmOrdenaCampos.Items.Count > 0 then
    pmOrdenaCampos.Items.Items[0].Checked := True;
end;

procedure Tfrmprincipal.VerificaAcessoMenu(Usuario:String);
Var
  mtag, mpos ,mhelp: Integer;
begin
  DMSisgem.cds_UsuarioAcesso.Close;
  DMSisgem.cds_UsuarioAcesso.Params[0].AsString := Usuario;// usuario que esta entrando no sistema
  DMSisgem.cds_UsuarioAcesso.Open;
  mpos := 0;
  While mpos <= frmprincipal.ComponentCount-1 Do
  Begin
    If frmprincipal.Components[mpos] is TMenuItem then
    Begin
       mtag := TMenuItem(frmprincipal.Components[mpos]).Tag;
       mhelp := TMenuItem(frmprincipal.Components[mpos]).HelpContext;
       If (mtag > 99) and (mhelp <> 3) Then
       Begin
          If DMSisgem.cds_UsuarioAcesso.Locate('TAG',mtag,[loCaseInsensitive]) Then
			      TMenuItem(frmprincipal.Components[mpos]).enabled := true
          Else TMenuItem(frmprincipal.Components[mpos]).Enabled := False;
       End;
    End;
    Inc(mpos);
  End;
  DMSisgem.cds_UsuarioAcesso.Close;
end;


procedure Tfrmprincipal.MontaMenuRelatorio;
var
  I,P,R,MMPosicao,QtdPasta, QtdSubPasta, QtdRel: integer;
  MMTag: string;
  NovoItem : TMenuItem;
begin
  MMPosicao := 3;
  MMTag := '12';
  QtdPasta := 0;

  dts_RelPasta:=TSQLDataSet.Create(Self);
  dts_RelPasta.CommandType := ctQuery;

  dts_RelSubPasta:=TSQLDataSet.Create(Self);
  dts_RelSubPasta.CommandType := ctQuery;

  dts_Rel:=TSQLDataSet.Create(Self);
  dts_Rel.CommandType := ctQuery;

  dts_RelPasta.SQLConnection := DMSisgem.SQL_BDSisgem;
  dts_RelSubPasta.SQLConnection := DMSisgem.SQL_BDSisgem;
  dts_Rel.SQLConnection := DMSisgem.SQL_BDSisgem;

  //Inicio insere o menu relatorio padrao
  NovoItem := TMenuItem.Create(frmPrincipal);
  NovoItem.Caption := '&Relatórios';
  NovoItem.Tag := strtoint(MMTag);
  MM_Principal.items.Insert(3,NovoItem);
  NovoItem := nil;

  NovoItem := TMenuItem.Create(frmPrincipal);
  NovoItem.Action := GeradorRelatorio;
  MM_Principal.items[3].Insert(0,NovoItem);
  NovoItem := nil;

  NovoItem := TMenuItem.Create(frmPrincipal);
  NovoItem.Caption := '-';
  MM_Principal.items[3].Insert(1,NovoItem);
  NovoItem := nil;
  //fim insere o menu relatorio padrao

  //Inicio insere as pastas do relatório
  dts_RelPasta.Close;
  dts_RelPasta.CommandText :='select * from RELATORIOPASTA where CDPASTAMAE = :cdpastamae order by NOME';
  dts_RelPasta.ParamByName('cdpastamae').asString := MMTag;
  dts_RelPasta.Open;//ExecSQL(False);
  
  while not dts_RelPasta.eof do
  begin
    QtdPasta := QtdPasta + 1;
    dts_RelPasta.next;
  end;
  dts_RelPasta.First;

  for I := 2 to QtdPasta+1 do
  begin
    NovoItem := TMenuItem.Create(frmPrincipal);
    NovoItem.Caption := dts_RelPasta.FieldByName('NOME').asString;
    NovoItem.Hint := dts_RelPasta.FieldByName('DESCRICAO').asString;
    NovoItem.Tag := dts_RelPasta.FieldByName('CDPASTA').asInteger;
    NovoItem.HelpContext := 3;
    NovoItem.ImageIndex := 59;
    MM_Principal.Items[MMPosicao].Insert(I,NovoItem);
    NovoItem := nil;

    //Inicio insere as subpastas das pastas do relatório
    dts_RelSubPasta.Close;
    dts_RelSubPasta.CommandText :='select * from RELATORIOPASTA where CDPASTAMAE = :cdpastamae order by NOME';
    dts_RelSubPasta.ParamByName('cdpastamae').asString := dts_RelPasta.FieldByName('CDPASTA').asString;
    dts_RelSubPasta.Open;//ExecSQL(False);

    QtdSubPasta := 0;
    while not dts_RelSubPasta.eof do
    begin
      QtdSubPasta := QtdSubPasta + 1;
      dts_RelSubPasta.Next;
    end;
    dts_RelSubPasta.First;

    if QtdSubPasta = 0 then
      P := 0
    else
    begin
      for P := 0 to QtdSubPasta -1 do
      begin
        NovoItem := TMenuItem.Create(frmPrincipal);
        NovoItem.Caption := dts_RelSubPasta.FieldByName('NOME').asString;
        NovoItem.Hint := dts_RelSubPasta.FieldByName('DESCRICAO').asString;
        NovoItem.Tag := dts_RelSubPasta.FieldByName('CDPASTA').asInteger;
        NovoItem.HelpContext := 3;
        NovoItem.ImageIndex := 59;
        MM_Principal.Items[MMPosicao].Items[I].Insert(P,NovoItem);
        NovoItem := nil;

          //inicio insere os relatorios das subpastas
          dts_Rel.Close;
          dts_Rel.CommandText :='select * from RELATORIOARQUIVO where CDPASTAMAE = :cdpastamae order by NOME';
          dts_Rel.ParamByName('cdpastamae').asString := dts_RelSubPasta.FieldByName('CDPASTA').asString;
          dts_Rel.Open;//ExecSQL(False);

          QtdRel := 0;
          while not dts_Rel.eof do
          begin
            QtdRel := QtdRel + 1;
            dts_Rel.Next;
          end;
          dts_Rel.First;

          for R := 0 to QtdRel - 1 do
          begin
            NovoItem := TMenuItem.Create(frmPrincipal);
            NovoItem.Caption := dts_Rel.FieldByName('NOME').asString;
            NovoItem.Hint := dts_Rel.FieldByName('DESCRICAO').asString;
            NovoItem.Tag := dts_Rel.FieldByName('CDARQUIVO').asInteger;
            NovoItem.HelpContext := 2;
            NovoItem.ImageIndex := 58;
            NovoItem.OnClick := ClicaMenuRelatorio;
            MM_Principal.Items[MMPosicao].Items[I].Items[P].Insert(R,NovoItem);
            NovoItem := nil;
            dts_Rel.Next;
          end;
          //fim insere os relatorios das subpastas

        dts_RelSubPasta.Next;
      end;
      //fim insere as sub pastas das pastas do relatorio
    end;


    //inicio insere os relatorios das pastas
    dts_Rel.Close;
    dts_Rel.CommandText :='select * from RELATORIOARQUIVO where CDPASTAMAE = :cdpastamae order by NOME';
    dts_Rel.ParamByName('cdpastamae').asString := dts_RelPasta.FieldByName('CDPASTA').asString;
    dts_Rel.Open;//ExecSQL(False);

    QtdRel := 0;
    while not dts_Rel.eof do
    begin
      QtdRel := QtdRel + 1;
      dts_Rel.Next;
    end;
    dts_Rel.First;

    for R := P to QtdRel + (P-1) do
    begin
      NovoItem := TMenuItem.Create(frmPrincipal);
      NovoItem.Caption := dts_Rel.FieldByName('NOME').asString;
      NovoItem.Hint := dts_Rel.FieldByName('DESCRICAO').asString;
      NovoItem.Tag := dts_Rel.FieldByName('CDARQUIVO').asInteger;
      NovoItem.HelpContext := 2;
      NovoItem.ImageIndex := 58;
      NovoItem.OnClick := ClicaMenuRelatorio;
      MM_Principal.Items[MMPosicao].Items[I].Insert(R,NovoItem);
      NovoItem := nil;
      dts_Rel.Next;
    end;
    //fim insere os relatorios das pastas
    dts_RelPasta.Next;
  end;
  //Fim insere as pastas do relatório
  dts_RelPasta.close;
  dts_RelSubPasta.close;
  dts_Rel.close;

  dts_RelPasta.Free;
  dts_RelSubPasta.Free;
  dts_Rel.Free;
end;

procedure TfrmPrincipal.ClicaMenuRelatorio(Sender: TObject);
var
  Arquivo: String;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel.fr3';
  cds_relatorio.close;
  cds_relatorio.Params.ParamByName('arquivo').Value := inttostr(TMenuItem(Sender).Tag);
  cds_relatorio.Open;
  cds_relatorioarquivo.SaveToFile(Arquivo);
  cds_relatorio.close;
  frxPreview.LoadFromFile(Arquivo);
  try
    frxPreview.Variables['RazaoSocial']:= QuotedStr('');
    frxPreview.Variables['NomeFantasia']:= QuotedStr('');
    frxPreview.Variables['CNPJ']:= QuotedStr('');
    frxPreview.Variables['IE']:= QuotedStr('');
    frxPreview.Variables['Endereco']:= QuotedStr('');
    frxPreview.Variables['Numero']:= QuotedStr('');
    frxPreview.Variables['Bairro']:= QuotedStr('');
    frxPreview.Variables['CEP']:= QuotedStr('');
    frxPreview.Variables['Cidade']:= QuotedStr('');
    frxPreview.Variables['Uf']:= QuotedStr('');
    frxPreview.Variables['Telefone']:= QuotedStr('');
    frxPreview.Variables['Fax']:= QuotedStr('');
    frxPreview.Variables['EMail']:= QuotedStr('');
    frxPreview.Variables['CodigoEmpresa']:= QuotedStr(IntToStr(Configuracao.EmpresaCodigo));
    //TfrxPictureView(frxPreview.FindComponent('Logomarca')).LoadFromStream();
  except

  end;
  frxPreview.ShowReport;
end;

procedure Tfrmprincipal.VerificaBarraNavegacao;
begin
  if (MDIChildren[0].Tag = 3) or (MDIChildren[0].Tag = 5) then
  begin
    NPrimeiro.Enabled := false;
    NAnterior.Enabled := false;
    NProximo.Enabled := false;
    NUltimo.Enabled := false;
    NIncluir.Enabled := false;
    NExcluir.Enabled := false;
    NGravar.Enabled := true;
    NCancelar.Enabled := true;

    NBPrimeiro.Visible := false;
    NBAnterior.Visible := false;
    NBProximo.Visible := false;
    NBUltimo.Visible := false;
    NBAdicionar.Visible := false;
    NBExcluir.Visible := false;
    NBOrdem.Visible := false;
    NBFiltro.Visible := false;
    NBGravar.Visible := true;
    NBCancelar.Visible := true;
  end else
  begin
    NPrimeiro.Enabled := true;
    NAnterior.Enabled := true;
    NProximo.Enabled := true;
    NUltimo.Enabled := true;

    if IncluiBanco then
      NIncluir.Enabled := true
    else NIncluir.Enabled := False;

    if ExcluiBanco then
      NExcluir.Enabled := true
    else NExcluir.Enabled := False;
    
    NGravar.Enabled := false;
    NCancelar.Enabled := false;

    NBPrimeiro.Visible := true;
    NBAnterior.Visible := true;
    NBProximo.Visible := true;
    NBUltimo.Visible := true;
    if IncluiBanco then
      NBAdicionar.Visible := true
    else NBAdicionar.Visible := False;

    if ExcluiBanco then
      NBExcluir.Visible := true
    else NBExcluir.Visible := False;
    
    NBOrdem.Visible := true;
    NBFiltro.Visible := true;
    NBGravar.Visible := false;
    NBCancelar.Visible := false;
  end;

  if (MDIChildren[0].Name = 'frmCeps') then
  begin
    NBOrdem.Visible := false;
    NBFiltro.Visible := false;
  end else if (MDIChildren[0].Name = 'frmcontatos') or (MDIChildren[0].Name = 'frmLancamentosBancarios') or (MDIChildren[0].Name = 'frmTarefas') then
    NBFiltro.Visible := False;
end;

procedure TfrmPrincipal.LancBancarioExecute(Sender: TObject);
begin
  frmLancamentosBancarios := TfrmLancamentosBancarios.create(application);//cria o formulário dos bairros
  frmLancamentosBancarios.show;//abre o formulário
  LancBancario.Enabled := false;
  lancamentobancario.Enabled := false;
end;

procedure TfrmPrincipal.LancCaixaExecute(Sender: TObject);
begin
  frmLancamentosCaixa := TfrmLancamentosCaixa.create(application);//cria o formulário dos bairros
  frmLancamentosCaixa.show;//abre o formulário
  LancCaixa.Enabled := false;
  lancamentocaixa.Enabled := false;
end;

procedure TfrmPrincipal.LembretesExecute(Sender: TObject);
begin
  frmlembretedia := Tfrmlembretedia.create(application);
  frmlembretedia.ShowModal;
end;

procedure Tfrmprincipal.LerRecado;
begin
  {DMSisgem.cds_recado.Close;
  DMSisgem.dts_recado.CommandText := 'select * from AVISOS where CDUSUARIOPARA=' + inttostr(frmprincipal.Configuracao.UsuarioCodigo) + ' or CDUSUARIOPARA=0';
  DMSisgem.cds_recado.Open;
  if (not DMSisgem.cds_recado.IsEmpty) then
  begin
    frmrecado := Tfrmrecado.create(application);
    frmrecado.show;
    frmrecado.Top := 3;
    frmprincipal.Recado.Enabled := false;
  end;}
end;

procedure TfrmPrincipal.LoginExecute(Sender: TObject);
begin
  frmlogin := Tfrmlogin.create(Application);
  JaEstavaLogado := True;
  frmlogin.Showmodal;
end;

procedure TfrmPrincipal.LogOperacoesExecute(Sender: TObject);
begin
  frmLog := TfrmLog.Create(Application);
  frmLog.Show;
  LogOperacoes.Enabled := False;
end;

procedure TfrmPrincipal.ConciliacaoBancariaExecute(Sender: TObject);
begin
  frmConciliacaoBancaria := TfrmConciliacaoBancaria.Create(Application);
  frmConciliacaoBancaria.Show;
  ConciliacaoBancaria.Enabled := false;
end;

procedure TfrmPrincipal.ConciliacaoBancariaRetornoExecute(Sender: TObject);
begin
  frmConciliacaoBancariaRetorno := TfrmConciliacaoBancariaRetorno.Create(Application);
  frmConciliacaoBancariaRetorno.Show;
  ConciliacaoBancariaRetorno.Enabled := False;
end;

procedure TfrmPrincipal.ConferenciaEstoqueExecute(Sender: TObject);
begin
  frmContagemEstoque := TfrmContagemEstoque.Create(Application);
  frmContagemEstoque.show;
  ConferenciaEstoque.Enabled := False;
end;

procedure TfrmPrincipal.ConfigImpressoraExecute(Sender: TObject);
begin
  configurarimpressora.execute;
end;

procedure TfrmPrincipal.ConsultaProdutoVencimentoExecute(Sender: TObject);
begin
  frmConsultaProdutosVencidos := TfrmConsultaProdutosVencidos.Create(Application);
  frmConsultaProdutosVencidos.Show;
  ConsultaProdutoVencimento.Enabled := False;
end;

procedure TfrmPrincipal.ContaPagarCancelaExecute(Sender: TObject);
begin
  frmCancelamentoPagamentoContas := TfrmCancelamentoPagamentoContas.Create(Application);
  frmCancelamentoPagamentoContas.Show;
  ContaPagarCancela.Enabled := False;
end;

procedure TfrmPrincipal.ContaPagarDuplExecute(Sender: TObject);
begin
  frmDuplicacaoContas := TfrmDuplicacaoContas.Create(Application);
  frmDuplicacaoContas.CodigoForm := 1;
  frmDuplicacaoContas.Caption := 'Duplicação de Contas a Pagar';
  frmDuplicacaoContas.lbl_Titulo.Caption := 'Duplicação de Contas a Pagar';
  ContaPagarDupl.Enabled := False;
  frmDuplicacaoContas.Show;
end;

procedure TfrmPrincipal.ContapagarExecute(Sender: TObject);
begin
  frmcontaspagar := Tfrmcontaspagar.create(application);
  frmcontaspagar.show;
  Contapagar.Enabled := false;
  tbContaPagar.Enabled := false;
end;

procedure TfrmPrincipal.ContaPagarPagamento2Execute(Sender: TObject);
begin
  ContaPagarPagamento.Execute;
end;

procedure TfrmPrincipal.ContaPagarPagamentoExecute(Sender: TObject);
begin
  frmPagamentoContas := TfrmPagamentoContas.Create(Application);
  frmPagamentoContas.Show;
  ContaPagarPagamento.Enabled := false;
  ContaPagarPagamento2.Enabled := false;
end;

procedure TfrmPrincipal.ContaReceberCancelaExecute(Sender: TObject);
begin
  frmCancelamentoRecebimentoContas := TfrmCancelamentoRecebimentoContas.Create(Application);
  frmCancelamentoRecebimentoContas.Show;
  ContaReceberCancela.Enabled := False;
end;

procedure TfrmPrincipal.ContaReceberDuplExecute(Sender: TObject);
begin
  frmDuplicacaoContas := TfrmDuplicacaoContas.Create(Application);
  frmDuplicacaoContas.CodigoForm := 2;
  frmDuplicacaoContas.Caption := 'Duplicação de Contas a Receber';
  frmDuplicacaoContas.lbl_Titulo.Caption := 'Duplicação de Contas a Receber';
  ContaReceberDupl.Enabled := false;
  frmDuplicacaoContas.Show;
end;

procedure TfrmPrincipal.ContareceberExecute(Sender: TObject);
begin
  frmcontasreceber := Tfrmcontasreceber.create(application);
  frmcontasreceber.show;
  Contareceber.Enabled := false;
  tbContaReceber.Enabled := false;
end;

procedure TfrmPrincipal.ContaReceberRecebimento2Execute(Sender: TObject);
begin
  ContaReceberRecebimento.Execute;
end;

procedure TfrmPrincipal.ContaReceberRecebimentoExecute(Sender: TObject);
begin
  frmRecebimentoContas := TfrmRecebimentoContas.Create(Application);
  frmRecebimentoContas.Show;
  ContaReceberRecebimento.Enabled := False;
  ContaReceberRecebimento2.Enabled := False;
end;

procedure TfrmPrincipal.ContasPreviPagExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Pagar - Previsão';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Fornecedores';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Fornecedor';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 3;
  ContasPreviPag.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContapagar;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasPreviRecExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Receber - Previsão';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Clientes';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Cliente';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 7;
  ContasPreviRec.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContaReceber;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasRecebidasPagExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Pagar - Pagas';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Fornecedores';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Fornecedor';
  frmConsultaContasPgRc.cbTodasDatas.Caption := 'Mostrar contas com data de pagamento entre :';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.btnDados.visible := true;
  frmConsultaContasPgRc.CodigoForm := 4;
  ContasRecebidasPag.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContapagar;
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[6].Visible := false; //jurosdiariosperc
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[5].Visible := true; //datapagamento
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[10].Visible := false; //jurosmulta
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[11].Visible := false; //descontoextenso
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[8].Visible := true; //descontodado
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[9].Visible := true; //jurospago
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[13].Visible := false; //totalcalculo
  frmConsultaContasPgRc.cdsContaPagar.Fields.Fields[14].Visible := true; //totalpago
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasRecebidasRecExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Receber - Pagas';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Clientes';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Cliente';
  frmConsultaContasPgRc.cbTodasDatas.Caption := 'Mostrar contas com data de pagamento entre :';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 8;
  ContasRecebidasRec.enabled := false;
  frmConsultaContasPgRc.btnDados.visible := true;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContaReceber;
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[5].Visible := true; //datapagamento
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[7].Visible := false; //juros e multa
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[8].Visible := true; //desconto dado
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[9].Visible := true; //juros pago
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[11].Visible := true; //total
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[12].Visible := false; //total calculado
  frmConsultaContasPgRc.cdsContaReceber.Fields.Fields[2].DisplayWidth := 20;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasVencerPagExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Pagar - A Vencer';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Fornecedores';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Fornecedor';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 2;
  ContasVencerPag.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContapagar;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasVencerRecExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Receber - A Vencer';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Clientes';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Cliente';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 6;
  ContasVencerRec.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContaReceber;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasVencidasPagExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Pagar - Vencidas';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Fornecedores';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Fornecedor';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 1;
  ContasVencidasPag.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContapagar;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.ContasVencidasRecExecute(Sender: TObject);
begin
  frmConsultaContasPgRc := TfrmConsultaContasPgRc.create(Application);
  frmConsultaContasPgRc.Caption := 'Consulta de Contas a Receber - Vencidas';
  frmConsultaContasPgRc.cbTodas.caption := 'Contas de todos Clientes';
  frmConsultaContasPgRc.lbMostrarCliFor.caption := 'Apenas contas do Cliente';
  frmConsultaContasPgRc.lbl_consulta.caption := frmConsultaContasPgRc.Caption;
  frmConsultaContasPgRc.CodigoForm := 5;
  ContasVencidasRec.enabled := false;
  frmConsultaContasPgRc.gridContas.DataSource := frmConsultaContasPgRc.dsContaReceber;
  frmConsultaContasPgRc.show;
end;

procedure TfrmPrincipal.contatosetelefonesExecute(Sender: TObject);
begin
  frmcontatos := Tfrmcontatos.create(application);
  frmcontatos.show;
  Contatos.Enabled := false;
  contatosetelefones.Enabled := false;
end;

procedure TfrmPrincipal.ContatosExecute(Sender: TObject);
begin
  frmcontatos := Tfrmcontatos.create(application);
  frmcontatos.show;
  Contatos.Enabled := false;
  contatosetelefones.Enabled := false;
end;

procedure TfrmPrincipal.ControleTarefasExecute(Sender: TObject);
begin
  frmTarefas := TfrmTarefas.Create(Application);
  frmTarefas.show;
  ControleTarefas.enabled := false;
end;

procedure TfrmPrincipal.ControletelExecute(Sender: TObject);
begin
  frmChamadasTelefonicas := TfrmChamadasTelefonicas.Create(Application);
  frmChamadasTelefonicas.show;
  Controletel.enabled := false;
end;

procedure TfrmPrincipal.DicadiaExecute(Sender: TObject);
begin
  //dicadia.Enabled := false;
  frmdicadia := Tfrmdicadia.Create(application);
  frmdicadia.ShowModal;
  //frmdicadia.top := (imgfundo.Height - frmdicadia.Height) div 3;
end;

procedure TfrmPrincipal.EditaFiltro1Click(Sender: TObject);
begin
  frmFiltro := TfrmFiltro.Create(Application);
  frmFiltro.ShowModal;
end;

procedure TfrmPrincipal.EmissorNFeExecute(Sender: TObject);
begin
  if (FindWindow('TfrmPrincipalNFe',nil)>0) then
  begin
    MessageDlg('O Emissor de NFe já está em execução!', mtInformation, [mbok], 0);
  end else WinExec(PAnsiChar(AnsiString(ExtractFilePath(Application.ExeName) + 'NFe.exe ' + IntToStr(frmPrincipal.Configuracao.EmpresaCodigo) + ' ' + IntToStr(frmPrincipal.Configuracao.UsuarioCodigo)   + ' Vision')), SW_SHOW);
end;

procedure TfrmPrincipal.EmiteReciboRapidoExecute(Sender: TObject);
begin
  frmRecibos := TfrmRecibos.create(Application);
  frmRecibos.show;
  EmiteReciboRapido.enabled := false;
end;

procedure TfrmPrincipal.EmpresasExecute(Sender: TObject);
begin
  frmempresas := Tfrmempresas.create(application);//cria o formulário dos bairros
  frmempresas.show;//abre o formulário
  Empresas.Enabled := false;
end;

procedure TfrmPrincipal.EnviaEmailExecute(Sender: TObject);
begin
  frmEnviaEmail := TfrmEnviaEmail.Create(Application);
  frmEnviaEmail.ShowModal;
end;

procedure TfrmPrincipal.EnviarMensagemExecute(Sender: TObject);
begin
  frmEnviarMensagens := TfrmEnviarMensagens.Create(Application);
  frmEnviarMensagens.Show;
  EnviarMensagem.Enabled := False;
end;

procedure TfrmPrincipal.AcertoEstoqueExecute(Sender: TObject);
begin
  frmAcertosEstoque := TfrmAcertosEstoque.create(application);//cria o formulário dos bairros
  frmAcertosEstoque.show;//abre o formulário
  AcertoEstoque.Enabled := false;
end;

procedure TfrmPrincipal.emissorNFeGrandeExecute(Sender: TObject);
begin
  EmissorNFe.Execute;
end;

procedure TfrmPrincipal.AgendaCompExecute(Sender: TObject);
begin
  frmAgenda := TfrmAgenda.Create(Application);
  frmAgenda.Show;
  AgendaComp.Enabled := False;
  agendacompromisso.Enabled := False;
end;

procedure TfrmPrincipal.agendacompromissoExecute(Sender: TObject);
begin
  frmAgenda := TfrmAgenda.Create(Application);
  frmAgenda.Show;
  AgendaComp.Enabled := False;
  agendacompromisso.Enabled := False;
end;

procedure TfrmPrincipal.GeradorRelatorioExecute(Sender: TObject);
begin
  frmGeradorRelatorio := TfrmGeradorRelatorio.create(application);
  frmGeradorRelatorio.show;
  GeradorRelatorio.Enabled := false;
end;

procedure TfrmPrincipal.AlteracaoLoteContaReceberExecute(Sender: TObject);
begin
  frmContasReceberAlteraLote := TfrmContasReceberAlteraLote.Create(Application);
  frmContasReceberAlteraLote.show;
  AlteracaoLoteContaReceber.Enabled := False;
end;

procedure TfrmPrincipal.AlteracaoLoteExecute(Sender: TObject);
begin
  frmProdutosAlteracaoLote := TfrmProdutosAlteracaoLote.Create(Application);
  frmProdutosAlteracaoLote.Show;
  AlteracaoLote.Enabled := False;
end;

procedure TfrmPrincipal.AlteracaoLotePagarExecute(Sender: TObject);
begin
  frmContasPagarAlteraLote := TfrmContasPagarAlteraLote.Create(Application);
  frmContasPagarAlteraLote.show;
  AlteracaoLotePagar.Enabled := False;
end;

procedure TfrmPrincipal.AlteraempresaExecute(Sender: TObject);
begin
  if frmprincipal.MDIChildCount > 0 then
    Raise Exception.Create('Favor fechar todas as janelas antes de alternar entre as empresas.');
  frmalteraempresa := Tfrmalteraempresa.create(application);
  frmalteraempresa.show;
  Alteraempresa.Enabled := false;
end;

procedure TfrmPrincipal.alterasenhaExecute(Sender: TObject);
begin
  frmalterasenha := tfrmalterasenha.create(Application);
  frmalterasenha.show;
  alterasenha.Enabled := false;
end;

procedure TfrmPrincipal.BancoChequeBaixaExecute(Sender: TObject);
begin
  frmBaixaChequesRecebidos := TfrmBaixaChequesRecebidos.create(application);//cria o formulário dos bairros
  frmBaixaChequesRecebidos.show;//abre o formulário
  BancoChequeBaixa.Enabled := false;
end;

procedure TfrmPrincipal.BancoChequeRecebidoExecute(Sender: TObject);
begin
  frmchequesrecebidos := Tfrmchequesrecebidos.create(application);//cria o formulário dos bairros
  frmchequesrecebidos.show;//abre o formulário
  BancoChequeRecebido.Enabled := false;
end;

procedure TfrmPrincipal.BancoCompensacaoCancelaExecute(Sender: TObject);
begin
  frmCancelamentoBaixaLctosBancarios := TfrmCancelamentoBaixaLctosBancarios.create(application);//cria o formulário dos bairros
  frmCancelamentoBaixaLctosBancarios.show;//abre o formulário
  BancoCompensacaoCancela.Enabled := false;
end;

procedure TfrmPrincipal.BancoCompensacaoExecute(Sender: TObject);
begin
  frmBaixaLctosBancarios := TfrmBaixaLctosBancarios.create(application);//cria o formulário dos bairros
  frmBaixaLctosBancarios.show;//abre o formulário
  BancoCompensacao.Enabled := false;
end;

procedure TfrmPrincipal.BancoContaExecute(Sender: TObject);
begin
  frmContasBancarias := TfrmContasBancarias.create(application);//cria o formulário dos bairros
  frmContasBancarias.show;//abre o formulário
  BancoConta.Enabled := false;
end;

procedure TfrmPrincipal.BancoExecute(Sender: TObject);
begin
  frmbanco := Tfrmbanco.create(application);//cria o formulário dos bairros
  frmbanco.show;//abre o formulário
  Banco.Enabled := false;
end;

procedure TfrmPrincipal.BancoFechamentoExecute(Sender: TObject);
begin
  frmFechamentoBancario := TfrmFechamentoBancario.create(application);//cria o formulário dos bairros
  frmFechamentoBancario.show;//abre o formulário
  BancoFechamento.Enabled := false;
end;

procedure TfrmPrincipal.BancoHistoricoExecute(Sender: TObject);
begin
  frmbancohistorico := Tfrmbancohistorico.create(application);//cria o formulário dos bairros
  frmbancohistorico.show;//abre o formulário
  BancoHistorico.Enabled := false;
end;

procedure TfrmPrincipal.BarradeAtalhosRpidos1Click(Sender: TObject);
begin
  tb_botoes.Visible := not tb_botoes.Visible;
  SPM_PapeldeParedePopup.Items[5].Checked := tb_botoes.Visible;
end;

procedure TfrmPrincipal.CadastrofornecedorExecute(Sender: TObject);
begin
  frmfornecedor := Tfrmfornecedor.create(application);
  frmfornecedor.show;
  Cadastrofornecedor.Enabled := false;
end;

procedure TfrmPrincipal.caixaconfigExecute(Sender: TObject);
begin
  frmConfiguracoesCaixa := TfrmConfiguracoesCaixa.create(application);
  frmConfiguracoesCaixa.show;
  caixaconfig.Enabled := false;
end;

procedure TfrmPrincipal.CaixaContaExecute(Sender: TObject);
begin
  frmContasCaixa := TfrmContasCaixa.create(application);//cria o formulário dos bairros
  frmContasCaixa.show;//abre o formulário
  Caixaconta.Enabled := false;
end;

procedure TfrmPrincipal.CaixafechamentoExecute(Sender: TObject);
begin
  frmFechamentoCaixa := TfrmFechamentoCaixa.create(application);//cria o formulário dos bairros
  frmFechamentoCaixa.show;//abre o formulário
  CaixaFechamento.Enabled := false;
end;

procedure TfrmPrincipal.CalculadoraExecute(Sender: TObject);
begin
  frmcalculadora := Tfrmcalculadora.create(application);
  Calculadora.Enabled := false;
  frmcalculadora.show;
end;

procedure TfrmPrincipal.CalculaEstoqueMinimoExecute(Sender: TObject);
begin
  frmCalculoEstoqueMinimo := TfrmCalculoEstoqueMinimo.create(application);//cria o formulário
  frmCalculoEstoqueMinimo.show;//abre o formulário
  CalculaEstoqueMinimo.Enabled := false;
end;

procedure TfrmPrincipal.CalendarioExecute(Sender: TObject);
begin
  frmcalendario := Tfrmcalendario.create(application);
  frmcalendario.show;
  Calendario.enabled := false;
end;

procedure TfrmPrincipal.CartaoeconvenioExecute(Sender: TObject);
begin
  frmcartaoconvenio := Tfrmcartaoconvenio.create(application);//cria o formulário dos bairros
  frmcartaoconvenio.show;//abre o formulário
  Cartaoeconvenio.Enabled := false;
end;

procedure TfrmPrincipal.CartaoLancBaixaExecute(Sender: TObject);
begin
  frmbaixaCartoesCredito := TfrmbaixaCartoesCredito.Create(Application);
  frmbaixaCartoesCredito.Show;
  CartaoLancBaixa.Enabled := false;
end;

procedure TfrmPrincipal.CartaoLancExecute(Sender: TObject);
begin
  frmlancamentoscartoes := Tfrmlancamentoscartoes.create(application);//cria o formulário dos bairros
  frmlancamentoscartoes.show;//abre o formulário
  CartaoLanc.Enabled := false;
end;

procedure TfrmPrincipal.CedenteChequeExecute(Sender: TObject);
begin
  frmCedenteCheque := TfrmCedenteCheque.create(application);//cria o formulário dos bairros
  frmCedenteCheque.show;//abre o formulário
  CedenteCheque.Enabled := false;
end;

procedure TfrmPrincipal.Centralizado1Click(Sender: TObject);
begin
  imgfundo.Center := not imgfundo.Center;
  SPM_PapeldeParedePopup.Items[2].Checked := imgfundo.Center;
  imgfundo.visible := false;
  imgfundo.visible := true;
end;

procedure TfrmPrincipal.CentrocustoExecute(Sender: TObject);
begin
  frmcentrocusto := Tfrmcentrocusto.create(application);//cria o formulário dos bairros
  frmcentrocusto.show;//abre o formulário
  Centrocusto.Enabled := false;
end;

procedure TfrmPrincipal.CentroinformacaoclienteExecute(Sender: TObject);
begin
  frmlistaclientes := Tfrmlistaclientes.create(application);//cria o formulário dos bairros
  frmlistaclientes.show;//abre o formulário
  Centroinformacaocliente.Enabled := false;
end;

procedure TfrmPrincipal.CentroinformacaoestoqueExecute(Sender: TObject);
begin
  frmlistaprodutos := Tfrmlistaprodutos.create(application);//cria o formulário dos bairros
  frmlistaprodutos.show;//abre o formulário
  Centroinformacaoestoque.Enabled := false;
end;

procedure TfrmPrincipal.CentroinformacaofornecedorExecute(Sender: TObject);
begin
  frmlistafornecedores := Tfrmlistafornecedores.create(application);//cria o formulário dos bairros
  frmlistafornecedores.show;//abre o formulário
  Centroinformacaofornecedor.Enabled := false;
end;

procedure TfrmPrincipal.CepsExecute(Sender: TObject);
begin
  frmCeps := TfrmCeps.create(application);//cria o formulário dos usuarios
  frmCeps.show;//abre o formulário
  Ceps.Enabled := false;
end;

procedure TfrmPrincipal.ChatExecute(Sender: TObject);
begin
  frmConversar := TfrmConversar.Create(Application);
  frmConversar.Show;
  Chat.Enabled := false;
end;

procedure TfrmPrincipal.ChePreEmiConsExecute(Sender: TObject);
begin
  frmConsultaPreDatados := TfrmConsultaPreDatados.create(application);//cria o formulário dos bairros
  frmConsultaPreDatados.show;//abre o formulário
  ChePreEmiCons.Enabled := false;
end;

procedure TfrmPrincipal.ChequesuspeitoExecute(Sender: TObject);
begin
  frmChequesRoubados := TfrmChequesRoubados.Create(Application);
  frmChequesRoubados.Show;
  Chequesuspeito.Enabled := False;
end;

procedure TfrmPrincipal.ClasseEstoqueExecute(Sender: TObject);
begin
  frmclasse := Tfrmclasse.create(application);//cria o formulário de classe
  frmclasse.show; //abre o formulário
  ClasseEstoque.Enabled := false;
end;

procedure TfrmPrincipal.ClasseExecute(Sender: TObject);
begin
  frmclasse := Tfrmclasse.create(application);//cria o formulário de classe
  frmclasse.show; //abre o formulário
  Classe.Enabled := false;
end;

procedure TfrmPrincipal.ClasseFornecedorExecute(Sender: TObject);
begin
  frmclasse := Tfrmclasse.create(application);//cria o formulário de classe
  frmclasse.show; //abre o formulário
  ClasseFornecedor.Enabled := false;
end;

procedure TfrmPrincipal.CliBairroExecute(Sender: TObject);
begin
  frmbairros := Tfrmbairros.create(application);//cria o formulário dos bairros
  frmbairros.show;//abre o formulário
  CliBairro.Enabled := false;
end;

procedure TfrmPrincipal.ClienteExecute(Sender: TObject);
begin
  frmcliente := Tfrmcliente.create(application);
  frmcliente.show;
  Cliente.Enabled := false;
end;

procedure TfrmPrincipal.CliLimiteExecute(Sender: TObject);
begin
  frmlimitecliente := Tfrmlimitecliente.create(application);//cria o formulário de limite de cliente
  frmlimitecliente.show; //abre o formulário
  Clilimite.Enabled := false;
end;

procedure TfrmPrincipal.FabricanteExecute(Sender: TObject);
begin
  frmfabricante := Tfrmfabricante.create(application);//cria o formulário dos bairros
  frmfabricante.show;//abre o formulário
  Fabricante.Enabled := false;
end;

procedure TfrmPrincipal.FamiliaExecute(Sender: TObject);
begin
  frmfamilias := tfrmfamilias.create(application);
  frmfamilias.show;
  Familia.Enabled := false;
end;

procedure TfrmPrincipal.FechaComESCExecute(Sender: TObject);
begin
  try
    if (frmprincipal.MDIChildCount > 0) AND (MDIChildren[0].Name <> 'frmNavegacao') and (MDIChildren[0].Name <> 'frmAtalhoRapido') then
      frmprincipal.MDIChildren[0].close;
  except

  end;
end;

procedure TfrmPrincipal.FecharExecute(Sender: TObject);
begin
  close;
end;

procedure TfrmPrincipal.FluxoCaixaExecute(Sender: TObject);
begin
  frmFluxo := TfrmFluxo.Create(Application);
  FluxoCaixa.Enabled := False;
  frmFluxo.Show;
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
var
  i,j,a:integer;
  Texto: string;
  Funcao: TFuncoes;
  Trans: TTransactionDesc;
begin
  if frmprincipal.MDIChildCount > 0 then
  begin
    if frmprincipal.MDIChildCount = 1 then
      Texto := 'A janela '
    else Texto := 'As ' + inttostr(frmprincipal.MDIChildCount) + ' janelas estão abertas:' + #13;
    for i:=0 to frmprincipal.MDIChildCount -1 do
    begin
      Texto := Texto + frmprincipal.MDIChildren[i].Caption + #13;
    end;
    if frmprincipal.MDIChildCount = 1 then
      Texto := Texto + 'está aberta, deseja finalizar o ' + Configuracao.NomeSoftware + ' mesmo assim?'
    else Texto := Texto + 'deseja finalizar o ' + Configuracao.NomeSoftware + ' mesmo assim?';
  end else Texto := 'Deseja realmente sair do ' + Configuracao.NomeSoftware + '?';

  if MessageDlg(Texto, mtConfirmation, mbyesno, 0) = mryes then
  begin
    try
    //  DMSisgem.cds_configlocal.Open;
   //   if DMSisgem.cds_configlocalBACKUPSAIDA.AsString = 'S' then
      begin
    //    frmBackup := TfrmBackup.create(Application);
    //    frmBackup.Caption := 'Backup do ' + Configuracao.NomeSoftware;
    //    frmBackup.ShowModal;
      end;

      frmPrincipal.InsereLog('Executou','Login','Desconectou do ' + Configuracao.NomeSoftware);

      if DMSisgem.SQL_BDSisgem.Connected then
      begin
        DMSisgem.cds_empresa.Close;
        DMSisgem.cds_configlocal.Close;
        DMSisgem.cds_configglobal.Close;
        DMSisgem.cds_UsuarioLogado.Open;
        DMSisgem.cds_UsuarioLogado.Filtered := True;
        DMSisgem.cds_UsuarioLogado.Filter := 'CDFUNCIONARIO=' + inttostr(Configuracao.UsuarioCodigo) + ' AND NOMECOMPUTADOR=''' + Funcao.NomeComputador + '''';
        DMSisgem.cds_UsuarioLogado.Delete;
        Trans.TransactionID := HInstance;
        Trans.IsolationLevel := xilREADCOMMITTED;
        if not DMSisgem.SQL_BDSisgem.InTransaction then
          DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
        try
          DMSisgem.cds_UsuarioLogado.ApplyUpdates(0);
          DMSisgem.SQL_BDSisgem.Commit(Trans);
        except
          if DMSisgem.SQL_BDSisgem.InTransaction then
            DMSisgem.SQL_BDSisgem.Rollback(Trans);
        end;
        DMSisgem.SQL_BDSisgem.Close;
      end;
      FH_HintdoSistema.Free;
    except

    end;
  end else abort;

  //inicio coloca os forms transparentes
      //desregistra as hotkeys
      for a := 0 to 9 do
        UnregisterHotKey(Handle, i);

      //descarrega a hook proc
      UnhookWindowsHookEx(JHook);
      JHook := 0;

      //volta ao normal todas as janelas
      for j := 0 to FLista.Count-1 do
      begin
        setAlphaBlend(strtoint(FLista.Strings[j]), true, false, 255, 0);
        setAlphaBlend(strtoint(FLista.Strings[j]), false, false, 255, 0);
      end;
  //fim coloca os forms transparentes
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  i:integer;
begin
  for i:= 0 to (maxConnections - 1) do begin
    with ledConnected[i] do begin
      if brush.color = clOn then
      begin
        IdTCPClient.IOHandler.WriteLn('07');//Encerra Chat
      end;
      while ledConnected[i].Brush.Color = clOn do
      begin

      end;
    end; { do with ledConnected[i] }
  end;
  idTcpServer.Active:= false;
  ledListening.Brush.Color:= clOff;
  application.processMessages;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
var
  Funcao: Tfuncoes;
  i: Integer;
begin
  //coloca os forms transparentes
    //mantemos na memoria uma lista dos handles que tiveram sua transparencia alterada, para podermos voltar ao normal quando se sair do aplicativo
    FLista := TStringList.Create;
    //inicia o hook do evento do scroll do mouse, usando um ponteiro para a hookproc que criamos e a constante de hookproc WH_MOUSE_LL que não está documentada nas units do delphi
    JHook := SetWindowsHookEx(WH_MOUSE_LL, @JournalProc, hInstance, 0);
    //define o evento OnMessage com a procedure Mensagem
    Application.OnMessage := Mensagem;
    FTransp := 0;
    //registra 10 hotkeys, de ctrl+shift 0.. até 9   (i é o id da hotkey e 48+i são os codigos ascii das teclas numericas do teclado normal)
    for i := 0 to 9 do
      RegisterHotKey(Handle, i, MOD_CONTROL or MOD_SHIFT, 48+i);
  //fim coloca os forms transparentes
  
  CodigoMenuForm := 0;
  FH_HintdoSistema := TFlatHint.Create(frmprincipal);
  FH_HintdoSistema.ColorArrowBackground := $00FBC4AE;
  FST_Tamanhoform.IniFileName := extractfilepath(application.exename) + 'config.ini';
  frxPreview.IniFile := extractfilepath(application.exename) + 'config.ini';
  FST_Tamanhoform.Active := true;
  Application.OnHint := MostraHint;//atribui o hint para a procedure
  //Application.OnMessage := Funcao.MudarComEnter;
  Configuracao.Versao := '2011';
  Configuracao.NomeSoftware := 'Vision 2011';
  Configuracao.SloganSoftware := 'Sistema de Gestão Empresarial';
  JaEstavaLogado := False;
  ChamarChatAtivo := False;
  IncluiBanco := True;
  ExcluiBanco := True;
end;

procedure TfrmPrincipal.FormDestroy(Sender: TObject);
begin
  FLista.Free;
end;

procedure Tfrmprincipal.MostraHint(Sender: TObject);
begin
  StB_Principal.Panels[0].text := Application.Hint;//joga o hint para aparecer no statusbar
end;

procedure TfrmPrincipal.MotivoExecute(Sender: TObject);
begin
  frmAgendaTecnicoMotivo := TfrmAgendaTecnicoMotivo.Create(Application);
  frmAgendaTecnicoMotivo.Show;
  Motivo.Enabled := False;
end;

procedure TfrmPrincipal.MovEstoqueExecute(Sender: TObject);
begin
  frmMovimentoEstoque := TfrmMovimentoEstoque.Create(Application);
  frmMovimentoEstoque.Show;
  MovEstoque.Enabled := False;
end;

procedure TfrmPrincipal.MudaraFonte1Click(Sender: TObject);
begin
  fontdialog1.Font := lbldiasemana.Font;
  fontdialog1.Execute;
  lbldiasemana.Font := fontdialog1.Font;
  lbldiasemana.Left := imgfundo.Width - (lbldiasemana.width + 8);
  lbldiasemana.Top := StB_Principal.top - (lbldiasemana.Height + 5);
  frmprincipal.Width := frmprincipal.Width + 1;
  frmprincipal.Width := frmprincipal.Width - 1;
end;

procedure TfrmPrincipal.NAnteriorExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Prior;
  except

  end;
end;

procedure TfrmPrincipal.NaturezaoperacaoExecute(Sender: TObject);
begin
  frmnaturezaoperacao := tfrmnaturezaoperacao.create(application);
  frmnaturezaoperacao.show;
  Naturezaoperacao.Enabled := false;
end;

procedure TfrmPrincipal.NBAdicionarExecute(Sender: TObject);
begin
  NIncluirExecute(Sender);
end;

procedure TfrmPrincipal.NBAnteriorExecute(Sender: TObject);
begin
  NAnteriorExecute(Sender);
end;

procedure TfrmPrincipal.NBCancelarExecute(Sender: TObject);
begin
  NCancelarExecute(Sender);
end;

procedure TfrmPrincipal.NBExcluirExecute(Sender: TObject);
begin
  NExcluirExecute(Sender);
end;

procedure TfrmPrincipal.NBFiltroExecute(Sender: TObject);
var
  Trans: TTransactionDesc;
begin
  if NBFiltro.ImageIndex = 20 then //Filtro Ativado
  begin
    cdsSQLFormPadrao.Filter := 'FORM = ''' + MDIChildren[0].Name + '''';
    BancoNavegacao.Close;
    TSQLDataSet(MDIChildren[0].FindComponent('dts' + Copy(BancoNavegacao.Name,4,150))).CommandText :=
      cdsSQLFormPadraoSQL.text;
    BancoNavegacao.Open;
    dts_Filtro.CommandText := 'select * from FILTRO where CDEMPRESA = ' + inttostr(Configuracao.EmpresaCodigo) +
      ' and FORM = ''' + MDIChildren[0].Name + '''';
    cds_Filtro.Open;
    cds_Filtro.Edit;
    cds_FiltroATIVO.Value := 'N';
    cds_Filtro.Post;
    Trans.TransactionID := HInstance;
    Trans.IsolationLevel := xilREADCOMMITTED;
    if not DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
    try
      cds_Filtro.ApplyUpdates(0);
      DMSisgem.SQL_BDSisgem.Commit(Trans);
    except
      if DMSisgem.SQL_BDSisgem.InTransaction then
        DMSisgem.SQL_BDSisgem.Rollback(Trans);
    end;
    NBFiltro.ImageIndex := 19;
    MDIChildren[0].Caption := cdsSQLFormPadraoCAPTION.Value + ' - [Total : ' + inttostr(BancoNavegacao.recordcount) + ']';
    cds_Filtro.Close;
  end else if NBFiltro.ImageIndex = 19 then//Filtro Desativado
  begin
    dts_Filtro.CommandText := 'select * from FILTRO where CDEMPRESA = ' + inttostr(Configuracao.EmpresaCodigo) +
      ' and FORM = ''' + MDIChildren[0].Name + '''';
    cds_Filtro.Open;
    if cds_FiltroSQL.text = '' then //quer ativar mas nao tem filtro, entao abre para gravar filtro
    begin
      cds_Filtro.Close;
      frmFiltro := TfrmFiltro.Create(Application);
      frmFiltro.ShowModal;
    end else //quer ativar e tem filtro, ai ativa
    begin
      BancoNavegacao.Close;
      cdsSQLFormPadrao.Filter := 'FORM = ''' + MDIChildren[0].Name + '''';
      TSQLDataSet(MDIChildren[0].FindComponent('dts' + Copy(BancoNavegacao.Name,4,150))).CommandText :=
        cdsSQLFormPadraoSQL.text +
        ' AND ' + cds_filtroSQL.text;
      BancoNavegacao.Open;
      cds_Filtro.Edit;
      cds_FiltroATIVO.text := 'S';
      cds_Filtro.Post;
      Trans.TransactionID := HInstance;
      Trans.IsolationLevel := xilREADCOMMITTED;
      if not DMSisgem.SQL_BDSisgem.InTransaction then
        DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
      try
        cds_Filtro.ApplyUpdates(0);
        DMSisgem.SQL_BDSisgem.Commit(Trans);
      except
        if DMSisgem.SQL_BDSisgem.InTransaction then
          DMSisgem.SQL_BDSisgem.Rollback(Trans);
      end;
      NBFiltro.ImageIndex := 20;
      MDIChildren[0].Caption := cdsSQLFormPadraoCAPTION.Value + ' - [Total : ' + inttostr(BancoNavegacao.recordcount) + '] - Filtro Ativo';
      cds_Filtro.Close;
    end;
  end;
end;

procedure TfrmPrincipal.NBGravarExecute(Sender: TObject);
begin
  NGravarExecute(Sender);
end;

procedure TfrmPrincipal.NBOrdemExecute(Sender: TObject);
var
  I: integer;
begin
  for I := 0 to pmOrdenaCampos.Items.Count - 1 do
  begin
    if pmOrdenaCampos.Items.Items[i].Checked then
    begin
      pmOrdenaCampos.Items.Items[i].Click;
      Break;
    end;
  end;   

end;

procedure TfrmPrincipal.NBPrimeiroExecute(Sender: TObject);
begin
  NPrimeiroExecute(Sender);
end;

procedure TfrmPrincipal.NBProximoExecute(Sender: TObject);
begin
  NProximoExecute(Sender);
end;

procedure TfrmPrincipal.NBUltimoExecute(Sender: TObject);
begin
  NUltimoExecute(Sender);
end;

procedure TfrmPrincipal.NCancelarExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Cancel;
  except

  end;
end;

procedure TfrmPrincipal.NExcluirExecute(Sender: TObject);
begin
  try
    if MessageDlg('Deseja realmente apagar?', mtWarning, mbyesno, 0) = mryes then
    begin
      BancoNavegacao.Delete;
    end;
  except

  end;
end;

procedure TfrmPrincipal.NGravarExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Post;
  except

  end;
end;

procedure TfrmPrincipal.NIncluirExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Append;
  except

  end;
end;

procedure TfrmPrincipal.NovoCadastroExecute(Sender: TObject);
begin
  if CodigoNovoCadastro <> '' then
  begin
    if CodigoNovoCadastro = 'ProdClasse' then
      Classe.Execute
    else if CodigoNovoCadastro = 'ProdFamilia' then
      Familia.Execute
    else if CodigoNovoCadastro = 'ProdGrupo' then
      Grupo.Execute
    else if CodigoNovoCadastro = 'ProdSubGrupo' then
      SubGrupos.Execute
    else if CodigoNovoCadastro = 'ProdFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'ProdFabricante' then
      Fabricante.Execute
    else if CodigoNovoCadastro = 'AgentaTecFuncionario' then
      Funcionario.Execute
    else if CodigoNovoCadastro = 'AgentaTecCliente' then
      Cliente.Execute
    else if CodigoNovoCadastro = 'AgendaTecMotivo' then
      Motivo.Execute
    else if CodigoNovoCadastro = 'BaixaCartaoCartao' then
      CartaoLanc.Execute
    else if CodigoNovoCadastro = 'BaixaCartaoConta' then
      BancoConta.Execute
    else if CodigoNovoCadastro = 'BaixaChequeBanco' then
      Banco.Execute
    else if CodigoNovoCadastro = 'BaixaChequeConta' then
      BancoConta.Execute
    else if CodigoNovoCadastro = 'BaixaLctoBancoConta' then
      BancoConta.Execute
    else if CodigoNovoCadastro = 'CancelaLctoBancConta' then
      BancoConta.Execute
    else if CodigoNovoCadastro = 'CancelaPgtoContaFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'CancelaRecContaCliente' then
      Cliente.Execute
    else if CodigoNovoCadastro = 'ChamadaTelFuncionario' then
      Funcionario.Execute
    else if CodigoNovoCadastro = 'ChequeRecBanco' then
      Banco.Execute
    else if CodigoNovoCadastro = 'ChequeRecVendedor' then
      Funcionario.Execute
    else if CodigoNovoCadastro = 'ChequeRecCedente' then
      CedenteCheque.Execute
    else if CodigoNovoCadastro = 'ChequeRoubadoBanco' then
      Banco.Execute
    else if CodigoNovoCadastro = 'ClienteClasse' then
      Classe.Execute
    else if CodigoNovoCadastro = 'ClienteVendedor' then
      Funcionario.Execute
    else if CodigoNovoCadastro = 'ClientePlanoPgto' then
      PlanoPagamento.Execute
    else if CodigoNovoCadastro = 'ClienteTransportadora' then
      Transportadora.Execute
    else if CodigoNovoCadastro = 'ClienteRota' then
      Rotas.Execute
    else if CodigoNovoCadastro = 'ClienteConjugueProfissao' then
      Profissoes.Execute
    else if CodigoNovoCadastro = 'ContaBanco' then
      Banco.Execute
    else if CodigoNovoCadastro = 'ContaPagarContaCaixa' then
      CaixaConta.Execute
    else if CodigoNovoCadastro = 'ContaPagarCentroCusto' then
      CentroCusto.Execute
    else if CodigoNovoCadastro = 'ContaPagarFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'ContaReceberContaCaixa' then
      CaixaConta.Execute
    else if CodigoNovoCadastro = 'ContaReceberCentroCusto' then
      CentroCusto.Execute
    else if CodigoNovoCadastro = 'ContaReceberCliente' then
      Cliente.Execute
    else if CodigoNovoCadastro = 'FechaBancoConta' then
      BancoConta.Execute
    else if CodigoNovoCadastro = 'FornecedorClasse' then
      Classe.Execute
    else if CodigoNovoCadastro = 'FornecedorBanco' then
      Banco.Execute
    else if CodigoNovoCadastro = 'LancaImpostoVeiculo' then
      FrotaVeiculo.Execute
    else if CodigoNovoCadastro = 'LancInfracaoVeiculo' then
      FrotaVeiculo.Execute
    else if CodigoNovoCadastro = 'LancFrotaMotorista' then
      Funcionario.Execute
    else if CodigoNovoCadastro = 'LancInfracaoCodInfracao' then
      FrotaInfracao.Execute
    else if CodigoNovoCadastro = 'FrotaMotoristaVeiculo' then
      FrotaVeiculo.Execute
    else if CodigoNovoCadastro = 'FrotaPneuFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'FrotaVeiculoModelo' then
      FrotaModelo.Execute
    else if CodigoNovoCadastro = 'FrotaVeiculoTipoVeiculo' then
      FrotaTipoVeiculo.Execute
    else if CodigoNovoCadastro = 'FrotaVeiculoTipoCarroceria' then
      FrotaTipoCarroceria.Execute
    else if CodigoNovoCadastro = 'FrotaVeiculoTipoComb' then
      FrotaCombustivel.Execute
    else if CodigoNovoCadastro = 'FrotaVeiculoManutencao' then
      FrotaPlanoManutencao.Execute
    else if CodigoNovoCadastro = 'FuncionarioProfissao' then
      Profissoes.Execute
    else if CodigoNovoCadastro = 'FuncionarioRota' then
      Rotas.Execute
    else if CodigoNovoCadastro = 'LancaFreteFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'LancaFreteContaCaixa' then
      CaixaConta.Execute
    else if CodigoNovoCadastro = 'LancBancarioContaCaixa' then
      CaixaConta.Execute
    else if CodigoNovoCadastro = 'LancBancarioCentroCusto' then
      Centrocusto.Execute
    else if CodigoNovoCadastro = 'LancamentoCaixaContaCaixa' then
      CaixaConta.Execute
    else if CodigoNovoCadastro = 'LancamentoCaixaCentroCusto' then
      CentroCusto.Execute
    else if CodigoNovoCadastro = 'LancamentoCartaoCartao' then
      CartaoLanc.Execute
    else if CodigoNovoCadastro = 'LancamentoCartaoCentroCusto' then
      CentroCusto.Execute
    else if CodigoNovoCadastro = 'MovEstoqueCentroCusto' then
      CentroCusto.Execute
    else if CodigoNovoCadastro = 'MovEstoqueNaturezaOperacao' then
      Naturezaoperacao.Execute
    else if CodigoNovoCadastro = 'MovEstoqueProduto' then
      Produtos.Execute
    else if CodigoNovoCadastro = 'MovEstoqueCliente' then
      Cliente.Execute
    else if CodigoNovoCadastro = 'MovEstoqueFornecedor' then
      Cadastrofornecedor.Execute
    else if CodigoNovoCadastro = 'MovEstoqueTransportadora' then
      Transportadora.Execute
    else if CodigoNovoCadastro = 'PedidoFornecedor' then
      CadastroFornecedor.Execute
    else if CodigoNovoCadastro = 'PedidoTransportadora' then
      Transportadora.Execute
    else if CodigoNovoCadastro = 'PedidoProduto' then
      Produtos.Execute
    else if CodigoNovoCadastro = 'PedidoCentroCusto' then
      CentroCusto.Execute;
  end;
end;

procedure TfrmPrincipal.NPrimeiroExecute(Sender: TObject);
begin
  try
    BancoNavegacao.First;
  except

  end;
end;

procedure TfrmPrincipal.NProximoExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Next;
  except

  end;
end;

procedure TfrmPrincipal.NUltimoExecute(Sender: TObject);
begin
  try
    BancoNavegacao.Last;
  except

  end;
end;

procedure TfrmPrincipal.ObservacoesExecute(Sender: TObject);
begin
  frmObservacoesMovimento := TfrmObservacoesMovimento.create(application);
  frmObservacoesMovimento.show;
  Observacoes.Enabled := false;
end;

procedure TfrmPrincipal.OrcamentoCondicionalExecute(Sender: TObject);
begin
  frmOrcamentos := TfrmOrcamentos.Create(Application);
  frmOrcamentos.Show;
  OrcamentoCondicional.Enabled := False;
end;

procedure TfrmPrincipal.PDVExecute(Sender: TObject);
begin
  WinExec(PAnsiChar(AnsiString(ExtractFilePath(Application.ExeName) + 'VisionPDV.exe' + ' ' + IntToStr(frmPrincipal.Configuracao.EmpresaCodigo) + ' ' + IntToStr(frmPrincipal.Configuracao.UsuarioCodigo) + ' ' + frmPrincipal.Configuracao.UsuarioNome)), SW_SHOW);
end;

procedure TfrmPrincipal.PedidoFornecedorExecute(Sender: TObject);
begin
  frmPedidos := TfrmPedidos.Create(Application);
  frmPedidos.Show;
  PedidoFornecedor.Enabled := False;
end;

procedure TfrmPrincipal.PlanoPagamentoExecute(Sender: TObject);
begin
  frmplanopagamento := Tfrmplanopagamento.create(application);//cria o formulário dos bairros
  frmplanopagamento.show;//abre o formulário
  PlanoPagamento.Enabled := false;
end;

procedure TfrmPrincipal.pnl_fotoResize(Sender: TObject);
begin
  application.processmessages;
end;

procedure TfrmPrincipal.ProdutosExecute(Sender: TObject);
begin
  frmprodutos := tfrmprodutos.create(application);
  frmprodutos.show;
  Produtos.Enabled := false;
end;

procedure TfrmPrincipal.ProfissoesExecute(Sender: TObject);
begin
  frmprofissao := Tfrmprofissao.create(application);//cria o formulário de classe
  frmprofissao.show; //abre o formulário
  Profissoes.Enabled := false;
end;

procedure TfrmPrincipal.Proporcional1Click(Sender: TObject);
begin
  imgfundo.Proportional := not imgfundo.Proportional;
  SPM_PapeldeParedePopup.Items[1].Checked := imgfundo.Proportional;
  imgfundo.visible := false;
  imgfundo.Visible := true;
end;

procedure TfrmPrincipal.RapidViewExecute(Sender: TObject);
begin
  frmAgendaMensalResumo := TfrmAgendaMensalResumo.create(application);
  RapidView.Enabled := false;
  frmAgendaMensalResumo.showmodal;
end;

procedure TfrmPrincipal.ReajustePrecoExecute(Sender: TObject);
begin
  frmReajustePreco := TfrmReajustePreco.create(application);//cria o formulário
  frmReajustePreco.show;//abre o formulário
  ReajustePreco.Enabled := false;
end;

procedure TfrmPrincipal.RegistrarExecute(Sender: TObject);
begin
  frmregistro := Tfrmregistro.Create(application);
  frmregistro.ShowModal;
end;

procedure TfrmPrincipal.RenegociaContaPagarExecute(Sender: TObject);
begin
  frmContasPagarRenegociacao := TfrmContasPagarRenegociacao.Create(Application);
  frmContasPagarRenegociacao.show;
  RenegociaContaPagar.enabled := false;
end;

procedure TfrmPrincipal.RenegociaContaReceberExecute(Sender: TObject);
begin
  frmContasReceberRenegociacao := TfrmContasReceberRenegociacao.Create(Application);
  frmContasReceberRenegociacao.show;
  RenegociaContaReceber.enabled := false;
end;

procedure TfrmPrincipal.RotasExecute(Sender: TObject);
begin
  frmrotas := Tfrmrotas.create(application);//cria o formulário dos bairros
  frmrotas.show;//abre o formulário
  Rotas.Enabled := false;
end;

procedure TfrmPrincipal.sair2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmPrincipal.sairExecute(Sender: TObject);
begin
  close;
end;

procedure TfrmPrincipal.sistemaconfigExecute(Sender: TObject);
begin
  frmConfiguracoes := TfrmConfiguracoes.Create(Application);
  frmConfiguracoes.Show;
  sistemaconfig.Enabled := False;
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
  //modifica o status bar quando o form é mexido
  StB_Principal.Panels.Items[0].Width := StB_Principal.Width - 410;
  StB_Principal.Panels.Items[1].Width := 100;
  StB_Principal.Panels.Items[2].Width := 180;
  StB_Principal.Panels.Items[3].Width := 30;
  StB_Principal.Panels.Items[4].Width := 100;
  //mexe na posição do dia da semana para ficar certo...
  lbldiasemana.Left := imgfundo.Width - (lbldiasemana.width + 8);
  lbldiasemana.Top := StB_Principal.top - (lbldiasemana.Height + 5);
  pnl_foto.Left := StB_Principal.Width - 403;
  pnl_foto.top := StB_Principal.top - (pnl_foto.Height + 3);
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
var
  inifile: Tinifile;
  d,m,a : word;
  Trans : TtransactionDesc;
  Funcao: TFuncoes;
  HDSerial, ArquivoBoleto, PedeSenha: String;
  stRelatorio: TFileStream;
begin
  // Carrega a opção do popup...
  SPM_PapeldeParedePopup.Items[1].Checked := imgfundo.Proportional;
  SPM_PapeldeParedePopup.Items[2].Checked := imgfundo.Center;
  SPM_PapeldeParedePopup.Items[3].Checked := imgfundo.Stretch;
  SPM_PapeldeParedePopup.Items[5].Checked := tb_botoes.Visible;
  lbldiasemana.Caption := Funcao.dataextenso(date,1);//coloca a data e hora no label da tela principal
  inifile := Tinifile.create(extractfilepath(application.exename) + 'config.ini');
  DMSisgem.SQL_BDSisgem.Close;
  DMSisgem.SQL_BDSisgem.Params.Delete(1);
  DMSisgem.SQL_BDSisgem.Params.insert(1,'Database=' + inifile.readstring('BD','server','') + ':' + inifile.readstring('BD','path',''));
  //Atribui o atalho do banco de dados para o componente dbase
  DMSisgem.SQL_CEP.Close;
  DMSisgem.SQL_CEP.Params.Delete(1);
  DMSisgem.SQL_CEP.Params.insert(1,'Database=' + inifile.readstring('BD','server','') + ':' + copy(inifile.readstring('BD','path',''),1,length(inifile.readstring('BD','path',''))-10) + '\CEP.fdb');
  //Atribui o atalho do banco de dados para o componente dbase
  inifile.free;
  //Fecha a janela de splash
  try
    if (ParamStr(1) = '/bd') or (ParamStr(2) = '/bd') then
    begin
      frmconfigbd := Tfrmconfigbd.create(Application);
      frmconfigbd.showmodal;
    end else
    begin
      DMSisgem.SQL_BDSisgem.Connected := true;
      DMSisgem.SQL_CEP.Connected := true;
    end;
    //tenta conectar com o banco de dados
  except
    //se acontecer algum erro abre a tela para selecionar o banco de dados manualmente
    frmconfigbd := Tfrmconfigbd.create(Application);
    frmconfigbd.showmodal;
  end;
  DMSisgem.cds_empresa.open;
  DMSisgem.cds_configglobal.Open;

  //Verificar se pede senha
  DMSisgem.cds_configlocal.Params.ParamByName('nomecomputador').Value := Funcao.nomecomputador;
  DMSisgem.cds_configlocal.Params.ParamByName('filtro').Value := 'F';
  DMSisgem.cds_configlocal.open;
  if DMSisgem.cds_configlocal.IsEmpty then
    PedeSenha := 'S'
  else PedeSenha := Funcao.Codifica('D',DMSisgem.cds_configlocalPEDIRSENHA.Value);
  //Fim Verifica se pede senha

  DMSisgem.cds_configlocal.Close;
  DMSisgem.cds_configlocal.Params.ParamByName('nomecomputador').Value := Funcao.nomecomputador;
  DMSisgem.cds_configlocal.Params.ParamByName('filtro').Value := 'S';
  DMSisgem.cds_configlocal.open;
  HDSerial := Funcao.Codifica('D',DMSisgem.cds_configlocalhdserial.Text);
  
  if DMSisgem.cds_empresa.IsEmpty then
  begin
    DMSisgem.cds_empresa.Append;
    DMSisgem.dtsstrpro_codigo.StoredProcName := 'PROC_GENEMPRESA';
    DMSisgem.dtsstrpro_codigo.ExecProc;
    DMSisgem.cds_empresaCDEMPRESA.value := DMSisgem.dtsstrpro_codigo.ParamByName('Codigo').AsInteger;
    DMSisgem.cds_empresaNOMEFANTASIA.Value := 'Empresa Padrão';
    DMSisgem.cds_empresaTIPOEMPRESA.Value := 'Matriz';
    DMSisgem.cds_empresa.Post;
  end;
  
  if DMSisgem.cds_configglobal.IsEmpty then
  begin
    DMSisgem.cds_configglobal.Append;
    DMSisgem.cds_configglobalTAXAJUROS.Value := 5;
    DMSisgem.cds_configglobalTIPOJUROS.Value := 'S';
    DMSisgem.cds_configglobalnappermitecgccpfduplicado.Value := 'N';
    DMSisgem.cds_configglobalDIASCARENCIAJUROS.Value := 5;
    DMSisgem.cds_configglobalINCLUIRCARENCIACOBRANCA.Value := 'S';
    DMSisgem.cds_configglobalDIASATRASOMULTA.Value := 5;
    DMSisgem.cds_configglobalPERCENTUALMULTAATRASO.Value := 2;
    DMSisgem.cds_configglobalCHAVE.Value := '';
    DMSisgem.cds_configglobal.Post;
  end;

  if DMSisgem.cds_configglobalARQUIVOBOLETO.IsNull then
  begin
    ArquivoBoleto := ExtractFilePath(Application.ExeName) + 'Boleto.dll';

    if not FileExists(ArquivoBoleto) then
    begin
      ShowMessage('Não foi possível achar o arquivo Boleto.dll.' + #13#13 + 'O sistema será finalizado!');
      application.Terminate;
    end;
    
    stRelatorio := TFileStream.Create( ArquivoBoleto, fmOpenRead or fmShareDenyWrite );
    DMSisgem.cds_ConfigGlobal.Edit;
    Try
      DMSisgem.cds_ConfigGlobalARQUIVOBOLETO.LoadFromStream( stRelatorio );
    Finally
      stRelatorio.Free;
    End;
    DMSisgem.cds_ConfigGlobal.post;
  end;

  Configuracao.Registrado := Funcao.VerificaRegistro(DMSisgem.cds_configglobalCHAVE.AsString);
  Configuracao.Pro_CampoConfiguravel := DMSisgem.cds_configglobalPRO_CAMPOCONFIGURAVEL.AsString;
  //Verifica se é registrado o sistema
  if not Configuracao.Registrado then
  begin
    Configuracao.NomeFantasia := 'Versão Gratuíta';
  end;
  //Fim Verificação

  if (DMSisgem.cds_configlocal.IsEmpty) or (HDSerial <> Funcao.NumeroSerialHD) then
  begin
    if not DMSisgem.cds_configlocal.IsEmpty then
    begin
      if MessageDlg('Atenção:' + #13 +
                  #13 + 'O computador ''' + DMSisgem.cds_configlocalNOMECOMPUTADOR.value + ''' já existe no sistema.' + #13 +
                  'Se houve alguma alteração de hardware, entre no gerador de licenças e apague esse computador.' + #13 +
                  'Após, reinicie o sistema para cadastrar o computador automaticamente.' + #13 +
                  'O Sistema será finalizado!', mtInformation, [mbOK], 0) = mrOk then
      begin
        Application.Terminate;
        abort;
      end;
    end;
    //Verifica a quantidade de licenca de máquinas
    DMSisgem.cds_configlocal.Close;
    DMSisgem.cds_configlocal.Params.ParamByName('nomecomputador').Value := '';
    DMSisgem.cds_configlocal.Params.ParamByName('filtro').Value := 'F';
    DMSisgem.cds_configlocal.open;
    if Configuracao.Registrado then
    begin
      if DMSisgem.cds_configlocal.RecordCount >= Configuracao.Licencas then
      begin
        if MessageDlg('Atenção:' + #13 + 'Licencas registradas: ' + inttostr(Configuracao.Licencas) +
                  #13 + 'Todas as suas licencas já estão sendo usadas.' + #13 +
                  'O Sistema será finalizado!', mtInformation, [mbOK], 0) = mrOk then
        begin
          //aki
          //Application.Terminate;
          //abort;
        end;
      end;
    end else
    begin
      if DMSisgem.cds_configlocal.RecordCount >= 1 then
      begin
        if MessageDlg('Atenção:' + #13 +
                  'A versão gratuíta não pode ser ligado em rede!' + #13 +
                  'O Sistema será finalizado!', mtInformation, [mbOK], 0) = mrOk then
        Application.Terminate;
      end;
    end;

    DMSisgem.cds_configlocal.Append;
    DMSisgem.dtsstrpro_codigo.StoredProcName := 'PROC_GENCONFIGLOCAL';
    DMSisgem.dtsstrpro_codigo.ExecProc;
    DMSisgem.cds_configlocalCDCONFIGLOCAL.value := DMSisgem.dtsstrpro_codigo.ParamByName('CODIGO').AsInteger;
    DMSisgem.cds_configlocalNOMECOMPUTADOR.Value := Funcao.nomecomputador;
    DMSisgem.cds_configlocalENTEREMULATAB.Value := 'S';
    DMSisgem.cds_configlocalPEDIRSENHA.Value := Funcao.Codifica('C',PedeSenha);
    DMSisgem.cds_configlocalESPACOMINIMOHD.Value := '300';
    DMSisgem.cds_configlocalMOSTRARLEMBRETE.Value := 'S';
    DMSisgem.cds_configlocalBACKUPSAIDA.Value := 'S';
    DMSisgem.cds_configlocalLCTOBANCARIOBAIXAIMEDIATA.Value := 'N';
    DMSisgem.cds_configlocalLEMBRARANIVERSARIO.Value := 'S';
    DMSisgem.cds_configlocalLEMBRARANIVERDIAS.Value := 0;
    DMSisgem.cds_configlocalAVISARESTOQUEMINIMO.Value := 'S';
    DMSisgem.cds_configlocalAVISARESTOQUENEGATIVO.Value := 'S';
    DMSisgem.cds_configlocalAVISARESTOQUEZERO.Value := 'S';
    DMSisgem.cds_configlocalBLOQUEIAVENDAESTOQUEZERO.Value := 'S';
    DMSisgem.cds_configlocalMOSTRARRAPIDVIEW.Value := 'S';
    DMSisgem.cds_configlocalmostradica.Value := 1;
    DMSisgem.cds_configlocalHDSERIAL.Value := Funcao.Codifica('C',Funcao.NumeroSerialHD);
    DMSisgem.cds_configlocalPAPELDEPAREDE.Value := extractfilepath(application.exename) + 'Papel de Parede\Padrão.jpg';
    DMSisgem.cds_configlocal.Post;
  end;
  
  Trans.TransactionID := HInstance;
  Trans.IsolationLevel := xilREADCOMMITTED;
  if not DMSisgem.SQL_BDSisgem.InTransaction then
    DMSisgem.SQL_BDSisgem.StartTransaction(Trans);// Inicio a transacao
  try
    DMSisgem.cds_empresa.ApplyUpdates(0);
    DMSisgem.cds_configglobal.ApplyUpdates(0);
    DMSisgem.cds_configlocal.ApplyUpdates(0);
    DMSisgem.SQL_BDSisgem.Commit(Trans);
  except
    if DMSisgem.SQL_BDSisgem.InTransaction then
      DMSisgem.SQL_BDSisgem.Rollback(Trans);
    MessageDlg('Aconteceu um erro com o Banco de Dados. O ' + Configuracao.NomeSoftware + ' será fechado.' + #13 +
               'Contacte o administrador do sistema.', mtError, [mbOK], 0);
    application.Terminate;
  end;

  if DMSisgem.cds_configlocalENTEREMULATAB.AsString = 'S' then Configuracao.Enterportab := True else Configuracao.Enterportab := False; //faz o enter se passar pelo tab em toda a aplicação

  frmprincipal.Hint := Configuracao.NomeSoftware + ' - ' + Configuracao.SloganSoftware + ' - [' + Configuracao.NomeFantasia + ']';

  MontaMenuRelatorio;

  if (DMSisgem.cds_configlocalESPACOMINIMOHD.AsFloat > (diskfree(3) div 1048576)) and (DMSisgem.cds_configlocalESPACOMINIMOHD.AsFloat <> 0) then
    MessageDlg('Atenção: O espaço mínimo vazio estipulado é de: ' + DMSisgem.cds_configlocalESPACOMINIMOHD.Text + 'Mb.' + #13 +
                'Tamanho vazio atual do disco C: ' + floattostr((diskfree(3) div 1048576)) + ' Mb.', mtWarning, [mbOK], 0);

  if Funcao.Codifica('D',DMSisgem.cds_configlocalPEDIRSENHA.Text) = 'N' then LerRecado;

  if fileexists(DMSisgem.cds_configlocalPAPELDEPAREDE.Text) then
    imgfundo.Picture.LoadFromFile(DMSisgem.cds_configlocalPAPELDEPAREDE.Text);

  //tmragenda.Enabled := true;

  DMSisgem.cds_empresa.Close;
  DMSisgem.cds_configglobal.Close;
  DMSisgem.cds_configlocal.Close;
  tb_Botoes.Visible := False;
  tmrAbreFormsIniciais.Enabled := True;
  Famlias1.Caption := Configuracao.Pro_CampoConfiguravel;
end;

procedure TfrmPrincipal.FrotaBombaExecute(Sender: TObject);
begin
  frmFrotaBomba := TfrmFrotaBomba.Create(Application);
  frmFrotaBomba.Show;
  FrotaBomba.Enabled := False;
end;

procedure TfrmPrincipal.FrotaCombustivelExecute(Sender: TObject);
begin
  frmFrotaCombustivel := TfrmFrotaCombustivel.Create(Application);
  frmFrotaCombustivel.Show;
  FrotaCombustivel.Enabled := False;
end;

procedure TfrmPrincipal.FrotaInfracaoExecute(Sender: TObject);
begin
  frmFrotaInfracao := TfrmFrotaInfracao.Create(Application);
  frmFrotaInfracao.Show;
  FrotaInfracao.Enabled := False;
end;

procedure TfrmPrincipal.FrotaLancImpostoExecute(Sender: TObject);
begin
  frmFrotaLancamentoImpostos := TfrmFrotaLancamentoImpostos.Create(Application);
  frmFrotaLancamentoImpostos.Show;
  FrotaLancImposto.Enabled := False;
end;

procedure TfrmPrincipal.FrotaLancInfracaoExecute(Sender: TObject);
begin
  frmFrotaLancamentoInfracao := TfrmFrotaLancamentoInfracao.Create(Application);
  frmFrotaLancamentoInfracao.Show;
  FrotaLancInfracao.Enabled := False;
end;

procedure TfrmPrincipal.FrotaModeloExecute(Sender: TObject);
begin
  frmFrotaModelo := TfrmFrotaModelo.Create(Application);
  frmFrotaModelo.Show;
  FrotaModelo.Enabled := False;
end;

procedure TfrmPrincipal.FrotaMotoristaExecute(Sender: TObject);
begin
  frmFrotaMotorista := TfrmFrotaMotorista.Create(Application);
  frmFrotaMotorista.Show;
  FrotaMotorista.Enabled := false;
end;

procedure TfrmPrincipal.FrotaPlanoManutencaoExecute(Sender: TObject);
begin
  frmFrotaManutencaoPreventiva := TfrmFrotaManutencaoPreventiva.Create(Application);
  frmFrotaManutencaoPreventiva.Show;
  FrotaPlanoManutencao.Enabled := false;
end;

procedure TfrmPrincipal.FrotaPneusExecute(Sender: TObject);
begin
  frmFrotaPneu := TfrmFrotaPneu.Create(Application);
  frmFrotaPneu.Show;
  FrotaPneus.Enabled := false;
end;

procedure TfrmPrincipal.FrotaTipoCarroceriaExecute(Sender: TObject);
begin
  frmFrotaTipoCarroceria := TfrmFrotaTipoCarroceria.Create(Application);
  frmFrotaTipoCarroceria.Show;
  FrotaTipoCarroceria.Enabled := false;
end;

procedure TfrmPrincipal.FrotaTipoVeiculoExecute(Sender: TObject);
begin
  frmFrotaTipoVeiculo := TfrmFrotaTipoVeiculo.Create(Application);
  frmFrotaTipoVeiculo.Show;
  FrotaTipoVeiculo.Enabled := false;
end;

procedure TfrmPrincipal.FrotaVeiculoExecute(Sender: TObject);
begin
  frmfrotaveiculo := Tfrmfrotaveiculo.create(application);//cria o formulário dos bairros
  frmfrotaveiculo.show;//abre o formulário
  FrotaVeiculo.Enabled := false;
end;

procedure TfrmPrincipal.FuncionarioExecute(Sender: TObject);
begin
  frmfuncionario := Tfrmfuncionario.create(application);//cria o formulário dos bairros
  frmfuncionario.show;//abre o formulário
  Funcionario.Enabled := false;
end;

procedure TfrmPrincipal.FuncionarioValeExecute(Sender: TObject);
begin
  frmFuncionariosPagamentos := TfrmFuncionariosPagamentos.Create(Application);
  frmFuncionariosPagamentos.show;
  FuncionarioVale.enabled := false;
end;

procedure TfrmPrincipal.GradeExecute(Sender: TObject);
begin
  frmgrades := Tfrmgrades.create(application);
  frmgrades.show;
  Grade.Enabled := false;
end;

procedure TfrmPrincipal.GrupoExecute(Sender: TObject);
begin
  frmgrupos := tfrmgrupos.create(application);
  frmgrupos.show;
  Grupo.Enabled := false;
end;

procedure TfrmPrincipal.IdTCPServerExecute(AContext: TIdContext);
const
  Mensagem = 1;
  AbrirChat = 2;
  CancelaChat = 3;
  NaoAceitaChat = 4;
  AceitaChat = 5;
  MsgChat = 6;
  EncerraChat = 7;
  DigitandoMSG = 8;
  
var
  Connected: boolean;
  Comando: string;
  connectionNumber: integer;

  procedure AdicionaComando;
  begin
    cdsComandosTCPIP.Append;
    cdsComandosTCPIPTIPO.Value := Copy(Comando,1,2);
    cdsComandosTCPIPCOMANDO.Value := Copy(Comando,3,500);
    cdsComandosTCPIP.Post;
  end;

begin
  connectionNumber:= 0;
  while (ledConnected[connectionNumber].Brush.Color = clOn) do inc(connectionNumber);

  ledConnected[connectionNumber].Brush.Color:= clOn;  { show that we're connected [!] }
  ledConnected[connectionNumber].Visible := False;
  ledConnected[connectionNumber].Visible := True;

  connected:= true;
  while connected do begin
    try
      Comando := AContext.Connection.IOHandler.Readln;

      ledConnected[connectionNumber].Hint := 'Usuário Conectado: ' + Copy(Comando,3,Pos('#',Comando)-3);
      case StrToInt(Copy(Comando,1,2)) of
        Mensagem:AdicionaComando;
        AbrirChat:begin
                    if ChamarChatAtivo = True then
                    begin
                      AContext.Connection.IOHandler.WriteLn('ChatAtivo');
                    end else
                    begin
                      AContext.Connection.IOHandler.WriteLn('ChatDesativo');
                      AdicionaComando;
                      ChamarChatAtivo := True;
                    end;
                  end;
        CancelaChat:ChamarChatAtivo := False;
        NaoAceitaChat:AdicionaComando;
        AceitaChat:AdicionaComando;
        MsgChat:AdicionaComando;
        EncerraChat:AdicionaComando;
        DigitandoMSG:begin
          if Comando[3] = 'S' then
            frmConversar.lblDigitando.Visible := True
          else frmConversar.lblDigitando.Visible := False;
        end;
      end;
    except
      connected:= false;
    end;
  end;

  ledConnected[connectionNumber].Brush.Color:= clOff;    { show that we've disconnected [!] }
  ledConnected[connectionNumber].Hint := 'Usuário Conectado: Nenhum!';
  ledConnected[connectionNumber].Visible := False;
  ledConnected[connectionNumber].Visible := True;
  if (idTCPClient.Connected) and
     (StrToInt(Copy(Comando,1,2)) <> AbrirChat) and
     (StrToInt(Copy(Comando,1,2)) <> Mensagem) then idTCPClient.Disconnect;
end;

procedure TfrmPrincipal.imgfundoMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
    pnl_foto.visible := false;
end;

procedure TfrmPrincipal.imgPublicidade1Click(Sender: TObject);
var
  Funcao: TFuncoes;
begin
  Funcao.AbreUrlPublicidade(Configuracao.LinkPublicidade1);
end;

procedure TfrmPrincipal.imgPublicidade2Click(Sender: TObject);
var
  Funcao: TFuncoes;
begin
  Funcao.AbreUrlPublicidade(Configuracao.LinkPublicidade2);
end;

procedure TfrmPrincipal.lancamentobancarioExecute(Sender: TObject);
begin
  frmLancamentosBancarios := TfrmLancamentosBancarios.create(application);//cria o formulário dos bairros
  frmLancamentosBancarios.show;//abre o formulário
  LancBancario.Enabled := false;
  lancamentobancario.Enabled := false;
end;

procedure TfrmPrincipal.lancamentocaixaExecute(Sender: TObject);
begin
  frmLancamentosCaixa := TfrmLancamentosCaixa.create(application);//cria o formulário dos bairros
  frmLancamentosCaixa.show;//abre o formulário
  LancCaixa.Enabled := false;
  lancamentocaixa.Enabled := false;
end;

procedure TfrmPrincipal.SituacaoSPCExecute(Sender: TObject);
begin
  frmPDV_ConsultaSPC := TfrmPDV_ConsultaSPC.Create(Application);
  frmPDV_ConsultaSPC.ShowModal;
end;

procedure TfrmPrincipal.SobreExecute(Sender: TObject);
begin
  sobre.Enabled := false;
  frmabout := Tfrmabout.Create(application);
  frmabout.ShowModal;
end;

procedure TfrmPrincipal.StB_PrincipalClick(Sender: TObject);
var
  pt: TPoint;
  posicaoy,posicaox:integer;
  Msg: String;
begin
  GetCursorPos(pt);
  posicaoy := pt.y - frmprincipal.top;
  posicaox := pt.X - frmprincipal.Left;
  //clique sobre a data do statusbar
  if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-95) and (posicaox < width - 20) then
  begin
    Calendario.Execute;
  end else if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-138) and (posicaox < width - 110) then
  begin
    DMSisgem.cds_UsuarioLogado.Open;
    Msg := 'Usuário(s) conectado(s) no sistema:' + #13 + #13;
    while not DMSisgem.cds_UsuarioLogado.eof do
    begin
      Msg := Msg + DMSisgem.cds_UsuarioLogadoNOMEUSUARIO.Value + '@' + DMSisgem.cds_UsuarioLogadoNOMECOMPUTADOR.Value + ' - (' + DatetoStr(DMSisgem.cds_UsuarioLogadoDATA.AsDateTime) + ' ' + TimeToStr(DMSisgem.cds_UsuarioLogadoHORA.AsDateTime) + ')' + #13;
      DMSisgem.cds_UsuarioLogado.Next;
    end;
    DMSisgem.cds_UsuarioLogado.Close;
    ShowMessage(Msg);
  end;
end;

procedure TfrmPrincipal.StB_PrincipalDblClick(Sender: TObject);
var
  pt: TPoint;
  posicaoy,posicaox:integer;
begin
  GetCursorPos(pt);
  posicaoy := pt.y - frmprincipal.top;
  posicaox := pt.X - frmprincipal.Left;
  //clique sobre a data do statusbar
  if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-312) and (posicaox < width - 145) then
  begin
    Alteraempresa.Execute;
  end;
end;

procedure TfrmPrincipal.StB_PrincipalDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
begin
  with StB_Principal.Canvas do
  begin
    FillRect(Rect);
    Imgstatusbar.Draw(StB_Principal.Canvas,Rect.Left+5,Rect.Top+1,Panel.Index-1);
    //Font.Name := 'Arial';
    if Panel.Index = 1 then TextOut(Rect.Left + 25, Rect.Top + 3,Configuracao.UsuarioNome);
    if Panel.Index = 2 then TextOut(Rect.Left + 25, Rect.Top + 3,inttostr(Configuracao.EmpresaCodigo) + ' - ' + Configuracao.EmpresaNome);
    if Panel.Index = 4 then TextOut(Rect.Left + 25, Rect.Top + 3,datetostr(date));
  end;
end;

procedure TfrmPrincipal.StB_PrincipalMouseEnter(Sender: TObject);
begin
  DMSisgem.cds_UsuarioLogado.Open;
end;

procedure TfrmPrincipal.StB_PrincipalMouseLeave(Sender: TObject);
begin
  DMSisgem.cds_UsuarioLogado.Close;
end;

procedure TfrmPrincipal.StB_PrincipalMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  pt: TPoint;
  posicaoy,posicaox:integer;
begin
  GetCursorPos(pt);
  posicaoy := pt.y - frmprincipal.top;
  posicaox := pt.X - frmprincipal.Left;
  //clique sobre a data do statusbar
  if (Configuracao.UsuarioCodigo <> 0) and (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-420) and (posicaox < width - 323) then
  begin
    pnl_foto.visible := true;
    StB_Principal.Hint := 'Usuário ativo no sistema: ' + Configuracao.UsuarioNome;
  end else if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-420) and (posicaox < width - 323) then
  begin
    pnl_foto.visible := false;
    StB_Principal.Hint := 'Usuário ativo no sistema: ' + Configuracao.UsuarioNome;
  end else if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-95) and (posicaox < width - 20) then
  begin
    pnl_foto.visible := false;
    StB_Principal.Hint := 'Data atual do sistema. Clique para abrir o calendário.'
  end else if (posicaoy > height-30) and (posicaoy < height-5) and (posicaox > width-138) and (posicaox < width - 110) then
  begin
    pnl_foto.visible := false;
    StB_Principal.Hint := 'Usuários conectados no sistema: ' + inttostr(DMSisgem.cds_UsuarioLogado.recordcount);
  end else
  begin
    pnl_foto.visible := false;
    StB_Principal.Hint := '';
  end;
end;

procedure TfrmPrincipal.Stretch1Click(Sender: TObject);
begin
  imgfundo.Stretch := not imgfundo.Stretch;
  SPM_PapeldeParedePopup.Items[3].Checked := imgfundo.Stretch;
  imgfundo.visible := false;
  imgfundo.visible := true;
end;

procedure TfrmPrincipal.SubGruposExecute(Sender: TObject);
begin
  frmsubgrupos := tfrmsubgrupos.create(application);
  frmsubgrupos.show;
  SubGrupos.Enabled := false;
end;

procedure TfrmPrincipal.tbcontapagarExecute(Sender: TObject);
begin
  frmcontaspagar := Tfrmcontaspagar.create(application);
  frmcontaspagar.show;
  Contapagar.Enabled := false;
  tbContaPagar.Enabled := false;
end;

procedure TfrmPrincipal.tbcontareceberExecute(Sender: TObject);
begin
  frmcontasreceber := Tfrmcontasreceber.create(application);
  frmcontasreceber.show;
  Contareceber.Enabled := false;
  tbContaReceber.Enabled := false;
end;

procedure TfrmPrincipal.tmrAbreFormsIniciaisTimer(Sender: TObject);
var
  Funcao: TFuncoes;
  Ano,Mes,Dia:Word;
begin
  tmrAbreFormsIniciais.Enabled := False;
  DMSisgem.cds_configlocal.Params.ParamByName('nomecomputador').Value := Funcao.nomecomputador;
  DMSisgem.cds_configlocal.Params.ParamByName('filtro').Value := 'S';
  DMSisgem.cds_configlocal.open;
  DMSisgem.cds_empresa.Open;

  if not Configuracao.Registrado then
  begin
    frmregistro := Tfrmregistro.Create(application);
    frmregistro.ShowModal;
  end;

  if Funcao.Codifica('D',DMSisgem.cds_configlocalPEDIRSENHA.Text) = 'S' then
  begin
    tmrlogout.Tag := 1;
    tmrlogout.Enabled := false;
    frmlogin := Tfrmlogin.create(Application);
    frmlogin.ShowModal;
  end else
  begin
    Configuracao.EmpresaNome := DMSisgem.cds_empresanomefantasia.text;
    Configuracao.UsuarioNome := 'Acesso Livre';
    Configuracao.EmpresaCodigo:= DMSisgem.cds_empresaCDEMPRESA.AsInteger;
    Configuracao.UsuarioCodigo := 0;
    trocausuario.Visible := false;
    login.Enabled := false;
    alterasenha.Enabled := false;
    LogaUsuarioNoSistema(0,0,'<Não Informado>');
  end;

  if DMSisgem.cds_configlocalmostradica.Value = 1 then dicadia.Execute;

  DMSisgem.cds_configlocal.Open;

  if DMSisgem.cds_configlocalLEMBRARANIVERSARIO.AsString = 'S' then
  begin
    DecodeDate((Date+DMSisgem.cds_configlocalLEMBRARANIVERDIAS.Value),Ano,Mes,Dia);
    DMSisgem.cds_CliAni.Close;
    DMSisgem.cds_CliAni.Params.ParamByName('empresa').Value := frmprincipal.Configuracao.EmpresaCodigo;
    DMSisgem.cds_CliAni.Params.ParamByName('dia').Value := Dia;
    DMSisgem.cds_CliAni.Params.ParamByName('mes').Value := Mes;
    DMSisgem.cds_CliAni.Open;
    if not DMSisgem.cds_CliAni.IsEmpty then
    begin
      frmaniversariante := Tfrmaniversariante.create(application);
      frmaniversariante.cds_cliente.Params.ParamByName('empresa').Value := frmprincipal.Configuracao.EmpresaCodigo;
      frmaniversariante.cds_cliente.Params.ParamByName('dia').Value := Dia;
      frmaniversariante.cds_cliente.Params.ParamByName('mes').Value := Mes;
      frmaniversariante.cds_cliente.Open;
      frmaniversariante.showmodal;
    end;
    DMSisgem.cds_CliAni.Close;
  end;

  DecodeDate(Date,Ano,Mes,Dia);
  DMSisgem.cds_FuncAni.Close;
  DMSisgem.cds_FuncAni.Params.ParamByName('empresa').Value := frmprincipal.Configuracao.EmpresaCodigo;
  DMSisgem.cds_FuncAni.Params.ParamByName('dia').Value := Dia;
  DMSisgem.cds_FuncAni.Params.ParamByName('mes').Value := Mes;
  DMSisgem.cds_FuncAni.Open;
  if not DMSisgem.cds_FuncAni.IsEmpty then
  begin
    frmAniversarianteFuncionario := TfrmAniversarianteFuncionario.create(application);
    frmAniversarianteFuncionario.cds_FuncAni.Params.ParamByName('empresa').Value := frmprincipal.Configuracao.EmpresaCodigo;
    frmAniversarianteFuncionario.cds_FuncAni.Params.ParamByName('dia').Value := Dia;
    frmAniversarianteFuncionario.cds_FuncAni.Params.ParamByName('mes').Value := Mes;
    frmAniversarianteFuncionario.cds_FuncAni.Open;
    frmAniversarianteFuncionario.showmodal;
  end;
  DMSisgem.cds_FuncAni.Close;

  if (DMSisgem.cds_configlocalMOSTRARLEMBRETE.AsString = 'S') then
  begin
    frmlembretedia := Tfrmlembretedia.create(application);
    frmlembretedia.ShowModal;
  end;

  if DMSisgem.cds_configlocalMOSTRARRAPIDVIEW.value = 'S' then
  begin
    RapidView.Execute;
  end;

  DMSisgem.cds_configlocal.Close;
  DMSisgem.cds_empresa.Close;
  tb_botoes.Visible := SPM_PapeldeParedePopup.Items[5].Checked;
  AbreServidorTcp;
  tmrVerificaAgenda.Enabled := true;
end;

procedure TfrmPrincipal.tmrlogoutTimer(Sender: TObject);
var
  Funcao: TFuncoes;
begin
  if (p.X = p1.X) and (p.Y = p1.Y) then
  begin
    DMSisgem.cds_configlocal.Open;
    if Funcao.Codifica('D',DMSisgem.cds_configlocalPEDIRSENHA.Text) = 'S' then
    begin
      tmrlogout.Tag := 1;
      tmrlogout.Enabled := false;
      frmlogin := Tfrmlogin.create(Application);
      frmlogin.edt_empresa.Text := inttostr(Configuracao.EmpresaCodigo);
      frmlogin.edt_empresaExit(Sender);
      frmlogin.edt_codigo.Text := inttostr(Configuracao.UsuarioCodigo);
      frmlogin.edt_codigoExit(Sender);
      frmlogin.edt_empresa.enabled := false;
      frmlogin.edt_codigo.enabled := false;
      frmlogin.cmbedt_empresa.enabled := false;
      frmlogin.caption := 'Login do Sistema - Bloqueado por ' + frmlogin.lbl_Usuario.caption;
      frmlogin.btn_logar.caption := 'Desb&l. (Alt+L)';
      JaEstavaLogado := True;
      frmPrincipal.InsereLog('Executou','Login','Desconectou do ' + Configuracao.NomeSoftware + '. (Limite de tempo sem uso esgotado!)');
      frmlogin.Showmodal;
    end;
    DMSisgem.cds_configlocal.Close;
  end;
end;

procedure TfrmPrincipal.tmropcoesTimer(Sender: TObject);
begin
  Stb_Principal.Repaint;

  if frmprincipal.MDIChildCount = 0 then imgfundo.PopupMenu := SPM_PapeldeParedePopup else imgfundo.PopupMenu := nil;
  if frmprincipal.MDIChildCount > 0 then Caption := Configuracao.NomeSoftware + ' - ' + Configuracao.SloganSoftware + ' - [' + Configuracao.NomeFantasia + '] - [' + frmprincipal.ActiveMDIChild.Caption + ']'
    else Caption := Configuracao.NomeSoftware + ' - ' + Configuracao.SloganSoftware + ' - [' + Configuracao.NomeFantasia + ']';

  getcursorpos(p); //pega a posicao do mouse para verificar se o sistema esta ocioso
  if ((p.X <> p1.x) and (p.Y <> p1.Y)) or (Teclou = True) then
  begin
    tmrlogout.Enabled := false;
    Teclou := False;
    getcursorpos(p1);
  end else
  begin
    if tmrlogout.Tag = 0 then tmrlogout.Enabled := true;
  end;

  tb_botoes.Canvas.Brush.Color := tb_botoes.color;
//  if Configuracao.Registrado then tb_botoes.Canvas.TextOut((tb_botoes.Width - (length(Configuracao.NomeFantasia + ' - ' + Configuracao.Telefone)*6)) + 10,5,Configuracao.NomeFantasia + ' - ' + Configuracao.Telefone)
//  else tb_botoes.Canvas.TextOut((tb_botoes.Width - (length(Configuracao.NomeFantasia)*6)) + 5,5,Configuracao.NomeFantasia);

  if not mm_Navegacao.Visible then
  begin
    NBPrimeiro.Visible := false;
    NBAnterior.Visible := false;
    NBProximo.Visible := false;
    NBUltimo.Visible := false;
    NBAdicionar.Visible := false;
    NBExcluir.Visible := false;
    NBGravar.Visible := false;
    NBCancelar.Visible := false;
    NBOrdem.Visible := false;
    NBFiltro.Visible := False;
    tb_SeparaSair.Visible := false;
  end else
  begin
    tb_SeparaSair.Visible := true;
    VerificaBarraNavegacao;
  end;

  if (IdTCPServer.Active) and (ledListening.Brush.color = clOff) then
  begin
    ledListening.Hint := HintConectado;
    ledListening.Brush.color:= clOn;
    ledListening.Visible := False;
    ledListening.Visible := True;
  end else if (not IdTCPServer.Active) and (ledListening.Brush.color = clOn) then           
  begin
    ledListening.Hint := HintDesconectado;
    ledListening.Brush.color:= clOff;
    ledListening.Visible := False;
    ledListening.Visible := True;
  end;
end;

procedure TfrmPrincipal.tmrPegaTecladasTimer(Sender: TObject);
var
  i: byte;
begin
  for i:=8 To 222 do
  begin
    if GetAsyncKeyState(i)=-32767 then Teclou := True;
  end;
end;

procedure TfrmPrincipal.tmrVerificaAgendaTimer(Sender: TObject);
var
  dts_Agenda: TSQLDataSet;
  Data,Hora: String;
begin
  Data := FormatDateTime('mm/dd/yyyy',Date);
  Hora := FormatDateTime('hh:mm',Time);
  dts_Agenda := TSQLDataSet.Create(Self);
  dts_Agenda.CommandType := ctQuery;
  dts_Agenda.SQLConnection := DMSisgem.SQL_BDSisgem;
  dts_Agenda.CommandText := 'SELECT CDAGENDA,AVISARDATA,AVISARHORA FROM AGENDA WHERE CDEMPRESA = ' + IntToStr(frmPrincipal.Configuracao.EmpresaCodigo) +
                            ' AND AVISARCOMPROMISSO = ''S'' AND (STATUS = ''P'' OR STATUS = ''A'') AND ((AVISARDATA = ''' + Data + ''' AND AVISARHORA <= ''' + Hora + ''') OR (AVISARDATA < ''' + Data + '''))' +
                            ' AND (AVISARUSUARIO = ' + IntToStr(frmPrincipal.Configuracao.UsuarioCodigo) + ' or AVISARUSUARIO = 0 or' +
                            ' CONFIDENCIAL = ''N'') order by COMPROMISSOHORA';
  dts_Agenda.Open;
  if dts_Agenda.RecordCount > 0 then
  begin
    tmrVerificaAgenda.Enabled := false;
    frmAgendaAvisos := TfrmAgendaAvisos.Create(Application);
    dts_Agenda.First;
    while not dts_Agenda.eof do
    begin
      frmAgendaAvisos.dts_Agenda.CommandText := frmAgendaAvisos.dts_Agenda.CommandText +
        ' OR CDAGENDA = ' + inttostr(dts_Agenda.FieldByName('CDAGENDA').Value);
      dts_Agenda.Next;
    end;
    frmAgendaAvisos.dts_Agenda.CommandText := frmAgendaAvisos.dts_Agenda.CommandText + ')';
    frmAgendaAvisos.cds_Agenda.Params.ParamByName('empresa').Value := frmprincipal.Configuracao.EmpresaCodigo;
    frmAgendaAvisos.cds_Agenda.Open;
    while not frmAgendaAvisos.cds_Agenda.eof do
    begin
      frmAgendaAvisos.cds_Agenda.Edit;
      frmAgendaAvisos.cds_AgendaCUMPRIDO.value := 'S';
      frmAgendaAvisos.cds_Agenda.Post;
      frmAgendaAvisos.cds_Agenda.Next;
    end;
    frmAgendaAvisos.cds_Agenda.First;
    frmAgendaAvisos.Show;
  end;
  dts_Agenda.Close;
  dts_Agenda.Free;
end;

procedure TfrmPrincipal.tmr_AtivaServidorTCPTimer(Sender: TObject);
begin
  tmr_AtivaServidorTCP.enabled:= false;
  try
    IdTCPServer.Active:= true;
    ledListening.Brush.color:= clOn;
    ledListening.Hint := HintConectado;
    ledListening.Visible := True;
    tmr_VerificaSeTemComandos.Enabled := True;
  except
    IdTCPServer.Active:= False;
    ledListening.Brush.color:= clOff;
    ledListening.Hint := HintDesConectado;
    ledListening.Visible := True;
    tmr_VerificaSeTemComandos.Enabled := False;
  end;
end;

procedure TfrmPrincipal.tmr_VerificaSeTemComandosTimer(Sender: TObject);
var
  Comando,Tipo,UsuarioEnviando: string;
  Funcao: TFuncoes;
begin
  if cdsComandosTCPIP.RecordCount > 0 then
  begin
    if frmPrincipal.Configuracao.UsuarioCodigo = 0 then
      UsuarioEnviando := '<Não Informado>@' + Funcao.NomeComputador
    else
      UsuarioEnviando := frmPrincipal.Configuracao.UsuarioNome + '@' + Funcao.NomeComputador;

    Comando := cdsComandosTCPIPCOMANDO.Value;
    Tipo := cdsComandosTCPIPTIPO.Value;
    cdsComandosTCPIP.Delete;
    if Tipo = '01' then
    begin
      case MessageDlg('Mensagem enviada por: ' + Copy(Comando,1,Pos('#',Comando)-1) + ' às ' + TimeToStr(Time) + '!' + #13 + #13 +
                      'Mensagem: ' + Copy(Comando,Pos('#',Comando)+1,Length(Comando)) + #13 + #13 +
                      'Você deseja responder agora?', mtInformation, mbyesno, 0) of
        mryes:begin
          EnviarMensagem.Execute;
          frmEnviarMensagens.ColocaNoUsuarioQueMandouMsg(Copy(Comando,1,Pos('#',Comando)-1));
        end;
      end;
    end else if Tipo = '02' then
    begin
      case MessageDlg('Hora da Chamada: ' + TimeToStr(Time) + #13 + #13 + 'O usuário ''' + Copy(Comando,1,length(Comando)-1) + ''' está chamando para conversar !' + #13 + #13 +
                      'Você deseja conversar agora?',mtConfirmation,mbYesNo,0) of
        mrYes:begin
          if ChamarChatAtivo = True then
          begin
            try
              IdTCPClient.Host:= Copy(Comando,pos('@',Comando)+1,length(Comando)-pos('@',Comando)-1);
              IdTCPClient.Connect;
              IdTCPClient.IOHandler.WriteLn('05' + UsuarioEnviando + '#');
              if Chat.Enabled = True then Chat.Execute;
              frmConversar.btnChamar.Caption := '&Encerrar';
              frmConversar.btnChamar.Hint := 'Encerrar|Clique para encerrar o Chat';
              frmConversar.ColocaNoUsuarioQueMandouMsg(Copy(Comando,1,length(Comando)-1));
              frmConversar.cbConversarCom.Enabled := False;
              frmConversar.mChat.Clear;
              frmConversar.mChat.Lines.Add('[' + TimeToStr(Time) + '] Chat iniciado com sucesso!');
            except
              IdTCPClient.Disconnect;
              ChamarChatAtivo := False;
            end;
          end else MessageDlg('O usuário já cancelou o pedido!', mtInformation, [mbOK], 0);
        end;
        mrNo:begin
          if ChamarChatAtivo = True then
          begin
            try
              IdTCPClient.Host:= Copy(Comando,pos('@',Comando)+1,length(Comando)-pos('@',Comando)-1);
              IdTCPClient.Connect;
              IdTCPClient.IOHandler.WriteLn('04');
              IdTCPClient.Disconnect;
              ChamarChatAtivo := False;
            except
              IdTCPClient.Disconnect;
              ChamarChatAtivo := False;
            end;
          end;
        end;
      end;
    end else if Tipo = '04' then
    begin
      frmConversar.lbAguarda.Visible := False;
      frmConversar.pbAguarda.Visible := False;
      frmConversar.pbAguarda.Position := 0;
      frmConversar.tmrAguarda.Enabled := False;
      frmConversar.cbconversarcom.Enabled :=True;
      frmConversar.btnChamar.Caption := '&Chamar';
      frmConversar.btnChamar.Hint := 'Chamar|Chama o computador escolhido para conversar';
      IdTCPClient.Disconnect;
      ChamarChatAtivo := False;
      MessageDlg('Não posso conversar agora. Por favor, chame mais tarde !', mtInformation, [mbOK], 0);
    end else if Tipo = '05' then
    begin
      frmConversar.mChat.clear;
      frmConversar.lbAguarda.Visible := False;
      frmConversar.pbAguarda.Visible := False;
      frmConversar.pbAguarda.Position := 0;
      frmConversar.tmrAguarda.Enabled := False;
      frmConversar.btnChamar.Caption := '&Encerrar';
      frmConversar.btnChamar.Hint := 'Encerrar|Clique para encerrar o Chat';
      frmConversar.mChat.Lines.Add('[' + TimeToStr(Time) + '] Chat iniciado com sucesso!');
      //IdTCPClient.Disconnect;
      ChamarChatAtivo := True;
    end else if Tipo = '06' then
    begin
      try
        frmConversar.mchat.Lines.Add(Comando);
        frmConversar.mchat.selstart := length(frmConversar.mchat.lines.text)-length(Comando)-2;
        frmConversar.mChat.SelLength := length(Comando);
        frmConversar.mChat.SelAttributes.color := clRed;
      except

      end;
    end else if Tipo = '07' then
    begin
      frmConversar.lbAguarda.Visible := False;
      frmConversar.pbAguarda.Visible := False;
      frmConversar.pbAguarda.Position := 0;
      frmConversar.tmrAguarda.Enabled := False;
      frmConversar.cbconversarcom.Enabled :=True;
      frmConversar.btnChamar.Caption := '&Chamar';
      frmConversar.btnChamar.Hint := 'Chamar|Chama o computador escolhido para conversar';
      IdTCPClient.Disconnect;
      MessageDlg('O Chat foi encerrado !', mtInformation, [mbOK], 0);
      ChamarChatAtivo := False;
    end;
  end;
end;

procedure TfrmPrincipal.TransportadoraExecute(Sender: TObject);
begin
  frmtransportadora := Tfrmtransportadora.create(application);//cria o formulário dos bairros
  frmtransportadora.show;//abre o formulário
  Transportadora.Enabled := false;
end;

procedure TfrmPrincipal.trocausuarioExecute(Sender: TObject);
begin
  frmlogin := Tfrmlogin.create(Application);
  JaEstavaLogado := True;
  frmlogin.ShowModal;
end;

procedure TfrmPrincipal.UsuariosistemaExecute(Sender: TObject);
begin
  frmusuariosistema := Tfrmusuariosistema.create(application);//cria o formulário dos usuarios
  frmusuariosistema.show;//abre o formulário
  Usuariosistema.Enabled := false;
end;

end.
