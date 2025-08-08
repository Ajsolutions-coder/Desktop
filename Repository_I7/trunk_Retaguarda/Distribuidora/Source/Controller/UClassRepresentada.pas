unit UClassRepresentada;

interface

uses UClassGlobal, UDMRepresentada, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade,
     Vcl.Dialogs, Vcl.Forms;

Type
  TRepresentada = Class
  Protected
    FRepId                : Integer;
    FRepTipoPessoa        : String;
    FRepRSocialNome       : string;
    FRepApelido           : String;
    FRepCnpjCpf           : String;
    FRepIERG              : String;
    FRepEndereco          : String;
    FRepComplemento       : String;
    FRepNumero            : String;
    FRepBairro            : String;
    FRepCep               : String;
    FRepTelefone          : String;
    FRepFax               : String;
    FRepCelular           : String;
    FRepEmail             : String;
    FRepContato           : String;
    FRepObservacao        : String;
    FRepDataCadastro      : TDateTime;
    FRepDataNascimento    : TDateTime;
    FRepStatus            : String;
    FRepComissao          : Currency;
    FRepSupervisor        : String;
    FRepSenha             : String;
    FRepLogin             : String;
    FRepFornecedor        : Integer;
    FRepPrazoEntrega      : Integer;
    FRepTipoComissao      : String;
    FRepCidade            : TCidade;
    FRepPlanoContas       : Integer;

  Published
    property RepId                 : Integer     read FRepId                 write FRepId;
    property RepTipoPessoa         : String      read FRepTipoPessoa         write FRepTipoPessoa;
    property RepRSocialNome        : String      read FRepRSocialNome        write FRepRSocialNome;
    property RepApelido            : String      read FRepApelido            write FRepApelido;
    property RepCnpjCpf            : String      read FRepCnpjCpf            write FRepCnpjCpf;
    property RepIERG               : String      read FRepIERG               write FRepIERG;
    property RepEndereco           : String      read FRepEndereco           write FRepEndereco;
    property RepComplemento        : String      read FRepComplemento        write FRepComplemento;
    property RepNumero             : String      read FRepNumero             write FRepNumero;
    property RepBairro             : String      read FRepBairro             write FRepBairro;
    property RepCep                : String      read FRepCep                write FRepCep;
    property RepTelefone           : String      read FRepTelefone           write FRepTelefone;
    property RepFax                : String      read FRepFax                write FRepFax;
    property RepCelular            : String      read FRepCelular            write FRepCelular;
    property RepEmail              : String      read FRepEmail              write FRepEmail;
    property RepContato            : String      read FRepContato            write FRepContato;
    property RepObservacao         : String      read FRepObservacao         write FRepObservacao;
    property RepDataCadastro       : TDateTime   read FRepDataCadastro       write FRepDataCadastro;
    property RepDataNascimento     : TDateTime   read FRepDataNascimento     write FRepDataNascimento;
    property RepStatus             : string      read FRepStatus             write FRepStatus;
    property RepComissao           : Currency    read FRepComissao           write FRepComissao;
    property RepSupervisor         : String      read FRepSupervisor         write FRepSupervisor;
    property RepSenha              : String      read FRepSenha              write FRepSenha;
    property RepLogin              : String      read FRepLogin              write FRepLogin;
    property RepFornecedor         : Integer     read FRepFornecedor         write FRepFornecedor;
    property RepPrazoEntrega       : Integer     read FRepPrazoEntrega       write FRepPrazoEntrega;
    property RepTipoComissao       : String      read FRepTipoComissao       write FRepTipoComissao;
    property RepCidade             : TCidade     read FRepCidade             write FRepCidade;
    property RepPlanoContas        : Integer     read FRepPlanoContas        write FRepPlanoContas      ;
  End;

  TVendTabelaServico = class
  protected
    FVtsEmpresa       : Integer;
    FVtsId            : Integer;
    FVtsRepresentada      : Integer;
    FVtsSequencia     : Integer;
    FVtsTipoServico   : Integer;
    FVtsValor         : Currency;
  Published
    property VtsEmpresa      : Integer    read   FVtsEmpresa       write  FVtsEmpresa;
    property VtsId           : Integer    read   FVtsId            write  FVtsId;
    property VtsRepresentada     : Integer    read   FVtsRepresentada      write  FVtsRepresentada;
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
  function ExisteCNPJCPF(pRepresentada: Integer; pCNPJ: string): Boolean;
  function RetornarDadosRepresentada(pRepresentada: Integer; pNomeRepresentada: string = ''): TRepresentada;

  //Filtro
  procedure FiltrarQueryRepresentada(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);

  function RetornarQueryPesquisa(): TFDQuery;

  // Financeiro
  procedure AbrirQueryBorderoRecebimento();
  procedure AbrirQueryRecebimentosAbertos(pID: integer);
  procedure AbrirQueryRecebimentosBaixados(pID: integer);
  function TotalRecebimentosVencidos(pID: integer): Currency;

  //Bordero recebimento
  procedure IncluirBorderoRecebimento();
  procedure IncluirBorderoRecebimentoItem();
  function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;

  procedure AbrirQueryConf();

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    vBorderoRecebimento: Integer;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMBanco, UClassBanco, UClassCaixa, UClassBorderoRecebimento;

