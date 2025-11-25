unit UClassVendedor;

interface

uses UClassGlobal, UDMVendedor, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade,
     Vcl.Dialogs, Vcl.Forms;

Type
  TVendedor = Class
  Protected
    FVdrId                : Integer;
    FVdrTipoPessoa        : String;
    FVdrRSocialNome       : string;
    FVdrApelido           : String;
    FVdrCnpjCpf           : String;
    FVdrIERG              : String;
    FVdrEndereco          : String;
    FVdrComplemento       : String;
    FVdrNumero            : String;
    FVdrBairro            : String;
    FVdrCidade            : Integer;
    FVdrCep               : String;
    FVdrTelefone          : String;
    FVdrFax               : String;
    FVdrCelular           : String;
    FVdrEmail             : String;
    FVdrContato           : String;
    FVdrObservacao        : String;
    FVdrDataCadastro      : TDateTime;
    FVdrDataNascimento    : TDateTime;
    FVdrStatus            : String;
    FVdrComissao          : Currency;
    FVdrSupervisor        : String;
    FVdrSenha             : String;
    FVdrLogin             : String;
    FVdrFornecedor        : Integer;
    FVdrCodSupervisor     : Integer;

  Published
    property VdrId                 : Integer     read FVdrId                 write FVdrId;
    property VdrTipoPessoa         : String      read FVdrTipoPessoa         write FVdrTipoPessoa;
    property VdrRSocialNome        : String      read FVdrRSocialNome        write FVdrRSocialNome;
    property VdrApelido            : String      read FVdrApelido            write FVdrApelido;
    property VdrCnpjCpf            : String      read FVdrCnpjCpf            write FVdrCnpjCpf;
    property VdrIERG               : String      read FVdrIERG               write FVdrIERG;
    property VdrEndereco           : String      read FVdrEndereco           write FVdrEndereco;
    property VdrComplemento        : String      read FVdrComplemento        write FVdrComplemento;
    property VdrNumero             : String      read FVdrNumero             write FVdrNumero;
    property VdrBairro             : String      read FVdrBairro             write FVdrBairro;
    property VdrCidade             : Integer     read FVdrCidade             write FVdrCidade;
    property VdrCep                : String      read FVdrCep                write FVdrCep;
    property VdrTelefone           : String      read FVdrTelefone           write FVdrTelefone;
    property VdrFax                : String      read FVdrFax                write FVdrFax;
    property VdrCelular            : String      read FVdrCelular            write FVdrCelular;
    property VdrEmail              : String      read FVdrEmail              write FVdrEmail;
    property VdrContato            : String      read FVdrContato            write FVdrContato;
    property VdrObservacao         : String      read FVdrObservacao         write FVdrObservacao;
    property VdrDataCadastro       : TDateTime   read FVdrDataCadastro       write FVdrDataCadastro;
    property VdrDataNascimento     : TDateTime   read FVdrDataNascimento     write FVdrDataNascimento;
    property VdrStatus             : string      read FVdrStatus             write FVdrStatus;
    property VdrComissao           : Currency    read FVdrComissao           write FVdrComissao;
    property VdrSupervisor         : String      read FVdrSupervisor         write FVdrSupervisor;
    property VdrSenha              : String      read FVdrSenha              write FVdrSenha;
    property VdrLogin              : String      read FVdrLogin              write FVdrLogin;
    property VdrFornecedor         : Integer     read FVdrFornecedor         write FVdrFornecedor;
    property VdrCodSupervisor      : Integer     read FVdrCodSupervisor      write FVdrCodSupervisor;
  End;

  TVendTabelaServico = class
  protected
    FVtsEmpresa       : Integer;
    FVtsId            : Integer;
    FVtsVendedor      : Integer;
    FVtsSequencia     : Integer;
    FVtsTipoServico   : Integer;
    FVtsValor         : Currency;
  Published
    property VtsEmpresa      : Integer    read   FVtsEmpresa       write  FVtsEmpresa;
    property VtsId           : Integer    read   FVtsId            write  FVtsId;
    property VtsVendedor     : Integer    read   FVtsVendedor      write  FVtsVendedor;
    property VtsSequencia    : Integer    read   FVtsSequencia     write  FVtsSequencia;
    property VtsTipoServico  : Integer    read   FVtsTipoServico   write  FVtsTipoServico;
    property VtsValor        : Currency   read   FVtsValor         write  FVtsValor;
  end;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCNPJCPF(pVendedor: Integer; pCNPJ: string): Boolean;
  function RetornarDadosVendedor(pVendedor: Integer; pNomeVendedor: string = ''): TVendedor;

  // Relatorio Comissao Vendedor
  procedure AbrirQueryRelComissaoSintetico(pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoAnalitico(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
  procedure AbrirQueryRelComissaoDetalhado(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
  procedure AbrirQueryRelComissaoSinteticoRdPrint(pOrdem, pVendedor, pCarga, pCFOP: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoAnaliticoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoDevolucaoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoNayna(pEmpresa, pVendedor: Integer; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelVendedor(pVendedor, pEmpresa: Integer; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelEmpresa(pVendedor: Integer);
  procedure AbrirQueryRelComissaoVendedorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
  procedure AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = ''; pOrdem: Integer = 99);
  procedure FecharQueryRelComissaoVendedorPorRecebimento();
  procedure FecharQueryRelComissaoSintetico();
  procedure FecharQueryRelComissaoAnalitico();
  procedure FecharQueryRelComissaoDetalhado();
  procedure FecharQueryRelComissaoSinteticoRdPrint();
  procedure FecharQueryRelComissaoAnaliticoRdPrint();
  procedure FecharQueryRelComissaoNayna();
  procedure FecharQueryRelVendedor();
  procedure FecharQueryRelEmpresa();

  procedure AbrirQueryRelComissaoSinteticoMinasRio(pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoAnaliticoMinasRio(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
  procedure AbrirQueryRelComissaoDetalhadoMinasRio(pDataInicial, pDataFinal: TDate; pVendedor: Integer);

  function RetornarQueryPesquisa(pSupervisor: string = ''): TFDQuery;

  //Filtro
  procedure FiltrarQueryVendedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);

  // Exportar
  procedure ExportarVendedorEmpresasHeranca();
  procedure ExcluirVendedorEmpresaHeranca();

  // Tabela de Serviços
  procedure AbrirQueryListaTabelaServ(pVendedor: Integer);
  procedure AbrirQueryTabelaServ(pAberturaTabelaServ: TParametro);
  function SequencialVendTabelaServ(pVendedor: integer; pTransacao: TFDTransaction): Integer;
  procedure IniciarCadastroTabelaServ(Acao: string; pAberturaTabelaServ: TParametro);
  procedure FinalizarCadastroTabelaServ(Botao, Acao: string);
  function VerificarExistenciaTipoServico(pVendedor, pTipoServico: integer; pTransacao: TFDTransaction): Integer;
  function RetornaDadosTabelaServico(pVendedor, pTipoServico: Integer): TVendTabelaServico;

  function RetornarValorComissaoVendedor(pVendedor, pTipoServico: Integer): Currency;
  procedure CorrigirComissao(pRecDtInicial, pDtRecFinal, pDtEmiInicial, pDtEmiFinal: TDate);

  procedure AbrirQueryListaCFOP();
  procedure FecharQueryListaCFOP();
  procedure AbrirQueryRelComissaoDeduzir(pVendedor, pCarga, pCFOP: string; pDataInicial, pDataFinal: TDate);

  procedure AbrirQueryListaSupervisor();
  procedure AbrirQueryRelComissaoSupervisorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
  procedure AbrirQueryRelComissaoSupervisorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
  procedure AbrirQueryRelComissaoPorRecebimentoAnaliticoParmasoft(pVendedor: string; pDataInicial, pDataFinal: TDate);

  procedure AbrirQueryRelComissaoTecnicoPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
  procedure AbrirQueryRelComissaoTecnicoPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');

  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  procedure AbrirQueryRelResumoVendas(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelResumoVendasAnalitico(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelResumoVendasAnaliticoItem(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);

  function RetornaResumoVendasDevolvido(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate): Currency;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryTabSevicoAnterior, QryTabServicoNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;

    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  DMVendedor.fdqryLISTA_VENDEDOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;

procedure FecharQueryLista;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  DMVendedor.fdqryPESQUISA_VENDEDOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryPESQUISA_VENDEDOR.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryLISTA_VENDEDOR);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(SqlPadrao);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' where ( tb_vendedor.vdr_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome');
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;

  UClassVendedor.AbrirQueryListaSupervisor;

  DMVendedor.fdqryTB_VENDEDOR.Close;
  DMVendedor.fdqryTB_VENDEDOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryTB_VENDEDOR.ParamByName('vdr_id').AsInteger := pAbertura.pInteger01;
  DMVendedor.fdqryTB_VENDEDOR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vVendedorID, vVendedorNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vVendedorID := DMVendedor.fdqryTB_VENDEDORVDR_ID.AsString;
    vVendedorNome := DMVendedor.fdqryTB_VENDEDORVDR_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVendedor.fdqryTB_VENDEDOR.State in [dsEdit, dsInsert]) then
        DMVendedor.fdqryTB_VENDEDOR.Post;

      // Exportar cliente para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassVendedor.ExportarVendedorEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      UClassVendedor.ExcluirVendedorEmpresaHeranca();
      DMVendedor.fdqryTB_VENDEDOR.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMVendedor.fdqryTB_VENDEDOR;
      UClassAuditoria.AuditarQuery('TB_VENDEDOR', 'VENDEDORES', vVendedorID, vVendedorNome, Acao, getNow, QryAnterior, QryNovo, DMVendedor.fdtrnsVendedor, TGlobal.GetInstance.UsuId);
    end;
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Commit;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMVendedor.fdqryTB_VENDEDOR.State in [dsEdit]) then
      DMVendedor.fdqryTB_VENDEDOR.Cancel;
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Rollback;
  end;
  DMVendedor.fdqryTB_VENDEDOR.Close;
  UClassCidade.FecharQueryLista;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  DMVendedor.fdqryLISTA_SUPERVISOR.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMVendedor.fdtrnsVendedor.StartTransaction;
  DMVendedor.fdqryTB_VENDEDOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMVendedor.fdqryTB_VENDEDOR.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMVendedor.fdqryTB_VENDEDORVDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_VENDEDOR');

    // 4 - Preecher os campos chave
    DMVendedor.fdqryTB_VENDEDORVDR_DT_CADASTRO.AsDateTime := getDate;
    DMVendedor.fdqryTB_VENDEDORVDR_STATUS.AsString := 'A';
    DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString := 'F';
    DMVendedor.fdqryTB_VENDEDORVDR_COMISSAO.AsFloat := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMVendedor.fdqryTB_VENDEDOR.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMVendedor.fdtrnsVendedor;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMVendedor.fdqryTB_VENDEDOR.SQL.Text;
    QryAnterior.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('vdr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCNPJCPF(pVendedor: Integer; pCNPJ: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_vendedor ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_vendedor.vdr_empresa = :vdr_empresa) and ');
    Query.SQL.Add('  (tb_vendedor.vdr_id <> :vdr_id) and ');
    Query.SQL.Add('  (tb_vendedor.vdr_cnpj_cpf = :vdr_cnpj_cpf) ');
    Query.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('vdr_id').AsInteger := pVendedor;
    Query.ParamByName('vdr_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosVendedor(pVendedor: Integer; pNomeVendedor: string = ''): TVendedor;
var
  Query: TFDQuery;
  vVendedor: TVendedor;
begin
  vVendedor := TVendedor.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_vendedor.vdr_empresa,                              ');
    Query.SQL.Add('    tb_vendedor.vdr_id,                                   ');
    Query.SQL.Add('    tb_vendedor.vdr_status,                               ');
    Query.SQL.Add('    tb_vendedor.vdr_rsocial_nome,                         ');
    Query.SQL.Add('    tb_vendedor.vdr_comissao,                             ');
    Query.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                     ');
    Query.SQL.Add('    tb_vendedor.vdr_fornecedor,                           ');
    Query.SQL.Add('    tb_vendedor.vdr_supervisor,                           ');
    Query.SQL.Add('    tb_vendedor.vdr_cod_supervisor                        ');
    Query.SQL.Add('from tb_vendedor                                          ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_vendedor.vdr_empresa = :vdr_empresa)            ');

    if (pNomeVendedor = EmptyStr) then
    begin
      Query.SQL.Add('   and                                                    ');
      Query.SQL.Add('      (tb_vendedor.vdr_id = :vdr_id)                      ');
      Query.ParamByName('vdr_id').AsInteger := pVendedor;
    end
    else
    begin
      Query.SQL.Add('   and                                                    ');
      Query.SQL.Add('      (tb_vendedor.vdr_fantasia_apelido = :vdr_nome)      ');
      Query.ParamByName('vdr_nome').AsString := pNomeVendedor;
    end;

    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vVendedor.VdrId               :=   Query.FieldByName('vdr_id').AsInteger;
      vVendedor.VdrRSocialNome      :=   Trim(Query.FieldByName('vdr_rsocial_nome').AsString);
      vVendedor.VdrApelido          :=   Trim(Query.FieldByName('vdr_fantasia_apelido').AsString);
      vVendedor.VdrStatus           :=   Trim(Query.FieldByName('vdr_status').AsString);
      vVendedor.VdrComissao         :=   Query.FieldByName('vdr_comissao').AsCurrency;
      vVendedor.VdrFornecedor       :=   Query.FieldByName('vdr_fornecedor').AsInteger;
      vVendedor.VdrSupervisor       :=   Trim(Query.FieldByName('vdr_supervisor').AsString);
      vVendedor.VdrCodSupervisor    :=   Query.FieldByName('vdr_cod_supervisor').AsInteger;
    end
    else
      vVendedor.VdrId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vVendedor;
end;

procedure AbrirQueryRelComissaoSintetico(pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Close;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('select                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_id,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_fantasia_apelido,                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_comissao,                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' (select                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   from tb_recebimento_item                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');

  if ((TGlobal.GetInstance.EmpCnpj = '46727508000197') or (TGlobal.GetInstance.EmpCnpj = '11726369000364')) then
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                         ')
  else
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                         ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   ) as valor_total,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   cast(((select coalesce(sum(tb_recebimento_item.rit_valor), 0) from tb_recebimento_item                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');

  if ((TGlobal.GetInstance.EmpCnpj = '46727508000197') or (TGlobal.GetInstance.EmpCnpj = '11726369000364')) then
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                         ')
  else
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                         ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   )                                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   ) * tb_vendedor.vdr_comissao / 100 as numeric(15, 2)) as VALOR_COMISSAO                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('  from tb_vendedor                                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('                                                                                                                                                                                ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('  where                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    (tb_vendedor.vdr_empresa = :empresa)                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    (tb_vendedor.vdr_comissao > 0)                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    ((select                                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    from tb_recebimento_item                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')  ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    where                                                                                                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      (                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                  ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');

  if ((TGlobal.GetInstance.EmpCnpj = '46727508000197') or (TGlobal.GetInstance.EmpCnpj = '11726369000364')) then
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                        ')
  else
    DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                        ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      )                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    ) > 0)                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' Order by  VALOR_COMISSAO desc, tb_vendedor.vdr_fantasia_apelido                                                                                                                ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Open();
end;

procedure AbrirQueryRelComissaoSinteticoRdPrint(pOrdem, pVendedor, pCarga, pCFOP: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryRelComissaoSintetico.Close;
  DMVendedor.fdqryRelComissaoSintetico.SQL.Clear;
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('select                                                                                      ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_pedido_venda.pev_vendedor,                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                                                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_vendedor.vdr_comissao,                                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coalesce(tb_pedido_venda.pev_desp_acessoria,0))) as valor_pedido,                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    sum(coalesce(tb_pedido_venda.pev_valor_comissao,0)) as valor_comissao,                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    sum(coalesce(tb_pedido_venda.pev_saldo_flex,0)) as valor_saldo_flex,                    ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    count(distinct(tb_pedido_venda.pev_cliente)) as nr_clientes,                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    count(distinct(tb_pedido_venda.pev_id)) as nr_pedidos,                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (select                                                                                                                                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           coalesce(sum(coalesce(tb_devolucao.dev_total_devolucao,0)),0) as valor_devolvido                                                                                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('         from tb_devolucao                                                                                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           left outer join tb_pedido_venda pedido on (tb_devolucao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedido.pev_id)                          ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           left outer join tb_natureza_operacao on (pedido.pev_empresa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('         where                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('          (                                                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_devolucao.dev_empresa = :pev_empresa)                                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           and                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_devolucao.dev_status = ''N'')                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           and                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_devolucao.dev_origem = ''P'')                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           and                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedor)                      ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           and                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final)             ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('           and                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('            (tb_natureza_operacao.nop_gera_financeiro = ''S'')                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('          )                                                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('         ) as valor_devolvido,                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (select                                                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       coalesce(sum(coalesce(tb_devolucao.dev_valor_comissao,0)),0) as valor_dev_comissao   ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     from tb_devolucao                                                                      ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_pedido_venda pedido on (tb_devolucao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedido.pev_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_natureza_operacao on (pedido.pev_empresa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     where                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (                                                                                     ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_empresa = :pev_empresa)                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_status = ''N'')                                                   ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedor)                          ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final)                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      )                                                                                     ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ) as valor_dev_comissao,                                                                         ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     (select                                                                                          ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       coalesce(sum(coalesce(tb_devolucao.dev_saldo_flex,0)),0) as valor_dev                          ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     from tb_devolucao                                                                                ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_pedido_venda pedido on (tb_devolucao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedido.pev_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_natureza_operacao on (pedido.pev_empresa = tb_natureza_operacao.nop_empresa) and (pedido.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     where                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (                                                                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_empresa = :pev_empresa)                                                     ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_status = ''N'')                                                             ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_origem = ''P'')                                                             ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedor)                                    ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final)                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      )                                                                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ) as saldo_flex_dev                                                                              ');

  if (pCFOP <> EmptyStr) then
  begin
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ,                                                                                                ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     (select                                                                                          ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       (sum(coalesce(tb_deduzir_valor.pev_valor_total,0)) - sum(coalesce(tb_deduzir_valor.pev_desp_acessoria,0))) ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     from tb_pedido_venda tb_deduzir_valor                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_natureza_operacao tb_nat_deduzir on (tb_deduzir_valor.pev_empresa = tb_nat_deduzir.nop_empresa) and (tb_deduzir_valor.pev_natureza_operacao = tb_nat_deduzir.nop_id) ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     where                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (                                                                                               ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_valor.pev_empresa = :pev_empresa)                                                 ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_valor.pev_status <> ''C'')                                                        ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_valor.pev_status = ''F'')                                                         ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_valor.pev_vendedor = tb_pedido_venda.pev_vendedor)                                ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(pCFOP);
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_valor.pev_dt_faturamento between :data_inicial and :data_final)                   ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       )                                                                                              ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ) as deduzir_valor,                                                                              ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     (select                                                                                          ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       sum(coalesce(tb_deduzir_comissao.pev_valor_comissao,0))                                        ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     from tb_pedido_venda tb_deduzir_comissao                                                         ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_natureza_operacao tb_nat_deduzir on (tb_deduzir_comissao.pev_empresa = tb_nat_deduzir.nop_empresa) and (tb_deduzir_comissao.pev_natureza_operacao = tb_nat_deduzir.nop_id) ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     where                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (                                                                                               ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_comissao.pev_empresa = :pev_empresa)                                              ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_comissao.pev_status <> ''C'')                                                     ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_comissao.pev_status = ''F'')                                                      ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_comissao.pev_vendedor = tb_pedido_venda.pev_vendedor)                             ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(pCFOP);
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                            ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_deduzir_comissao.pev_dt_faturamento between :data_inicial and :data_final)                ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       )                                                                                              ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ) as deduzir_comissao                                                                            ');
  end
  else
  begin
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    ,                                                                                                ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coalesce(tb_pedido_venda.pev_valor_total,0))) as deduzir_valor,                       ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (sum(coalesce(tb_pedido_venda.pev_valor_total,0)) - sum(coalesce(tb_pedido_venda.pev_valor_total,0))) as deduzir_comissao                     ');
  end;

  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('from tb_pedido_venda                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('  left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' where                                                                                             ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (                                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_empresa = :pev_empresa)                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_status <> ''C'')                                                        ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                   ');

  if (pVendedor <> EmptyStr) then
  begin
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_vendedor = ' + pVendedor + ')' );
  end;

  if (pCarga <> EmptyStr) then
  begin
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_carga = ' + pCarga + ')' );
  end;

  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    )                                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' group by tb_pedido_venda.pev_vendedor, tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_comissao ');

  if (pOrdem = 'VALOR COMISSAO') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by valor_comissao desc  ')
  else
  if (pOrdem = 'TOTAL VENDA') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by valor_pedido desc  ')
  else
  if (pOrdem = 'NR CLIENTES') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by nr_clientes desc  ')
  else
  if (pOrdem = 'NR PEDIDOS') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by nr_pedidos desc  ');

  DMVendedor.fdqryRelComissaoSintetico.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoSintetico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoSintetico.ParamByName('data_final').AsDate := pDataFinal;

  DMVendedor.fdqryRelComissaoSintetico.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomrecvend.txt');

  DMVendedor.fdqryRelComissaoSintetico.Open();
  //raise Exception.Create(DMVendedor.fdqryRelComissaoSintetico.Text);
end;

procedure AbrirQueryRelComissaoAnaliticoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoAnalitico.Close();
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('pev_vendedor').AsString := pVendedor;
  DMVendedor.fdqryRelComissaoAnalitico.Open();
end;

procedure AbrirQueryRelComissaoDevolucaoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoDevolucao.Close();
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('dev_vendedor').AsString := pVendedor;
  DMVendedor.fdqryRelComissaoDevolucao.Open();
end;

procedure AbrirQueryRelComissaoAnalitico(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_ANALITICO);
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('      (tb_recebimento.rec_origem = ''PDV'')                                                     ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');

  if ((TGlobal.GetInstance.EmpCnpj = '46727508000197') or (TGlobal.GetInstance.EmpCnpj = '11726369000364')) then
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))             ')
  else
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))             ');

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                           ');

  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ');

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   )                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   cli_rsocial_nome,                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_pdv.pdv_id  ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Open();
end;

procedure AbrirQueryRelComissaoDeduzir(pVendedor, pCarga, pCFOP: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  if (Trim(pCFOP) <> EmptyStr) then
  begin
    DMVendedor.fdqryRelComissaoDeduzir.Close;
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryRelComissaoDeduzir);
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Clear;
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add(SqlPadrao);

    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add(' where                                                                                             ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('    (                                                                                              ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('      (tb_pedido_venda.pev_empresa = :pev_empresa)                                                 ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('     and                                                                                           ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('      (tb_pedido_venda.pev_status <> ''C'')                                                        ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add(pCFOP);
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('     and                                                                                           ');
    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('      (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                   ');

    if (pVendedor <> EmptyStr) then
    begin
      DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('     and                                                                                           ');
      DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('      (tb_pedido_venda.pev_vendedor = ' + pVendedor + ')' );
    end;

    if (pCarga <> EmptyStr) then
    begin
      DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('     and                                                                                           ');
      DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('      (tb_pedido_venda.pev_carga = ' + pCarga + ')' );
    end;

    DMVendedor.fdqryRelComissaoDeduzir.SQL.Add('    )                                                                                              ');

    DMVendedor.fdqryRelComissaoDeduzir.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMVendedor.fdqryRelComissaoDeduzir.ParamByName('data_inicial').AsDate := pDataInicial;
    DMVendedor.fdqryRelComissaoDeduzir.ParamByName('data_final').AsDate := pDataFinal;

    DMVendedor.fdqryRelComissaoDeduzir.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomrecvendsint.txt');

    DMVendedor.fdqryRelComissaoDeduzir.Open();
  end;
end;

procedure AbrirQueryRelComissaoDetalhado(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_DETALHADO);
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('      (tb_recebimento.rec_origem = ''PDV'')                                                     ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');

  if ((TGlobal.GetInstance.EmpCnpj = '46727508000197') or (TGlobal.GetInstance.EmpCnpj = '11726369000364')) then
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))             ')
  else
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))             ');

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                           ');
  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   )                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_documento,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                               ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido,                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_especie_moeda                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_recebimento.rec_id  ');

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Open();
end;