procedure AbrirQueryLista;
begin
  DMRepresentada.fdqryLISTA_Representada.Close;
  DMRepresentada.fdqryLISTA_Representada.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryLISTA_Representada.Open();
end;

procedure FecharQueryLista;
begin
  DMRepresentada.fdqryLISTA_Representada.Close;
  if (DMRepresentada.fdtrnsRepresentada.Active) then
    DMRepresentada.fdtrnsRepresentada.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMRepresentada.fdqryPESQUISA_Representada.Close;
  DMRepresentada.fdqryPESQUISA_Representada.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryPESQUISA_Representada.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMRepresentada.fdqryPESQUISA_Representada.Close;
  if (DMRepresentada.fdtrnsRepresentada.Active) then
    DMRepresentada.fdtrnsRepresentada.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMRepresentada.fdqryLISTA_Representada.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRepresentada.fdqryLISTA_Representada);
  DMRepresentada.fdqryLISTA_Representada.SQL.Clear;
  DMRepresentada.fdqryLISTA_Representada.SQL.Add(SqlPadrao);
  DMRepresentada.fdqryLISTA_Representada.SQL.Add(' where ( tb_Representada.rep_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMRepresentada.fdqryLISTA_Representada.SQL.Add(' order by tb_Representada.rep_rsocial_nome');
  DMRepresentada.fdqryLISTA_Representada.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassBanco.AbrirQueryLista;

  UClassCidade.AbrirQueryLista;

  // abro a configuração do cliente
  UClassRepresentada.AbrirQueryConf;

  DMRepresentada.fdqryTB_Representada.Close;
  DMRepresentada.fdqryTB_Representada.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryTB_Representada.ParamByName('rep_id').AsInteger := pAbertura.pInteger01;
  DMRepresentada.fdqryTB_Representada.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vRepresentadaID, vRepresentadaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRepresentadaID := DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsString;
    vRepresentadaNome := DMRepresentada.fdqryTB_REPRESENTADAREP_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'R') then
    begin
      if (DMRepresentada.fdqryTB_Representada.State in [dsEdit, dsInsert]) then
        DMRepresentada.fdqryTB_Representada.Post;
    end
    else
    if (Acao = 'E') then
      DMRepresentada.fdqryTB_Representada.Delete;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMRepresentada.fdqryTB_Representada;
      UClassAuditoria.AuditarQuery('TB_REPRESENTADA',
                                   'REPRESENTADA',
                                   vRepresentadaID,
                                   vRepresentadaNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMRepresentada.fdtrnsRepresentada,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMRepresentada.fdtrnsRepresentada.Active) then
      DMRepresentada.fdtrnsRepresentada.Commit;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMRepresentada.fdqryTB_Representada.State in [dsEdit]) then
      DMRepresentada.fdqryTB_Representada.Cancel;
    if (DMRepresentada.fdtrnsRepresentada.Active) then
      DMRepresentada.fdtrnsRepresentada.Rollback;
  end;
  DMRepresentada.fdqryTB_Representada.Close;
  UClassCidade.FecharQueryLista;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRepresentada.fdtrnsRepresentada.StartTransaction;
  DMRepresentada.fdqryTB_Representada.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRepresentada.fdqryTB_Representada.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMRepresentada.fdqryTB_REPRESENTADAREP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_REPRESENTADA');

    // 4 - Preecher os campos chave
    DMRepresentada.fdqryTB_REPRESENTADAREP_DT_CADASTRO.AsDateTime := getDate;
    DMRepresentada.fdqryTB_REPRESENTADAREP_STATUS.AsString := 'A';
    DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString := 'J';
  end;
  if (Acao = 'A')  or (Acao = 'R') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRepresentada.fdqryTB_Representada.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMRepresentada.fdtrnsRepresentada;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMRepresentada.fdqryTB_Representada.SQL.Text;
    QryAnterior.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('rep_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCNPJCPF(pRepresentada: Integer; pCNPJ: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRepresentada.fdtrnsRepresentada;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_Representada ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_Representada.rep_empresa = :rep_empresa) and ');
    Query.SQL.Add('  (tb_Representada.rep_id <> :rep_id) and ');
    Query.SQL.Add('  (tb_Representada.rep_cnpj_cpf = :rep_cnpj_cpf) ');
    Query.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rep_id').AsInteger := pRepresentada;
    Query.ParamByName('rep_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosRepresentada(pRepresentada: Integer; pNomeRepresentada: string = ''): TRepresentada;
var
  Query: TFDQuery;
  vRepresentada: TRepresentada;
begin
  vRepresentada := TRepresentada.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRepresentada.fdtrnsRepresentada;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_Representada.*                                      ');
    Query.SQL.Add('from tb_Representada                                          ');
    Query.SQL.Add('where                                                         ');
    Query.SQL.Add('   (                                                          ');
    Query.SQL.Add('      (tb_Representada.rep_empresa = :rep_empresa)            ');

    if (pNomeRepresentada = EmptyStr) then
    begin
      Query.SQL.Add('   and                                                      ');
      Query.SQL.Add('      (tb_Representada.rep_id = :rep_id)                    ');
      Query.ParamByName('rep_id').AsInteger := pRepresentada;
    end
    else
    begin
      Query.SQL.Add('   and                                                      ');
      Query.SQL.Add('      (tb_Representada.rep_fantasia_apelido = :rep_nome)    ');
      Query.ParamByName('rep_nome').AsString := pNomeRepresentada;
    end;

    Query.SQL.Add('   )                                                          ');

    Query.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vRepresentada.repId               :=   Query.FieldByName('rep_id').AsInteger;
      vRepresentada.repRSocialNome      :=   Trim(Query.FieldByName('rep_rsocial_nome').AsString);
      vRepresentada.repApelido          :=   Trim(Query.FieldByName('rep_fantasia_apelido').AsString);
      vRepresentada.repStatus           :=   Trim(Query.FieldByName('rep_status').AsString);
      vRepresentada.RepPrazoEntrega     :=   Query.FieldByName('rep_prazo_entrega').AsInteger;
      vRepresentada.RepPlanoContas      :=   Query.FieldByName('rep_plano_contas').AsInteger;

      vRepresentada.RepCidade           :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('rep_cidade').AsInteger, EmptyStr);

      if (Query.FieldByName('rep_comissao_faturamento').AsCurrency > 0) then
      begin
        vRepresentada.RepComissao     := Query.FieldByName('rep_comissao_faturamento').AsCurrency;
        vRepresentada.RepTipoComissao := 'F';
      end;

      if (Query.FieldByName('rep_comissao_recebimento').AsCurrency > 0) then
      begin
        vRepresentada.RepComissao     := Query.FieldByName('rep_comissao_recebimento').AsCurrency;
        vRepresentada.RepTipoComissao := 'R';
      end;
    end
    else
      vRepresentada.repId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vRepresentada;