procedure AbrirQueryRelComissaoNayna(pEmpresa, pVendedor: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Close;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('pev_empresa').AsInteger := pEmpresa;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('pev_vendedor').AsInteger := pVendedor;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('DataInicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('DataFinal').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Open();
end;

procedure AbrirQueryRelComissaoVendedorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
var
  QueryRecebimento, QueryDevolvido, QueryJuros, QueryMulta: TFDQuery;
  vIndice: string;
  vComissao, vTotal: Currency;
  vPodePassarDetalhes: Boolean;
begin
  QueryRecebimento := TFDQuery.Create(nil);
  try
    QueryRecebimento.Connection := DMBase.fdconBase;
    QueryRecebimento.Transaction := DMVendedor.fdtrnsVendedor;
    QueryRecebimento.Close;
    QueryRecebimento.SQL.Clear;
    QueryRecebimento.SQL.Add(' select                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('     tb_recebimento.rec_vendedor,                                                                                                                                      ');
    QueryRecebimento.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_recebido,                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao as numeric(15,2)) / 100), 0) as valor_comissao                                 ');
    QueryRecebimento.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
    QueryRecebimento.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
    QueryRecebimento.SQL.Add('    left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                       ');
    QueryRecebimento.SQL.Add(' where                                                                                                                                                                 ');
    QueryRecebimento.SQL.Add('    (                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento.rec_origem <> ''NF.EMIT'')                                                                                                                      ');

    if (pLocalVenda <> EmptyStr) then
      QueryRecebimento.SQL.Add(pLocalVenda);

    if (pVendedor = EmptyStr) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
    end
    else
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
      QueryRecebimento.ParamByName('rec_vendedor').AsString := pVendedor;
    end;

    if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
    end;

    QueryRecebimento.SQL.Add('    )                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add(' group by tb_recebimento.rec_vendedor,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('          tb_vendedor.vdr_fantasia_apelido                                                                                                                             ');
    QueryRecebimento.SQL.Add('  order by valor_comissao desc                                                                                                                                         ');

    QueryRecebimento.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    QueryRecebimento.Open;

    //Preparo o Memory Table
    DMVendedor.fdmComissaoRec.Close;
    DMVendedor.fdmComissaoRec.Open;
    DMVendedor.fdmComissaoRec.EmptyDataSet;

    //Ordena memory table
    case (pOrdem) of
      0 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorRepresentante';
      1 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorComissao';
      2 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorDevolvido';
      3 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorJuros';
      4 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorMulta';
      5 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorTotal';
    end;

    //Termina ordenação Memory table

    if (QueryRecebimento.RecordCount > 0) then
    begin
      QueryRecebimento.First;
      while not(QueryRecebimento.Eof) do
      begin
        vPodePassarDetalhes := False;

        if not(DMVendedor.fdmComissaoRec.Locate('CR_VENDEDOR', QueryRecebimento.FieldByName('rec_vendedor').AsInteger, [])) then
          vPodePassarDetalhes := True;

        DMVendedor.fdmComissaoRec.Insert;
          DMVendedor.fdqryComissaoRecCR_VENDEDOR.AsInteger      := QueryRecebimento.FieldByName('rec_vendedor').AsInteger;
          DMVendedor.fdqryComissaoRecCR_NOME_VENDEDOR.AsString  := QueryRecebimento.FieldByName('vdr_fantasia_apelido').AsString;
          DMVendedor.fdqryComissaoRecCR_VLR_RECEBIDO.AsCurrency := QueryRecebimento.FieldByName('valor_recebido').AsCurrency;

          if (vPodePassarDetalhes) then
          begin
            //Calculo as Devolução
            QueryDevolvido := TFDQuery.Create(nil);
            QueryDevolvido.Connection := DMBase.fdconBase;
            QueryDevolvido.Transaction := DMVendedor.fdtrnsVendedor;
            QueryDevolvido.Close;
            QueryDevolvido.SQL.Clear;
            QueryDevolvido.SQL.Add(' select                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_devolvido,                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao as numeric(15,2)) / 100), 0) as valor_comissao_devolvido                       ');
            QueryDevolvido.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryDevolvido.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryDevolvido.SQL.Add(' where                                                                                                                                                                 ');
            QueryDevolvido.SQL.Add('    (                                                                                                                                                                  ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                                     ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//            if (pLocalVenda <> EmptyStr) then
//              QueryDevolvido.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryDevolvido.SQL.Add('    and                                                                                                                                                              ');
              QueryDevolvido.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryDevolvido.SQL.Add('    )                                                                                                                                                                  ');

            QueryDevolvido.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomrecvend.txt');

            QueryDevolvido.Open;

            if (QueryDevolvido.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := QueryDevolvido.FieldByName('valor_devolvido').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := QueryDevolvido.FieldByName('valor_comissao_devolvido').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := 0;
            end;

            //Calculo os juros
            QueryJuros := TFDQuery.Create(nil);
            QueryJuros.Connection := DMBase.fdconBase;
            QueryJuros.Transaction := DMVendedor.fdtrnsVendedor;
            QueryJuros.Close;
            QueryJuros.SQL.Clear;
            QueryJuros.SQL.Add(' select                                                                                                                                                                ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0)) as valor_juros,                                                                                                  ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao / 100)) as valor_comissao_juros                                               ');
            QueryJuros.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryJuros.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryJuros.SQL.Add(' where                                                                                                                                                                 ');
            QueryJuros.SQL.Add('    (                                                                                                                                                                  ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                   ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryJuros.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryJuros.SQL.Add('    and                                                                                                                                                              ');
              QueryJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryJuros.SQL.Add('    )                                                                                                                                                                  ');
            QueryJuros.Open;
            if (QueryJuros.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := QueryJuros.FieldByName('valor_juros').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := QueryJuros.FieldByName('valor_comissao_juros').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := 0;
            end;

            //Calculo a multa
            QueryMulta := TFDQuery.Create(nil);
            QueryMulta.Connection := DMBase.fdconBase;
            QueryMulta.Transaction := DMVendedor.fdtrnsVendedor;
            QueryMulta.Close;
            QueryMulta.SQL.Clear;
            QueryMulta.SQL.Add(' select                                                                                                                                                                ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0)) as valor_multa,                                                                                                  ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao / 100)) as valor_comissao_multa                                               ');
            QueryMulta.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryMulta.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryMulta.SQL.Add(' where                                                                                                                                                                 ');
            QueryMulta.SQL.Add('    (                                                                                                                                                                  ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                   ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryMulta.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryMulta.SQL.Add('    and                                                                                                                                                              ');
              QueryMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryMulta.SQL.Add('    )                                                                                                                                                                  ');

            QueryMulta.Open;

            if (QueryMulta.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := QueryMulta.FieldByName('valor_multa').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := QueryMulta.FieldByName('valor_comissao_multa').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := 0;
            end;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency     := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency     := 0;
          end;

          //Acho o valor da comissão com as deduções
          vComissao := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_comissao').AsCurrency -
                                                      (DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency)), 2);
          //Acho o valor total com as deduçoes
          vTotal := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_recebido').AsCurrency -
                                                   (DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency)), 2);

          if (vComissao > 0) then
          begin  //Calculo a comissão média
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar(((vComissao / vTotal) * 100), 2);
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := vComissao;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := 0;
          end;

        DMVendedor.fdmComissaoRec.Post;
        QueryRecebimento.Next;
      end;
    end;
    QueryRecebimento.Close;

    //Filtro as tabelas necessarias para o relatório analitico
    if (pTipo = 'A') then
      UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor, pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal, pLocalVenda, pOrdem);

  finally
    DMVendedor.fdmComissaoRec.Refresh;
    FreeAndNil(QueryRecebimento);
  end;
end;

procedure AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = ''; pOrdem: Integer = 99);
var
  SqlPadrao: String;
begin
  //Filtro os recebimentos do período
  DMVendedor.fdqryComissaoRecLista.Close;
  DMVendedor.fdqryComissaoRecLista.SQL.Clear;
  DMVendedor.fdqryComissaoRecLista.SQL.Add('   select                                                                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id,                                                                                                                                             ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_dt_emissao,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento_item.rit_dt_acao,                                                                                                                                   ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_vendedor,                                                                                                                                       ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_perc_comissao,                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_cliente,                                                                                                                                        ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                                                                                       ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_origem,                                                                                                                                         ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id_origem,                                                                                                                                      ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     sum(coalesce(tb_recebimento_item.rit_valor, 0)) as valor_recebido,                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     sum(coalesce((tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao as numeric(15,2)) / 100), 0)) as valor_comissao                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' from tb_recebimento_item                                                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                       ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' where                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    (                                                                                                                                                                   ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                          ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                                ');
//  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
//  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_valor > 0)                                                                                                                             ');

  if (pLocalVenda <> EmptyStr) then
    DMVendedor.fdqryComissaoRecLista.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecLista.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecLista.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecLista.SQL.Add('  group by tb_recebimento.rec_id,                                                                                                                                      ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_dt_emissao,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento_item.rit_dt_acao,                                                                                                                              ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_vendedor,                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_vendedor.vdr_fantasia_apelido,                                                                                                                             ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_perc_comissao,                                                                                                                             ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_cliente,                                                                                                                                   ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_cliente.cli_rsocial_nome,                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_origem,                                                                                                                                    ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('         tb_recebimento.rec_id_origem                                                                                                                                  ');

  //Ordena memory table
  case (pOrdem) of
    0 : DMVendedor.fdqryComissaoRecLista.SQL.Add('  order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_recebimento.rec_id  ');
  end;

  DMVendedor.fdqryComissaoRecLista.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreclista.txt');

  //Abre a tabela
  DMVendedor.fdqryComissaoRecLista.Open();

  //***********************************************************************************************************************************
  //Filtro devoluções do período
  DMVendedor.fdqryComissaoRecDev.Close;
  DMVendedor.fdqryComissaoRecDev.SQL.Clear;
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  select                                                                                                                                                               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id,                                                                                                                                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_vendedor,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_perc_comissao,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_cliente,                                                                                                                                      ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_origem,                                                                                                                                       ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id_origem,                                                                                                                                    ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce(tb_recebimento_item.rit_valor, 0) as valor_devolvido,                                                                                                   ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce((tb_recebimento_item.rit_valor) * (tb_recebimento.rec_perc_comissao / 100), 0) as valor_comissao_devolvido                                              ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  from tb_recebimento_item                                                                                                                                             ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                       ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//  if (pLocalVenda <> EmptyStr) then
//    DMVendedor.fdqryComissaoRecDev.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecDev.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecDev.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecDev.Open();

  //***********************************************************************************************************************************
  //Filtro Juros do período
  DMVendedor.fdqryComissaoRecJuros.Close;
  DMVendedor.fdqryComissaoRecJuros.SQL.Clear;
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  select                                                                                                                                                               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id,                                                                                                                                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_vendedor,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_perc_comissao,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_cliente,                                                                                                                                      ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_origem,                                                                                                                                       ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id_origem,                                                                                                                                    ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_valor_juros, 0) as valor_juros,                                                                                                      ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao / 100) as valor_comissao_juros                                                   ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  from tb_recebimento_item                                                                                                                                             ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                          ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                      ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if (pLocalVenda <> EmptyStr) then
    DMVendedor.fdqryComissaoRecJuros.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecJuros.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecJuros.Open();

  //***********************************************************************************************************************************
  //Filtro Multa do período
  DMVendedor.fdqryComissaoRecMulta.Close;
  DMVendedor.fdqryComissaoRecMulta.SQL.Clear;
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  select                                                                                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id,                                                                                                                                           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_vendedor,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_perc_comissao,                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_cliente,                                                                                                                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                                                                                                     ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_origem,                                                                                                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id_origem,                                                                                                                                    ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_valor_multa, 0) as valor_multa,                                                                                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao / 100) as valor_comissao_multa                                                   ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  from tb_recebimento_item                                                                                                                                             ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                          ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if (pLocalVenda <> EmptyStr) then
    DMVendedor.fdqryComissaoRecMulta.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecMulta.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecMulta.Open();
end;

procedure FecharQueryRelComissaoVendedorPorRecebimento();
begin
  DMVendedor.fdmComissaoRec.Close;
  DMVendedor.fdqryComissaoRecLista.Close;
  DMVendedor.fdqryComissaoRecDev.Close;
  DMVendedor.fdqryComissaoRecJuros.Close;
  DMVendedor.fdqryComissaoRecMulta.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSintetico();
begin
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoAnalitico();
begin
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoDetalhado();
begin
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoNayna();
begin
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSinteticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoSintetico.Close;
  DMVendedor.fdqryRelComissaoDeduzir.Close;
  DMVendedor.fdqryRelComissaoAnalitico.Close;
  DMVendedor.fdqryRelComissaoDevolucao.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoAnaliticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoAnalitico.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

function RetornarQueryPesquisa(pSupervisor: string = ''): TFDQuery;
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryPESQUISA_VENDEDOR);
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(SqlPadrao);

  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(' where                                         ');
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add('       (tb_vendedor.vdr_empresa = :vdr_empresa)        ');

  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add('    and (tb_vendedor.vdr_status = ''A'')        ');

  if (pSupervisor <> EmptyStr) then
    DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add('   and (tb_vendedor.vdr_supervisor = ''S'')  ');

  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome         ');
  DMVendedor.fdqryPESQUISA_VENDEDOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMVendedor.fdqryPESQUISA_VENDEDOR;
end;

// Exportar
procedure ExportarVendedorEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update or insert into TB_VENDEDOR (VDR_EMPRESA, VDR_ID, VDR_TIPO_PESSOA, VDR_RSOCIAL_NOME, VDR_FANTASIA_APELIDO,          ');
    Query.SQL.Add('                                     VDR_CNPJ_CPF, VDR_IE_RG, VDR_ENDERECO, VDR_COMPLEMENTO, VDR_NUMERO, VDR_BAIRRO,        ');
    Query.SQL.Add('                                     VDR_CIDADE, VDR_CEP, VDR_TELEFONE, VDR_FAX, VDR_CELULAR, VDR_EMAIL, VDR_CONTATO,       ');
    Query.SQL.Add('                                     VDR_OBSERVACAO, VDR_DT_CADASTRO, VDR_DT_NASCIMENTO, VDR_STATUS, VDR_COMISSAO,          ');
    Query.SQL.Add('                                     VDR_SUPERVISOR, VDR_SENHA, VDR_LOGIN, VDR_OBJETIVO_VENDA, VDR_PREMIO_OBJ_VENDA,        ');
    Query.SQL.Add('                                     VDR_ADIMPLENCIA, VDR_PREMIO_ADIMPLENCIA, VDR_FORNECEDOR, VDR_COD_SUPERVISOR)           ');
    Query.SQL.Add('  values (:VDR_EMPRESA, :VDR_ID, :VDR_TIPO_PESSOA, :VDR_RSOCIAL_NOME, :VDR_FANTASIA_APELIDO, :VDR_CNPJ_CPF, :VDR_IE_RG,     ');
    Query.SQL.Add('          :VDR_ENDERECO, :VDR_COMPLEMENTO, :VDR_NUMERO, :VDR_BAIRRO, :VDR_CIDADE, :VDR_CEP, :VDR_TELEFONE, :VDR_FAX,        ');
    Query.SQL.Add('          :VDR_CELULAR, :VDR_EMAIL, :VDR_CONTATO, :VDR_OBSERVACAO, :VDR_DT_CADASTRO, :VDR_DT_NASCIMENTO, :VDR_STATUS,       ');
    Query.SQL.Add('          :VDR_COMISSAO, :VDR_SUPERVISOR, :VDR_SENHA, :VDR_LOGIN, :VDR_OBJETIVO_VENDA, :VDR_PREMIO_OBJ_VENDA,               ');
    Query.SQL.Add('          :VDR_ADIMPLENCIA, :VDR_PREMIO_ADIMPLENCIA, :VDR_FORNECEDOR, :VDR_COD_SUPERVISOR)                                  ');
    Query.SQL.Add('  matching (VDR_EMPRESA, VDR_ID)                                                                                            ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_VENDEDOR.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMVendedor.fdqryTB_VENDEDOR, 'VDR_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;

end;

procedure ExcluirVendedorEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_VENDEDOR               ');
    Query.SQL.Add(' where (VDR_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (VDR_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_VENDEDOR.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryRelVendedor(pVendedor, pEmpresa: Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Close;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Clear;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' select                                                                                                                                                                          ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_empresa,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_id,                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_tipo_pessoa,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_rsocial_nome,                                                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cnpj_cpf,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_ie_rg,                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_endereco,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_complemento,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_numero,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_bairro,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cidade,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cep,                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_telefone,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_fax,                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_celular,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_email,                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_contato,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_observacao,                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_dt_cadastro,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_dt_nascimento,                                                                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_status,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_comissao,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_empresa.emp_fantasia                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' from tb_vendedor                                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('    left outer join tb_empresa on (tb_vendedor.vdr_empresa = tb_empresa.emp_id)                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' where                                                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     (                                                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_status = ''A'')                                                                                                                                          ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                                                                                            ');

  if (pEmpresa > 0) then
  begin
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                       ');
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_empresa = :vdr_empresa)                                                                                                                                ');
  end;

  if (pVendedor > 0) then
  begin
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                       ');
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_id = :vdr_id)                                                                                                                                          ');
  end;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       ((select                                                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           sum(tb_pedido_venda.pev_valor_total)                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       from tb_pedido_venda                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           where                                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         (                                                                                                                                                                       ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa)                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('          )) > 0)                                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       or                                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       ((select                                                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         Sum(tb_devolucao.dev_total_devolucao)                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       from tb_pedido_venda                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('          left outer join tb_devolucao on (tb_pedido_venda.pev_empresa = tb_devolucao.dev_empresa) and (tb_pedido_venda.pev_id = tb_devolucao.dev_pedido) and (tb_pedido_venda.pev_vendedor = tb_devolucao.dev_vendedor)  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       where                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         (                                                                                                                                                                       ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa)                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         )) > 0)                                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('    )                                                                                                                                                                            ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_empresa                                                                                                              ');

  if (pEmpresa > 0) then
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('vdr_empresa').AsInteger := pEmpresa;

  if (pVendedor > 0) then
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('vdr_id').AsInteger := pVendedor;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('DataInicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('DataFinal').AsDate := pDataFinal;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Open();
end;

procedure FecharQueryRelVendedor();
begin
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure AbrirQueryRelEmpresa(pVendedor: Integer);
begin
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Close;
  DMVendedor.fdqryREL_EMPRESA_NAYNA.ParamByName('vdr_id').AsInteger := pVendedor;
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Open();
end;

procedure FecharQueryRelEmpresa();
begin
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

//Filtro
procedure FiltrarQueryVendedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryLISTA_VENDEDOR);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(SqlPadrao);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' where ( tb_vendedor.vdr_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pCodigo <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_status = ' + QuotedStr(pStatus) + ')');

  if (pTipoPessoa <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_tipo_pessoa = ' + QuotedStr(pTipoPessoa) + ')');

  if (pIeRg <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_ie_rg = ' + QuotedStr(pIeRg) + ')');

  if (pCnpjCpf <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_cnpj_cpf = ' + QuotedStr(pCnpjCpf) + ')');

  if (pCidade <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_cidade = ' + pCidade + ')');

  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome');
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;

// Tabela de Serviços
procedure AbrirQueryListaTabelaServ(pVendedor: Integer);
begin
  DMVendedor.fdqryLISTA_VEND_TABELA_SERV.Close;
  DMVendedor.fdqryLISTA_VEND_TABELA_SERV.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryLISTA_VEND_TABELA_SERV.ParamByName('vts_vendedor').AsInteger := pVendedor;
  DMVendedor.fdqryLISTA_VEND_TABELA_SERV.Open;
end;

procedure AbrirQueryTabelaServ(pAberturaTabelaServ: TParametro);
begin
  DMVendedor.fdqryTB_VEND_TABELA_SERV.Close;
  DMVendedor.fdqryTB_VEND_TABELA_SERV.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryTB_VEND_TABELA_SERV.ParamByName('vts_id').AsInteger := pAberturaTabelaServ.pInteger01;
  DMVendedor.fdqryTB_VEND_TABELA_SERV.Open;
end;

function SequencialVendTabelaServ(pVendedor: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_vendedor_tabela_serv.vts_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_vendedor_tabela_serv                                                  ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_vendedor_tabela_serv.vts_empresa = :vts_empresa) and                    ');
    Query.SQL.Add('  (tb_vendedor_tabela_serv.vts_vendedor = :vts_vendedor)                      ');
    Query.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('vts_vendedor').AsInteger := pVendedor;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IniciarCadastroTabelaServ(Acao: string; pAberturaTabelaServ: TParametro);
begin
  DMVendedor.fdqryTB_VEND_TABELA_SERV.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAberturaTabelaServ.pInteger01 := 0;
    AbrirQueryTabelaServ(pAberturaTabelaServ);

    // 2 - Incluir o novo registro
    DMVendedor.fdqryTB_VEND_TABELA_SERV.Insert;

    // 3 - Buscar o ultimo sequencial
    DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_VENDEDOR.AsInteger := pAberturaTabelaServ.pInteger02;
    DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_VENDEDOR_TABELA_SERV');
    DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_SEQUENCIA.AsInteger := UClassVendedor.SequencialVendTabelaServ(pAberturaTabelaServ.pInteger02, DMVendedor.fdtrnsVendedor);
    DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_VALOR.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTabelaServ(pAberturaTabelaServ);
    // 2 - Colocar o dataset em modo de edição
    DMVendedor.fdqryTB_VEND_TABELA_SERV.Edit;

    // Copiar Query para Auditar
    QryTabSevicoAnterior := TFDQuery.Create(nil);
    QryTabSevicoAnterior.Connection := DMBase.fdconBase;
    QryTabSevicoAnterior.Transaction := DMVendedor.fdtrnsVendedor;
    QryTabSevicoAnterior.Close;
    QryTabSevicoAnterior.SQL.Clear;
    QryTabSevicoAnterior.SQL.Text := DMVendedor.fdqryTB_VEND_TABELA_SERV.SQL.Text;
    QryTabSevicoAnterior.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryTabSevicoAnterior.ParamByName('vts_id').AsInteger := pAberturaTabelaServ.pInteger01;
    QryTabSevicoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTabelaServ(pAberturaTabelaServ);
  end;
end;

procedure FinalizarCadastroTabelaServ(Botao, Acao: string);
var
  vComposicao: string;