end;


//Filtro
procedure FiltrarQueryRepresentada(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);
var
  SqlPadrao: String;
begin
  DMRepresentada.fdqryLISTA_Representada.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRepresentada.fdqryLISTA_Representada);
  DMRepresentada.fdqryLISTA_Representada.SQL.Clear;
  DMRepresentada.fdqryLISTA_Representada.SQL.Add(SqlPadrao);
  DMRepresentada.fdqryLISTA_Representada.SQL.Add(' where ( tb_Representada.rep_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pCodigo <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_status = ' + QuotedStr(pStatus) + ')');

  if (pTipoPessoa <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_tipo_pessoa = ' + QuotedStr(pTipoPessoa) + ')');

  if (pIeRg <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_ie_rg = ' + QuotedStr(pIeRg) + ')');

  if (pCnpjCpf <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_cnpj_cpf = ' + QuotedStr(pCnpjCpf) + ')');

  if (pCidade <> EmptyStr) then
    DMRepresentada.fdqryLISTA_Representada.SQL.Add(' and (tb_Representada.rep_cidade = ' + pCidade + ')');

  DMRepresentada.fdqryLISTA_Representada.SQL.Add(' order by tb_Representada.rep_rsocial_nome');
  DMRepresentada.fdqryLISTA_Representada.Open();