begin
  vComposicao := 'SEQ: ' + DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_SEQUENCIA.AsString + ' TIPO SERVICO: ' + DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVendedor.fdqryTB_VEND_TABELA_SERV.State in [dsInsert, dsEdit]) then
        DMVendedor.fdqryTB_VEND_TABELA_SERV.Post;
    end
    else
    if (Acao = 'E') then
    begin   // Deletar  Unidade
      if (DMVendedor.fdqryTB_VEND_TABELA_SERV.Active) then
        DMVendedor.fdqryTB_VEND_TABELA_SERV.Delete;
    end;
     if (Acao <> 'V') then
    begin
      QryTabServicoNovo := DMVendedor.fdqryTB_VEND_TABELA_SERV;
      UClassAuditoria.AuditarQuery('TB_VENDEDOR', 'VEND TABELA SERVICOS', DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_VENDEDOR.AsString, vComposicao, Acao, getNow, QryTabSevicoAnterior, QryTabServicoNovo, DMVendedor.fdtrnsVendedor, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMVendedor.fdqryTB_VEND_TABELA_SERV.State in [dsEdit, dsInsert]) then
      DMVendedor.fdqryTB_VEND_TABELA_SERV.Cancel;
  end;
  DMVendedor.fdqryTB_VEND_TABELA_SERV.Close;
end;

function VerificarExistenciaTipoServico(pVendedor, pTipoServico: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(tb_vendedor_tabela_serv.vts_sequencia, 0) as vts_sequencia  ');
    Query.SQL.Add('from tb_vendedor_tabela_serv                                                ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_vendedor_tabela_serv.vts_empresa = :vts_empresa) and                  ');
    Query.SQL.Add('  (tb_vendedor_tabela_serv.vts_vendedor = :vts_vendedor) and                ');
    Query.SQL.Add('  (tb_vendedor_tabela_serv.vts_tipo_servico = :vts_tipo_servico)            ');
    Query.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('vts_vendedor').AsInteger := pVendedor;
    Query.ParamByName('vts_tipo_servico').AsInteger := pTipoServico;
    Query.Open;
    Result := Query.FieldByName('vts_sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaDadosTabelaServico(pVendedor, pTipoServico: Integer): TVendTabelaServico;
var
  Query: TFDQuery;
  vVendTabelaServ: TVendTabelaServico;
begin
  vVendTabelaServ := TVendTabelaServico.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                          ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_empresa,                        ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_id,                             ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_vendedor,                       ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_sequencia,                      ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_tipo_servico,                   ');
    Query.SQL.Add('         tb_vendedor_tabela_serv.vts_valor                           ');
    Query.SQL.Add('     from tb_vendedor_tabela_serv                                    ');
    Query.SQL.Add(' where                                                           ');
    Query.SQL.Add('       (tb_vendedor_tabela_serv.vts_empresa = :vts_empresa)          ');
    Query.SQL.Add('   and (tb_vendedor_tabela_serv.vts_vendedor = :vts_vendedor)        ');
    Query.SQL.Add('   and (tb_vendedor_tabela_serv.vts_tipo_servico = :vts_tipo_servico)');

    Query.ParamByName('vts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('vts_vendedor').AsInteger := pVendedor;
    Query.ParamByName('vts_tipo_servico').AsInteger := pTipoServico;
    Query.Open();

    if (Query.RecordCount > 0) then
    begin
      vVendTabelaServ.VtsId          := Query.FieldByName('vts_id').AsInteger;
      vVendTabelaServ.VtsVendedor    := Query.FieldByName('vts_vendedor').AsInteger;
      vVendTabelaServ.VtsSequencia   := Query.FieldByName('vts_sequencia').AsInteger;
      vVendTabelaServ.VtsTipoServico := Query.FieldByName('vts_tipo_servico').AsInteger;
      vVendTabelaServ.VtsValor       := Query.FieldByName('vts_valor').AsCurrency;
    end
    else
    begin
      vVendTabelaServ.VtsId := 0;
      vVendTabelaServ.VtsVendedor := 0;
    end;

    Result := vVendTabelaServ;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarValorComissaoVendedor(pVendedor, pTipoServico: Integer): Currency;
var
  vObjVendTabelaServico: TVendTabelaServico;
  vObjVendedor: TVendedor;
begin
  if (pTipoServico > 0) then
  begin
    vObjVendTabelaServico := UClassVendedor.RetornaDadosTabelaServico(pVendedor, pTipoServico);
    try
      if (vObjVendTabelaServico.VtsId > 0) then
      begin
        Result := vObjVendTabelaServico.VtsValor;
        Exit;
      end;
    finally
        FreeAndNil(vObjVendTabelaServico);
    end;
  end;

  vObjVendedor := UClassVendedor.RetornarDadosVendedor(pVendedor);
  try
    Result := vObjVendedor.VdrComissao;
  finally
    FreeAndNil(vObjVendedor);
  end;
end;

procedure CorrigirComissao(pRecDtInicial, pDtRecFinal, pDtEmiInicial, pDtEmiFinal: TDate);
var
  Query: TFDQuery;
begin

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_recebimento set                                                                                ');
    Query.SQL.Add('    tb_recebimento.rec_perc_comissao = (select                                                            ');
    Query.SQL.Add('                                               tb_vendedor.vdr_comissao                                   ');
    Query.SQL.Add('                                        from tb_vendedor                                                  ');
    Query.SQL.Add('                                        where                                                             ');
    Query.SQL.Add('                                          (                                                               ');
    Query.SQL.Add('                                            (tb_vendedor.vdr_empresa = :rec_empresa)                      ');
    Query.SQL.Add('                                           and                                                            ');
    Query.SQL.Add('                                            (tb_vendedor.vdr_id = tb_recebimento.rec_vendedor)            ');
    Query.SQL.Add('                                           )                                                              ');
    Query.SQL.Add('                                        ),                                                                ');
    Query.SQL.Add('   tb_recebimento.rec_valor_comissao =  ((tb_recebimento.rec_valor * (select                              ');
    Query.SQL.Add('                                               tb_vendedor.vdr_comissao                                   ');
    Query.SQL.Add('                                            from tb_vendedor                                              ');
    Query.SQL.Add('                                            where                                                         ');
    Query.SQL.Add('                                              (                                                           ');
    Query.SQL.Add('                                                (tb_vendedor.vdr_empresa = :rec_empresa)                  ');
    Query.SQL.Add('                                              and                                                         ');
    Query.SQL.Add('                                                (tb_vendedor.vdr_id = tb_recebimento.rec_vendedor)        ');
    Query.SQL.Add('                                              )                                                           ');
    Query.SQL.Add('                                            )) / 100)                                                     ');
    Query.SQL.Add(' where                                                                                                    ');
    Query.SQL.Add('       (                                                                                                  ');
    Query.SQL.Add('          (tb_recebimento.rec_empresa = :rec_empresa)                                                     ');
    Query.SQL.Add('       and                                                                                                ');
    Query.SQL.Add('          (tb_recebimento.rec_vendedor > 0)                                                               ');
    Query.SQL.Add('       and                                                                                                ');
    Query.SQL.Add('          (tb_recebimento.rec_valor_comissao = 0)                                                         ');
    Query.SQL.Add('       )                                                                                                  ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL();
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaCFOP();
begin
  DMVendedor.fdqryLISTA_CFOP.Close;
  DMVendedor.fdqryLISTA_CFOP.ParamByName('ccd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryLISTA_CFOP.Open();
end;

procedure FecharQueryListaCFOP();
begin
  DMVendedor.fdqryLISTA_CFOP.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure AbrirQueryListaSupervisor();
begin
  DMVendedor.fdqryLISTA_SUPERVISOR.Close;
  DMVendedor.fdqryLISTA_SUPERVISOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryLISTA_SUPERVISOR.Open();
end;

procedure AbrirQueryRelComissaoSupervisorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
var
  QueryRecebimento, QueryDevolvido, QueryJuros, QueryMulta: TFDQuery;
  vIndice: string;
  vComissao, vTotal: Currency;
  vPodePassarDetalhes: Boolean;
begin
  QueryRecebimento := TFDQuery.Create(nil);
  try
    QueryRecebimento.Connection := DMBase.fdconBase;
    QueryRecebimento.Transaction := DMVendedor.fdtrnsVendedor;
    QueryRecebimento.Close;
    QueryRecebimento.SQL.Clear;
    QueryRecebimento.SQL.Add(' select                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('     tb_recebimento.rec_supervisor,                                                                                                                                    ');
    QueryRecebimento.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_recebido,                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao_sup as numeric(15,2)) / 100), 0) as valor_comissao                             ');
    QueryRecebimento.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
    QueryRecebimento.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
    QueryRecebimento.SQL.Add('    left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_supervisor = tb_vendedor.vdr_id)                     ');
    QueryRecebimento.SQL.Add(' where                                                                                                                                                                 ');
    QueryRecebimento.SQL.Add('    (                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento.rec_origem <> ''NF.EMIT'')                                                                                                                      ');

    if (pLocalVenda <> EmptyStr) then
      QueryRecebimento.SQL.Add(pLocalVenda);

    if (pVendedor = EmptyStr) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_supervisor > 0)                                                                                                                             ');
    end
    else
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_supervisor = :rec_vendedor)                                                                                                                 ');
      QueryRecebimento.ParamByName('rec_vendedor').AsString := pVendedor;
    end;

    if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
    end;

    QueryRecebimento.SQL.Add('    )                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add(' group by tb_recebimento.rec_supervisor,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('          tb_vendedor.vdr_fantasia_apelido                                                                                                                             ');
    QueryRecebimento.SQL.Add('  order by valor_comissao desc                                                                                                                                         ');

    QueryRecebimento.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    QueryRecebimento.Open;

    //Preparo o Memory Table
    DMVendedor.fdmComissaoRec.Close;
    DMVendedor.fdmComissaoRec.Open;
    DMVendedor.fdmComissaoRec.EmptyDataSet;

    //Ordena memory table
    case (pOrdem) of
      0 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorRepresentante';
      1 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorComissao';
      2 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorDevolvido';
      3 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorJuros';
      4 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorMulta';
      5 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorTotal';
    end;

    //Termina ordenação Memory table

    if (QueryRecebimento.RecordCount > 0) then
    begin
      QueryRecebimento.First;
      while not(QueryRecebimento.Eof) do
      begin
        vPodePassarDetalhes := False;

        if not(DMVendedor.fdmComissaoRec.Locate('CR_VENDEDOR', QueryRecebimento.FieldByName('rec_supervisor').AsInteger, [])) then
          vPodePassarDetalhes := True;

        DMVendedor.fdmComissaoRec.Insert;
          DMVendedor.fdqryComissaoRecCR_VENDEDOR.AsInteger      := QueryRecebimento.FieldByName('rec_supervisor').AsInteger;
          DMVendedor.fdqryComissaoRecCR_NOME_VENDEDOR.AsString  := QueryRecebimento.FieldByName('vdr_fantasia_apelido').AsString;
          DMVendedor.fdqryComissaoRecCR_VLR_RECEBIDO.AsCurrency := QueryRecebimento.FieldByName('valor_recebido').AsCurrency;

          if (vPodePassarDetalhes) then
          begin
            //Calculo as Devolução
            QueryDevolvido := TFDQuery.Create(nil);
            QueryDevolvido.Connection := DMBase.fdconBase;
            QueryDevolvido.Transaction := DMVendedor.fdtrnsVendedor;
            QueryDevolvido.Close;
            QueryDevolvido.SQL.Clear;
            QueryDevolvido.SQL.Add(' select                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_devolvido,                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao_sup as numeric(15,2)) / 100), 0) as valor_comissao_devolvido                       ');
            QueryDevolvido.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryDevolvido.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryDevolvido.SQL.Add(' where                                                                                                                                                                 ');
            QueryDevolvido.SQL.Add('    (                                                                                                                                                                  ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento.rec_supervisor = ' + QueryRecebimento.FieldByName('rec_supervisor').AsString + ')                                                                                     ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//            if (pLocalVenda <> EmptyStr) then
//              QueryDevolvido.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryDevolvido.SQL.Add('    and                                                                                                                                                              ');
              QueryDevolvido.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryDevolvido.SQL.Add('    )                                                                                                                                                                  ');

            QueryDevolvido.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomrecvend.txt');

            QueryDevolvido.Open;

            if (QueryDevolvido.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := QueryDevolvido.FieldByName('valor_devolvido').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := QueryDevolvido.FieldByName('valor_comissao_devolvido').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := 0;
            end;

            //Calculo os juros
            QueryJuros := TFDQuery.Create(nil);
            QueryJuros.Connection := DMBase.fdconBase;
            QueryJuros.Transaction := DMVendedor.fdtrnsVendedor;
            QueryJuros.Close;
            QueryJuros.SQL.Clear;
            QueryJuros.SQL.Add(' select                                                                                                                                                                ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0)) as valor_juros,                                                                                                  ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao_sup / 100)) as valor_comissao_juros                                               ');
            QueryJuros.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryJuros.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryJuros.SQL.Add(' where                                                                                                                                                                 ');
            QueryJuros.SQL.Add('    (                                                                                                                                                                  ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_supervisor = ' + QueryRecebimento.FieldByName('rec_supervisor').AsString + ')                                                                   ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryJuros.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryJuros.SQL.Add('    and                                                                                                                                                              ');
              QueryJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryJuros.SQL.Add('    )                                                                                                                                                                  ');
            QueryJuros.Open;
            if (QueryJuros.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := QueryJuros.FieldByName('valor_juros').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := QueryJuros.FieldByName('valor_comissao_juros').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := 0;
            end;

            //Calculo a multa
            QueryMulta := TFDQuery.Create(nil);
            QueryMulta.Connection := DMBase.fdconBase;
            QueryMulta.Transaction := DMVendedor.fdtrnsVendedor;
            QueryMulta.Close;
            QueryMulta.SQL.Clear;
            QueryMulta.SQL.Add(' select                                                                                                                                                                ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0)) as valor_multa,                                                                                                  ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao_sup / 100)) as valor_comissao_multa                                               ');
            QueryMulta.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryMulta.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryMulta.SQL.Add(' where                                                                                                                                                                 ');
            QueryMulta.SQL.Add('    (                                                                                                                                                                  ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_supervisor = ' + QueryRecebimento.FieldByName('rec_supervisor').AsString + ')                                                                   ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryMulta.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryMulta.SQL.Add('    and                                                                                                                                                              ');
              QueryMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryMulta.SQL.Add('    )                                                                                                                                                                  ');

            QueryMulta.Open;

            if (QueryMulta.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := QueryMulta.FieldByName('valor_multa').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := QueryMulta.FieldByName('valor_comissao_multa').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := 0;
            end;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency     := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency     := 0;
          end;

          //Acho o valor da comissão com as deduções
          vComissao := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_comissao').AsCurrency -
                                                      (DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency)), 2);
          //Acho o valor total com as deduçoes
          vTotal := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_recebido').AsCurrency -
                                                   (DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency)), 2);

          if (vComissao > 0) then
          begin  //Calculo a comissão média
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar(((vComissao / vTotal) * 100), 2);
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := vComissao;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := 0;
          end;

        DMVendedor.fdmComissaoRec.Post;
        QueryRecebimento.Next;
      end;
    end;
    QueryRecebimento.Close;

    //Filtro as tabelas necessarias para o relatório analitico
    if (pTipo = 'A') then
      UClassVendedor.AbrirQueryRelComissaoSupervisorPorRecebimentoAnalitico(pVendedor, pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal, pLocalVenda);
  finally
    DMVendedor.fdmComissaoRec.Refresh;
    FreeAndNil(QueryRecebimento);
  end;
end;

procedure AbrirQueryRelComissaoSupervisorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
var
  SqlPadrao: String;
begin
  //Filtro os recebimentos do período
  DMVendedor.fdqryComissaoRecLista.Close;
  DMVendedor.fdqryComissaoRecLista.SQL.Clear;
  DMVendedor.fdqryComissaoRecLista.SQL.Add('select                                                                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id,                                                      ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_dt_emissao,                                              ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento_item.rit_dt_acao,                                            ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     (tb_recebimento.rec_supervisor) as rec_vendedor,                            ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,     ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_cliente,                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_origem,                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id_origem,                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce(tb_recebimento_item.rit_valor, 0) as valor_recebido,               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce((tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao_sup as numeric(15,2)) / 100), 0) as valor_comissao ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' from tb_recebimento_item                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_supervisor = tb_vendedor.vdr_id)                     ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_valor > 0)                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecLista.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_supervisor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_supervisor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecLista.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecLista.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecLista.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreclista.txt');

  //Abre a tabela
  DMVendedor.fdqryComissaoRecLista.Open();

  //***********************************************************************************************************************************
  //Filtro devoluções do período
  DMVendedor.fdqryComissaoRecDev.Close;
  DMVendedor.fdqryComissaoRecDev.SQL.Clear;
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  select                                                                                    ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id,                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_vendedor,                                                          ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                     ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_cliente,                                                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                          ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_origem,                                                            ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id_origem,                                                         ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce(tb_recebimento_item.rit_valor, 0) as valor_devolvido,                        ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce((tb_recebimento_item.rit_valor) * (tb_recebimento.rec_perc_comissao_sup / 100), 0) as valor_comissao_devolvido ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  from tb_recebimento_item                                                                                                    ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_supervisor = tb_vendedor.vdr_id)                     ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//  if not(pLocalVenda = EmptyStr) then
//    DMVendedor.fdqryComissaoRecDev.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_supervisor > 0)                                                                                                                           ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_supervisor = :rec_vendedor)                                                                                                               ');
    DMVendedor.fdqryComissaoRecDev.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecDev.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecDev.Open();

  //***********************************************************************************************************************************
  //Filtro Juros do período
  DMVendedor.fdqryComissaoRecJuros.Close;
  DMVendedor.fdqryComissaoRecJuros.SQL.Clear;
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  select                                                                                    ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id,                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_vendedor,                                                          ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                     ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_cliente,                                                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                          ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_origem,                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id_origem,                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_valor_juros, 0) as valor_juros,                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao_sup / 100) as valor_comissao_juros ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  from tb_recebimento_item                                                                                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_supervisor = tb_vendedor.vdr_id)                       ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecJuros.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_supervisor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_supervisor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecJuros.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecJuros.Open();

  //***********************************************************************************************************************************
  //Filtro Multa do período
  DMVendedor.fdqryComissaoRecMulta.Close;
  DMVendedor.fdqryComissaoRecMulta.SQL.Clear;
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  select                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id,                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_vendedor,                                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_cliente,                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_origem,                                                        ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id_origem,                                                     ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_valor_multa, 0) as valor_multa,                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao_sup / 100) as valor_comissao_multa ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  from tb_recebimento_item                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_supervisor = tb_vendedor.vdr_id)                     ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecMulta.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_supervisor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_supervisor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecMulta.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecMulta.Open();
end;

procedure AbrirQueryRelComissaoTecnicoPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
var
  QueryRecebimento, QueryDevolvido, QueryJuros, QueryMulta: TFDQuery;
  vIndice: string;
  vComissao, vTotal: Currency;
  vPodePassarDetalhes: Boolean;
begin
  QueryRecebimento := TFDQuery.Create(nil);
  try
    QueryRecebimento.Connection := DMBase.fdconBase;
    QueryRecebimento.Transaction := DMVendedor.fdtrnsVendedor;
    QueryRecebimento.Close;
    QueryRecebimento.SQL.Clear;
    QueryRecebimento.SQL.Add(' select                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('     tb_recebimento.rec_tecnico,                                                                                                                                       ');
    QueryRecebimento.SQL.Add('     tb_tecnico.tec_apelido,                                                                                                                                           ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_recebido,                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(coalesce(tb_tecnico.tec_comissao_perc, 0) as numeric(15,2)) / 100), 0) as valor_comissao                        ');
    QueryRecebimento.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
    QueryRecebimento.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
    QueryRecebimento.SQL.Add('    left outer join tb_tecnico on (tb_recebimento.rec_empresa = tb_tecnico.tec_empresa) and (tb_recebimento.rec_tecnico = tb_tecnico.tec_id)                           ');
    QueryRecebimento.SQL.Add(' where                                                                                                                                                                 ');
    QueryRecebimento.SQL.Add('    (                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento.rec_origem <> ''NF.EMIT'')                                                                                                                      ');

    if (pLocalVenda <> EmptyStr) then
      QueryRecebimento.SQL.Add(pLocalVenda);

    if (pVendedor = EmptyStr) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_tecnico > 0)                                                                                                                             ');
    end
    else
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_tecnico = :rec_vendedor)                                                                                                                 ');
      QueryRecebimento.ParamByName('rec_vendedor').AsString := pVendedor;
    end;

    if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
    end;

    QueryRecebimento.SQL.Add('    )                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add(' group by tb_recebimento.rec_tecnico,                                                                                                                                  ');
    QueryRecebimento.SQL.Add('          tb_tecnico.tec_apelido                                                                                                                                       ');
    QueryRecebimento.SQL.Add('  order by valor_comissao desc                                                                                                                                         ');

    QueryRecebimento.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    QueryRecebimento.Open;

    //Preparo o Memory Table
    DMVendedor.fdmComissaoRec.Close;
    DMVendedor.fdmComissaoRec.Open;
    DMVendedor.fdmComissaoRec.EmptyDataSet;

    //Ordena memory table
    case (pOrdem) of
      0 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorRepresentante';
      1 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorComissao';
      2 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorDevolvido';
      3 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorJuros';
      4 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorMulta';
      5 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorTotal';
    end;

    //Termina ordenação Memory table

    if (QueryRecebimento.RecordCount > 0) then
    begin
      QueryRecebimento.First;
      while not(QueryRecebimento.Eof) do
      begin
        vPodePassarDetalhes := False;

        if not(DMVendedor.fdmComissaoRec.Locate('CR_VENDEDOR', QueryRecebimento.FieldByName('rec_tecnico').AsInteger, [])) then
          vPodePassarDetalhes := True;

        DMVendedor.fdmComissaoRec.Insert;
          DMVendedor.fdqryComissaoRecCR_VENDEDOR.AsInteger      := QueryRecebimento.FieldByName('rec_tecnico').AsInteger;
          DMVendedor.fdqryComissaoRecCR_NOME_VENDEDOR.AsString  := QueryRecebimento.FieldByName('tec_apelido').AsString;
          DMVendedor.fdqryComissaoRecCR_VLR_RECEBIDO.AsCurrency := QueryRecebimento.FieldByName('valor_recebido').AsCurrency;

          if (vPodePassarDetalhes) then
          begin
            //Calculo as Devolução
            QueryDevolvido := TFDQuery.Create(nil);
            QueryDevolvido.Connection := DMBase.fdconBase;
            QueryDevolvido.Transaction := DMVendedor.fdtrnsVendedor;
            QueryDevolvido.Close;
            QueryDevolvido.SQL.Clear;
            QueryDevolvido.SQL.Add(' select                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_devolvido,                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor * cast(tb_recebimento.rec_perc_comissao_sup as numeric(15,2)) / 100), 0) as valor_comissao_devolvido                       ');
            QueryDevolvido.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryDevolvido.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryDevolvido.SQL.Add(' where                                                                                                                                                                 ');
            QueryDevolvido.SQL.Add('    (                                                                                                                                                                  ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento.rec_tecnico = ' + QueryRecebimento.FieldByName('rec_tecnico').AsString + ')                                                                                     ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//            if (pLocalVenda <> EmptyStr) then
//              QueryDevolvido.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryDevolvido.SQL.Add('    and                                                                                                                                                              ');
              QueryDevolvido.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryDevolvido.SQL.Add('    )                                                                                                                                                                  ');

            QueryDevolvido.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomrecvend.txt');

            QueryDevolvido.Open;

            if (QueryDevolvido.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := QueryDevolvido.FieldByName('valor_devolvido').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := QueryDevolvido.FieldByName('valor_comissao_devolvido').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := 0;
            end;

            //Calculo os juros
            QueryJuros := TFDQuery.Create(nil);
            QueryJuros.Connection := DMBase.fdconBase;
            QueryJuros.Transaction := DMVendedor.fdtrnsVendedor;
            QueryJuros.Close;
            QueryJuros.SQL.Clear;
            QueryJuros.SQL.Add(' select                                                                                                                                                                ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0)) as valor_juros,                                                                                                  ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao_sup / 100)) as valor_comissao_juros                                               ');
            QueryJuros.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryJuros.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryJuros.SQL.Add(' where                                                                                                                                                                 ');
            QueryJuros.SQL.Add('    (                                                                                                                                                                  ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_tecnico = ' + QueryRecebimento.FieldByName('rec_tecnico').AsString + ')                                                                   ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryJuros.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryJuros.SQL.Add('    and                                                                                                                                                              ');
              QueryJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryJuros.SQL.Add('    )                                                                                                                                                                  ');
            QueryJuros.Open;
            if (QueryJuros.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := QueryJuros.FieldByName('valor_juros').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := QueryJuros.FieldByName('valor_comissao_juros').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := 0;
            end;

            //Calculo a multa
            QueryMulta := TFDQuery.Create(nil);
            QueryMulta.Connection := DMBase.fdconBase;
            QueryMulta.Transaction := DMVendedor.fdtrnsVendedor;
            QueryMulta.Close;
            QueryMulta.SQL.Clear;
            QueryMulta.SQL.Add(' select                                                                                                                                                                ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0)) as valor_multa,                                                                                                  ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao_sup / 100)) as valor_comissao_multa                                               ');
            QueryMulta.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryMulta.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryMulta.SQL.Add(' where                                                                                                                                                                 ');
            QueryMulta.SQL.Add('    (                                                                                                                                                                  ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_tecnico = ' + QueryRecebimento.FieldByName('rec_tecnico').AsString + ')                                                                   ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if (pLocalVenda <> EmptyStr) then
              QueryMulta.SQL.Add(pLocalVenda);

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryMulta.SQL.Add('    and                                                                                                                                                              ');
              QueryMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryMulta.SQL.Add('    )                                                                                                                                                                  ');

            QueryMulta.Open;

            if (QueryMulta.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := QueryMulta.FieldByName('valor_multa').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := QueryMulta.FieldByName('valor_comissao_multa').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := 0;
            end;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency     := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency     := 0;
          end;

          //Acho o valor da comissão com as deduções
          vComissao := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_comissao').AsCurrency -
                                                      (DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency)), 2);
          //Acho o valor total com as deduçoes
          vTotal := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_recebido').AsCurrency -
                                                   (DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency)), 2);

          if (vComissao > 0) then
          begin  //Calculo a comissão média
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar(((vComissao / vTotal) * 100), 2);
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := vComissao;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := 0;
          end;

        DMVendedor.fdmComissaoRec.Post;
        QueryRecebimento.Next;
      end;
    end;
    QueryRecebimento.Close;

    //Filtro as tabelas necessarias para o relatório analitico
    if (pTipo = 'A') then
      UClassVendedor.AbrirQueryRelComissaoTecnicoPorRecebimentoAnalitico(pVendedor, pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal, pLocalVenda);
  finally
    DMVendedor.fdmComissaoRec.Refresh;
    FreeAndNil(QueryRecebimento);
  end;
end;

procedure AbrirQueryRelComissaoTecnicoPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate; pLocalVenda: string = '');
var
  SqlPadrao: String;
begin
  //Filtro os recebimentos do período
  DMVendedor.fdqryComissaoRecLista.Close;
  DMVendedor.fdqryComissaoRecLista.SQL.Clear;
  DMVendedor.fdqryComissaoRecLista.SQL.Add('select                                                                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id,                                                      ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_dt_emissao,                                              ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento_item.rit_dt_acao,                                            ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     (tb_recebimento.rec_tecnico) as rec_vendedor,                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     (tb_tecnico.tec_apelido) as vdr_fantasia_apelido,                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce(tb_tecnico.tec_comissao_perc, 0) as rec_perc_comissao,             ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_cliente,                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_origem,                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     tb_recebimento.rec_id_origem,                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce(tb_recebimento_item.rit_valor, 0) as valor_recebido,               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('     coalesce((tb_recebimento_item.rit_valor * cast(coalesce(tb_tecnico.tec_comissao_perc, 0) as numeric(15,2)) / 100), 0) as valor_comissao ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' from tb_recebimento_item                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    left outer join tb_tecnico on (tb_recebimento.rec_empresa = tb_tecnico.tec_empresa) and (tb_recebimento.rec_tecnico = tb_tecnico.tec_id)                           ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_valor > 0)                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecLista.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_tecnico > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_tecnico = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecLista.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecLista.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecLista.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreclista.txt');

  //Abre a tabela
  DMVendedor.fdqryComissaoRecLista.Open();

  //***********************************************************************************************************************************
  //Filtro devoluções do período
  DMVendedor.fdqryComissaoRecDev.Close;
  DMVendedor.fdqryComissaoRecDev.SQL.Clear;
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  select                                                                                    ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id,                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     (tb_recebimento.rec_tecnico) as rec_vendedor,                                          ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     (tb_tecnico.tec_apelido) as vdr_fantasia_apelido,                                      ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     coalesce(tb_tecnico.tec_comissao_perc, 0) as rec_perc_comissao,                        ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_cliente,                                                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                          ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_origem,                                                            ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      tb_recebimento.rec_id_origem,                                                         ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce(tb_recebimento_item.rit_valor, 0) as valor_devolvido,                        ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('      coalesce((tb_recebimento_item.rit_valor * cast(coalesce(tb_tecnico.tec_comissao_perc, 0) as numeric(15,2)) / 100), 0) as valor_comissao_devolvido ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('  from tb_recebimento_item                                                                                                    ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('     left outer join tb_tecnico on (tb_recebimento.rec_empresa = tb_tecnico.tec_empresa) and (tb_recebimento.rec_tecnico = tb_tecnico.tec_id)                          ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

//  if not(pLocalVenda = EmptyStr) then
//    DMVendedor.fdqryComissaoRecDev.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_tecnico > 0)                                                                                                                           ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_tecnico = :rec_vendedor)                                                                                                               ');
    DMVendedor.fdqryComissaoRecDev.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecDev.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecDev.Open();

  //***********************************************************************************************************************************
  //Filtro Juros do período
  DMVendedor.fdqryComissaoRecJuros.Close;
  DMVendedor.fdqryComissaoRecJuros.SQL.Clear;
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  select                                                                                    ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id,                                                                ');
//  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_vendedor,                                                          ');
//  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                     ');
//  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      (tb_recebimento.rec_tecnico) as rec_vendedor,                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      (tb_tecnico.tec_apelido) as vdr_fantasia_apelido,                                     ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_tecnico.tec_comissao_perc, 0) as rec_perc_comissao,                       ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_cliente,                                                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                          ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_origem,                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      tb_recebimento.rec_id_origem,                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce(tb_recebimento.rec_valor_juros, 0) as valor_juros,                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('      coalesce((tb_recebimento_item.rit_valor * cast(coalesce(tb_tecnico.tec_comissao_perc, 0) as numeric(15,2)) / 100), 0) as valor_comissao_juros ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('  from tb_recebimento_item                                                                                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('     left outer join tb_tecnico on (tb_recebimento.rec_empresa = tb_tecnico.tec_empresa) and (tb_recebimento.rec_tecnico = tb_tecnico.tec_id)                       ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecJuros.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_tecnico > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_tecnico = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecJuros.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecJuros.Open();

  //***********************************************************************************************************************************
  //Filtro Multa do período
  DMVendedor.fdqryComissaoRecMulta.Close;
  DMVendedor.fdqryComissaoRecMulta.SQL.Clear;
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  select                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id,                                                            ');
//  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_vendedor,                                                      ');
//  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                 ');
//  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_perc_comissao_sup, 0) as rec_perc_comissao,           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     (tb_recebimento.rec_tecnico) as rec_vendedor,                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     (tb_tecnico.tec_apelido) as vdr_fantasia_apelido,                                  ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     coalesce(tb_tecnico.tec_comissao_perc, 0) as rec_perc_comissao,                    ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_cliente,                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                      ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_origem,                                                        ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      tb_recebimento.rec_id_origem,                                                     ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce(tb_recebimento.rec_valor_multa, 0) as valor_multa,                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('      coalesce((tb_recebimento_item.rit_valor * cast(coalesce(tb_tecnico.tec_comissao_perc, 0) as numeric(15,2)) / 100), 0) as valor_comissao_multa ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('  from tb_recebimento_item                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_cliente on (tb_cliente.cli_id = tb_recebimento.rec_cliente) and (tb_cliente.cli_empresa = tb_recebimento.rec_empresa)                           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('     left outer join tb_tecnico on (tb_recebimento.rec_empresa = tb_tecnico.tec_empresa) and (tb_recebimento.rec_tecnico = tb_tecnico.tec_id)                           ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if not(pLocalVenda = EmptyStr) then
    DMVendedor.fdqryComissaoRecMulta.SQL.Add(pLocalVenda);

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_tecnico > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_tecnico = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecMulta.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecMulta.Open();
end;

procedure AbrirQueryConf();
begin
  DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Close;
  DMVendedor.fdqryCOMISSAO_VEND_CONFIG.ParamByName('cvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassVendedor.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMVendedor.fdqryCOMISSAO_VEND_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Insert;
    DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMVendedor.fdtrnsVendedor;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMVendedor.fdqryCOMISSAO_VEND_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('cvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
//    QryNovoConf := DMVendedor.fdqryCOMISSAO_VEND_CONFIG;
//    UClassAuditoria.AuditarQuery('TB_COMISSAO_VEND_CONFIG',
//                                 'COMISSÃO CONFIG',
//                                 DMVendedor.fdqryCOMISSAO_VEND_CONFIGCVC_EMPRESA.AsString,
//                                 'CONFIGURACAO COMISSÃO',
//                                 vAcaoConf,
//                                 getNow,
//                                 QryAnteriorConf,
//                                 QryNovoConf,
//                                 DMVendedor.fdtrnsVendedor,
//                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMVendedor.fdqryCOMISSAO_VEND_CONFIG.State in [dsEdit, dsInsert]) then
    DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMVendedor.fdqryCOMISSAO_VEND_CONFIG.State in [dsEdit]) then
      DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Cancel;
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Rollback;
  end;
  DMVendedor.fdqryCOMISSAO_VEND_CONFIG.Close;
//  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryRelResumoVendas(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_RESUMO_VENDAS.Close;
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, 0);
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, 0);
  DMVendedor.fdqryREL_RESUMO_VENDAS.ParamByName('tipo').AsString := pTipo;
  DMVendedor.fdqryREL_RESUMO_VENDAS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMVendedor.fdqryREL_RESUMO_VENDAS.Open;
end;

procedure AbrirQueryRelResumoVendasAnalitico(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_RESUMO_ANALITICO.Close;
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, 0);
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, 0);
  DMVendedor.fdqryREL_RESUMO_ANALITICO.ParamByName('tipo').AsString := pTipo;
  DMVendedor.fdqryREL_RESUMO_ANALITICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMVendedor.fdqryREL_RESUMO_ANALITICO.Open;
end;

procedure AbrirQueryRelResumoVendasAnaliticoItem(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_RESUMO_ITENS.Close;
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, 0);
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, 0);
  DMVendedor.fdqryREL_RESUMO_ITENS.ParamByName('tipo').AsString := pTipo;
  DMVendedor.fdqryREL_RESUMO_ITENS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMVendedor.fdqryREL_RESUMO_ITENS.Open;
end;

function RetornaResumoVendasDevolvido(pTipo, pVendedor, pCliente: string; pDataInicial, pDataFinal: TDate): Currency;
var
  qry : TFDQuery;
begin
  Result := 0;
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMVendedor.fdtrnsVendedor;
  try
    qry.SQL.Clear;
    qry.SQL.Add(' select                                                                              ');
    qry.SQL.Add('     sum(coalesce(tb_devolucao_item.devi_valor_total,0)) as devi_devolucao,          ');
    qry.SQL.Add('     sum(coalesce(tb_devolucao_item.devi_valor_comissao,0)) as devi_valor_comissao   ');
    qry.SQL.Add(' from tb_devolucao_item                                                              ');
    qry.SQL.Add('   left outer join tb_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id) ');
    qry.SQL.Add('   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.cli_id)                     ');
    qry.SQL.Add('   left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)                 ');
    qry.SQL.Add('   left outer join tb_pedido_venda on (tb_devolucao.dev_empresa = tb_pedido_venda.pev_empresa) and (tb_devolucao.dev_pedido = tb_pedido_venda.pev_id)       ');
    qry.SQL.Add(' where                                                                                                                                                      ');
    qry.SQL.Add('     (tb_devolucao_item.devi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  ');
    qry.SQL.Add('   and                                                                               ');
    qry.SQL.Add('     (tb_devolucao.dev_status <> ''C'')                                              ');
    qry.SQL.Add('   and                                                                               ');
    qry.SQL.Add('     (tb_devolucao_item.devi_produto > 0)                                            ');
    qry.SQL.Add('   and                                                                               ');
    qry.SQL.Add('     (tb_devolucao_item.devi_valor_total > 0)                                        ');
    qry.SQL.Add('   and                                                                               ');
    qry.SQL.Add('     (tb_devolucao.dev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

    if (pVendedor <> EmptyStr) then
    begin
      qry.SQL.Add('   and                                                   ');
      qry.SQL.Add('     (tb_pedido_venda.pev_vendedor = ' + pVendedor + ')  ');
    end;

    if (pCliente <> EmptyStr) then
    begin
      qry.SQL.Add('   and                                                   ');
      qry.SQL.Add('     (tb_pedido_venda.pev_cliente = ' + pCliente + ')  ');
    end;

    qry.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    qry.Open;

    if (qry.RecordCount > 0) then
    begin
      if (pTipo = 'TOTAL') then
        Result := qry.FieldByName('devi_devolucao').AsCurrency;
      if (pTipo = 'COMISSAO') then
        Result := qry.FieldByName('devi_valor_comissao').AsCurrency;
    end
    else
      Result := 0;

  finally
    FreeAndNil(qry);
  end;
end;

procedure AbrirQueryRelComissaoSinteticoMinasRio(pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Close;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('select                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_id,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_fantasia_apelido,                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' tb_vendedor.vdr_comissao,                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' (select                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   from tb_recebimento_item                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
//  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''CR'') and (coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''RS''))                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   ) as valor_total,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   cast(((select coalesce(sum(tb_recebimento_item.rit_valor), 0) from tb_recebimento_item                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('       and                                                                                                                                                                      ');
  //DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''CR'') and (coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''RS''))                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   )                                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('   ) * tb_vendedor.vdr_comissao / 100 as numeric(15, 2)) as VALOR_COMISSAO                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('  from tb_vendedor                                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('                                                                                                                                                                                ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('  where                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    (tb_vendedor.vdr_empresa = :empresa)                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    (tb_vendedor.vdr_comissao > 0)                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    ((select                                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    from tb_recebimento_item                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')  ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    where                                                                                                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      (                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('         (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                  ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        and                                                                                                                                                                     ');
  //DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))                                                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('        ((coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''CR'') and (coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''RS''))                               ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('      )                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add('    ) > 0)                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.Add(' Order by  VALOR_COMISSAO desc, tb_vendedor.vdr_fantasia_apelido                                                                                                                ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql1.txt');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Open();

  //Por recebimento
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.Close;
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('select                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add(' tb_vendedor.vdr_id,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add(' tb_vendedor.vdr_fantasia_apelido,                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add(' tb_vendedor.vdr_comissao,                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add(' (select                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   from tb_recebimento_item                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_recebimento_item.rit_especie_moeda = ''BL'')                                                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('          (tb_pdv.pdv_dt_faturamento < ''07/31/2022'')                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   ) as valor_total,                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   cast(((select coalesce(sum(tb_recebimento_item.rit_valor), 0) from tb_recebimento_item                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')   ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   where                                                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     (                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('       and                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_recebimento_item.rit_especie_moeda = ''BL'')                                                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_pdv.pdv_dt_faturamento < ''07/31/2022'')                                                                                                                           ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('     )                                                                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   )                                                                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('   ) * tb_vendedor.vdr_comissao / 100 as numeric(15, 2)) as VALOR_COMISSAO                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('  from tb_vendedor                                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('                                                                                                                                                                                ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('  where                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    (tb_vendedor.vdr_empresa = :empresa)                                                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    (tb_vendedor.vdr_comissao > 0)                                                                                                                                              ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    ((select                                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('      coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_total                                                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    from tb_recebimento_item                                                                                                                                                    ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('      left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa)        ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('      left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_pdv.pdv_empresa) and (tb_recebimento.rec_id_origem = tb_pdv.pdv_id) and (tb_recebimento.rec_origem = ''PDV'')  ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    where                                                                                                                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('      (                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        (tb_recebimento_item.rit_empresa = :empresa)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        (cast(tb_recebimento_item.rit_dt_lancamento as date) between :data_inicial and :data_final)                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('         (tb_recebimento.rec_origem = ''PDV'')                                                                                                                                  ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('          (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)                                                                                                                            ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('          ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('          (tb_recebimento_item.rit_especie_moeda = ''BL'')                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('        and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('          (tb_pdv.pdv_dt_faturamento < ''07/31/2022'')                                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('      )                                                                                                                                                                         ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add('    ) > 0)                                                                                                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.SQL.Add(' Order by  VALOR_COMISSAO desc, tb_vendedor.vdr_fantasia_apelido                                                                                                                ');

  DMVendedor.fdqryREL_COMISSAO_SINTETICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql2.txt');

  DMVendedor.fdqryREL_COMISSAO_SINT_MR.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_SINT_MR.Open();
end;

procedure AbrirQueryRelComissaoAnaliticoMinasRio(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao, SqlPadraoRec: String;
begin
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_ANALITICO);
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('      (tb_recebimento.rec_origem = ''PDV'')                                                   ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))         ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
//  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('        ((coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''CR'') and (coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''RS''))                               ');

  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ')
  else
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and (tb_vendedor.vdr_comissao > 0)                                                     ');

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   )                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   cli_rsocial_nome,                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_pdv.pdv_id  ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Open();

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlComAna.txt');

  //Por recebimento
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.Close;
  SqlPadraoRec := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_ANA_MR);
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add(SqlPadraoRec);

  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')        ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       (tb_recebimento.rec_origem = ''PDV'')                                                  ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))       ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       (tb_recebimento_item.rit_especie_moeda = ''BL'')                                       ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC''))       ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('       (tb_pdv.pdv_dt_faturamento < ''07/31/2022'')                                           ');

  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ')
  else
    DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('     and (tb_vendedor.vdr_comissao > 0)                                                     ');

  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   )                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   tb_pdv.pdv_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   cli_rsocial_nome,                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   tb_vendedor.vdr_fantasia_apelido                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_pdv.pdv_id  ');

  DMVendedor.fdqryREL_COMISSAO_ANA_MR.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlMR.txt');

  DMVendedor.fdqryREL_COMISSAO_ANA_MR.Open();
end;

procedure AbrirQueryRelComissaoDetalhadoMinasRio(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao, SqlPadraoRec: String;
begin
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_DETALHADO);
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       (tb_recebimento.rec_origem = ''PDV'')                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''IN''))         ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
//  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('        ((coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''CR'') and (coalesce(tb_recebimento_item.rit_especie_moeda, '''') <> ''RS''))                               ');

  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ')
  else
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and  (tb_vendedor.vdr_comissao > 0)                                                    ');

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   )                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_id,                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_documento,                                                              ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                               ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido,                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_especie_moeda                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_recebimento.rec_id  ');

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Open();

  //Por Recebimento
  DMVendedor.fdqryREL_COMISSAO_DET_MR.Close;
  SqlPadraoRec := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_DET_MR);
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       (tb_recebimento.rec_origem = ''PDV'')                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))       ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       (tb_recebimento_item.rit_especie_moeda = ''BL'')                                       ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('       (tb_pdv.pdv_dt_faturamento < ''07/31/2022'')                                           ');

  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ')
  else
    DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('     and  (tb_vendedor.vdr_comissao > 0)                                                    ');

  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   )                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_recebimento.rec_id,                                                                     ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_recebimento.rec_documento,                                                              ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                               ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_vendedor.vdr_fantasia_apelido,                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   tb_recebimento_item.rit_especie_moeda                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_recebimento.rec_id  ');

  DMVendedor.fdqryREL_COMISSAO_DET_MR.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlMR.txt');

  DMVendedor.fdqryREL_COMISSAO_DET_MR.Open();

end;

procedure AbrirQueryRelComissaoPorRecebimentoAnaliticoParmasoft(pVendedor: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  //Filtro os recebimentos do período
  DMVendedor.fdqryCOMISSAO_PARMASOFT.Close;
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Clear;
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    select                                                                                                                                ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_recebimento.rec_id,                                                                                                           ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_cliente.cli_id,                                                                                                               ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_cliente.cli_rsocial_nome,                                                                                                     ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_cliente.cli_vendedor,                                                                                                         ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_vendedor.vdr_fantasia_apelido,                                                                                                ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         tb_recebimento_item.rit_dt_acao,                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         sum(tb_recebimento_item.rit_valor) as rit_valor,                                                                                                   ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('         sum(tb_recebimento_item.rit_valor * cast(tb_cliente.cli_comissao_preposto as numeric(15,2)) / 100) as valor_comissao             ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('     from tb_recebimento_item                                                                                                             ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('        left outer join tb_recebimento on (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('        left outer join tb_cliente on (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cliente.cli_id)                           ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('        left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                               ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('     where                                                                                                                                                              ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    (                                                                                                                                                                   ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                  ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                          ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                                ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_cliente.cli_comissao_preposto > 0)                                                                                                                           ');

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_cliente.cli_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('       (tb_cliente.cli_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryCOMISSAO_PARMASOFT.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('    )                                                                                                                                                                  ');


  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add(' group by tb_cliente.cli_vendedor,                                                                                                         ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('          tb_vendedor.vdr_fantasia_apelido,                                                                                                ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('          tb_cliente.cli_id,                                                                                                               ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('          tb_cliente.cli_rsocial_nome,                                                                                                     ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('          tb_recebimento_item.rit_dt_acao,                                                                                                 ');
  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('          tb_recebimento.rec_id                                                                                                            ');

  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.Add('  order by tb_vendedor.vdr_fantasia_apelido, tb_cliente.cli_rsocial_nome                                                                                                                            ');

  DMVendedor.fdqryCOMISSAO_PARMASOFT.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreclista.txt');

  //Abre a tabela
  DMVendedor.fdqryCOMISSAO_PARMASOFT.Open();
end;

end.