end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMRepresentada.fdqryPESQUISA_REPRESENTADA.ParamByName('rep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMRepresentada.fdqryPESQUISA_REPRESENTADA;
end;

// Financeiro
procedure AbrirQueryRecebimentosAbertos(pID: integer);
begin
  DMRepresentada.fdqryLISTA_REC_ABERTO.Close;
  DMRepresentada.fdqryLISTA_REC_ABERTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryLISTA_REC_ABERTO.ParamByName('rec_representada').AsInteger := pID;
  DMRepresentada.fdqryLISTA_REC_ABERTO.Open;
end;

procedure AbrirQueryRecebimentosBaixados(pID: integer);
begin
  DMRepresentada.fdqryLISTA_REC_BAIXADO.Close;
  DMRepresentada.fdqryLISTA_REC_BAIXADO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryLISTA_REC_BAIXADO.ParamByName('rec_representada').AsInteger := pID;
  DMRepresentada.fdqryLISTA_REC_BAIXADO.Open;
end;

function TotalRecebimentosVencidos(pID: integer): Currency;
var
  Query: TFDQuery;
  vValorTotalRecVencidos: Currency;
begin
  vValorTotalRecVencidos := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRepresentada.fdtrnsRepresentada;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                  ' );
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO      ' );
    Query.SQL.Add('from tb_recebimento                                                                                                                                     ' );
    Query.SQL.Add('   where                                                                                                                                                ' );
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB'') or (tb_recebimento.rec_status = ''PC'') or (tb_recebimento.rec_status = ''BL'')) ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_representada = :rec_representada)                                                                                             ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_tipo <> ''CR'')                                                                                                               ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_dt_vencimento < current_date)                                                                                                 ' );
    Query.SQL.Add('   order by  tb_recebimento.rec_dt_vencimento                                                                                                           ' );
    Query.ParamByName('rec_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_representada').AsInteger         := pID;
    Query.Open;
    while not(Query.Eof) do
    begin
      vValorTotalRecVencidos := vValorTotalRecVencidos + Query.FieldByName('VALOR_ABERTO').AsCurrency;
      Query.Next;
    end;
    Result := vValorTotalRecVencidos;
  finally
    FreeAndNil(Query);
  end;

end;

// Bordero Recebimento
// Financeiro
procedure AbrirQueryBorderoRecebimento();
begin
  // Abrir Query para manutenção do Recebimento
  DMRepresentada.fdqryTB_BORDERO_REC.Close;
  DMRepresentada.fdqryTB_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryTB_BORDERO_REC.Open;
end;

procedure IncluirBorderoRecebimento();
var
  vobjCaixa: TCaixa;
begin
  try
    //Abrir query tb
    AbrirQueryBorderoRecebimento();

    // 2 - Incluir o novo registro
    DMRepresentada.fdqryTB_BORDERO_REC.Insert;

    // Pego o número do bordero para chama-lo depois
    vBorderoRecebimento := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO');

    // 3 - Buscar o ultimo sequencial
    DMRepresentada.fdqryTB_BORDERO_RECBDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_ID.AsInteger := vBorderoRecebimento;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMRepresentada.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'A';
    DMRepresentada.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime := getNow;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime := getDate;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat := 0;
    DMRepresentada.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMRepresentada.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    if (TGlobal.GetInstance.EmpcRecPlanoContas > 0) then
      DMRepresentada.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger := TGlobal.GetInstance.EmpcRecPlanoContas;

    //Pego o caixa do ecf que foi pago
    DMRepresentada.fdqryTB_BORDERO_RECBDR_ECF.AsInteger := UClassBorderoRecebimento.RetornaCaixaConfigurado;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMRepresentada.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMRepresentada.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMRepresentada.fdqryTB_BORDERO_REC.Post;
    if (DMRepresentada.fdtrnsRepresentada.Active) then
      DMRepresentada.fdtrnsRepresentada.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMRepresentada.fdqryTB_BORDERO_REC.Edit;

    //Incluir recebimentos selecionado na tela do cliente
    UClassRepresentada.IncluirBorderoRecebimentoItem();

    DMRepresentada.fdqryTB_BORDERO_REC.Post;

    // 5 - Aplicar um commit não cíclico
    if (DMRepresentada.fdtrnsRepresentada.Active) then
      DMRepresentada.fdtrnsRepresentada.CommitRetaining;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Baixar Recebimento' + E.Message);
    end;
  end;
end;

procedure IncluirBorderoRecebimentoItem();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMRepresentada.fdtrnsRepresentada;

    DMRepresentada.fdqryLISTA_REC_ABERTO.First;

    while (not(DMRepresentada.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      if (Trim(DMRepresentada.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
        Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                                  ');
        Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
        Query.SQL.Add('        :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                                    ');
        Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bri_bordero_recebimento').AsInteger := vBorderoRecebimento;
        Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(vBorderoRecebimento);
        Query.ParamByName('bri_recebimento').AsInteger := DMRepresentada.fdqryLISTA_REC_ABERTOREC_ID.AsInteger;
        Query.ParamByName('bri_valor_aberto').AsFloat := DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
        if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S')  and
           (DMRepresentada.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > DMRepresentada.fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA.AsInteger)
        then
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := DMRepresentada.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat;
          Query.ParamByName('bri_valor_multa').AsFloat := DMRepresentada.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat;
        end
        else
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := 0;
          Query.ParamByName('bri_valor_multa').AsFloat := 0;
        end;
        Query.ParamByName('bri_valor_recebido').AsFloat := 0;
        Query.ExecSQL;
        if (DMRepresentada.fdtrnsRepresentada.Active) then
          DMRepresentada.fdtrnsRepresentada.CommitRetaining;
      end;
      DMRepresentada.fdqryLISTA_REC_ABERTO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRepresentada.fdtrnsRepresentada;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_recebimento_item.bri_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_recebimento_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := borderoRecebimento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

//Configuração da impressão
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMRepresentada.fdqryCLIENTE_CONFIG.Close;
  DMRepresentada.fdqryCLIENTE_CONFIG.ParamByName('clic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRepresentada.fdqryCLIENTE_CONFIG.Open;
end;

end.

