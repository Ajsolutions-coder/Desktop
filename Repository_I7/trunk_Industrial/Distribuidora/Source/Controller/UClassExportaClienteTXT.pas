unit UClassExportaClienteTXT;

interface
uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TExportaCienteTXT = Class
  Protected
    FCtxt_empresa : Integer;
    FCtxt_id      : Integer;
    FCtxt_usuario : Integer;
    FCtxt_emissao : TDate;
    FCtxt_hora    : TTime;
  Published
    property Ctxt_empresa : Integer read FCtxt_empresa write FCtxt_empresa;
    property Ctxt_id      : Integer read FCtxt_id      write FCtxt_id;
    property Ctxt_usuario : Integer read FCtxt_usuario write FCtxt_usuario;
    property Ctxt_emissao : TDate   read FCtxt_emissao write FCtxt_emissao;
    property Ctxt_hora    : TTime   read FCtxt_hora    write FCtxt_hora;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosExportaCienteTXT(pExportaClienteTXT: Integer): TExportaCienteTXT;
  procedure MontandoArquivoTXT(CaminhoArq : string);

  // Exportar
  //procedure ExportarExportaCienteTXTEmpresasHeranca();
  //procedure ExcluirExportaCienteTXTEmpresaHeranca();

  var
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMExportaClienteTXT, UClassCliente, UClassCidade, UManExportaClienteTXT;

procedure AbrirQueryLista;
begin
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.Close();
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.ParamByName('ctxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.Open();
end;

procedure FecharQueryLista;
begin
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.Close;
  if (DMExportaClienteTXT.fdtrnsExportaClienteTXT.Active) then
    DMExportaClienteTXT.fdtrnsExportaClienteTXT.Commit;
end;
procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT);
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.SQL.Clear;
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.SQL.Add(SqlPadrao);

  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.SQL.Add(' where (tb_exporta_cliente_txt.ctxt_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.SQL.Add(' order by tb_exporta_cliente_txt.ctxt_id');
  DMExportaClienteTXT.fdqryLISTA_ExportaClienteTXT.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Close;
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.ParamByName('ctxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.ParamByName('ctxt_id').AsInteger := pAbertura.pInteger01;
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExportaClienteTXTID, vExportaClienteTXTUsuario: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExportaClienteTXTID := DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXTctxt_ID.AsString;
    vExportaClienteTXTUsuario := DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXTCTXT_USUARIO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.State in [dsEdit, dsInsert]) then
        DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Post;

      // Exportar grupo para empresas que herdam dessa
      //if (Acao = 'I') or (Acao = 'A') then
      //  UClassExportaClienteTXT.ExportarExportaCienteTXTEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      //UClassExportaClienteTXT.ExcluirExportaCienteTXTEmpresaHeranca();
      //DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT;
      UClassAuditoria.AuditarQuery('TB_EXPORTA_CLIENTE_TXT', 'EXPORTA CLIENTES TXT', vExportaClienteTXTID, vExportaClienteTXTUsuario, Acao, getNow, QryAnterior, QryNovo, DMExportaClienteTXT.fdtrnsExportaClienteTXT, TGlobal.GetInstance.UsuId);
    end;
    if (DMExportaClienteTXT.fdtrnsExportaClienteTXT.Active) then
      DMExportaClienteTXT.fdtrnsExportaClienteTXT.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.State in [dsEdit, dsInsert]) then
      DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Cancel;
    if (DMExportaClienteTXT.fdtrnsExportaClienteTXT.Active) then
      DMExportaClienteTXT.fdtrnsExportaClienteTXT.Rollback;
  end;
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMExportaClienteTXT.fdtrnsExportaClienteTXT.StartTransaction;
  DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Insert;

    // 3 - Buscar o ultimo sequencial
    DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXTctxt_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXTctxt_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_EXPORTA_CLIENTE_TXT');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMExportaClienteTXT.fdtrnsExportaClienteTXT;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT.SQL.Text;
    QryAnterior.ParamByName('ctxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ctxt_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosExportaCienteTXT(pExportaClienteTXT: Integer): TExportaCienteTXT;
var
  Query: TFDQuery;
  vExportaCienteTXT: TExportaCienteTXT;
begin
  vExportaCienteTXT := TExportaCienteTXT.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaClienteTXT.fdtrnsExportaClienteTXT;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_exporta_cliente_txt.ctxt_id,                                ');
    Query.SQL.Add('    tb_exporta_cliente_txt.ctxt_usuario                          ');
    Query.SQL.Add('from tb_exporta_cliente_txt                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_exporta_cliente_txt.ctxt_empresa  = :ctxt_empresa)       ');
    Query.SQL.Add('   and (tb_exporta_cliente_txt.ctxt_id = :ctxt_id)                 ');
    Query.ParamByName('ctxt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ctxt_id').AsInteger      := pExportaClienteTXT;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vExportaCienteTXT.Ctxt_id      := Query.FieldByName('ctxt_id').AsInteger;
      vExportaCienteTXT.Ctxt_usuario := Query.FieldByName('ctxt_usuario').AsInteger;
    end
    else
      vExportaCienteTXT.Ctxt_id      := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vExportaCienteTXT;
end;

procedure ExportarGrupoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaClienteTXT.fdtrnsExportaClienteTXT;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_exporta_cliente_txt (ctxt_EMPRESA, ctxt_ID, ctxt_DESCRICAO)   ');
    Query.SQL.Add('                             values (:ctxt_EMPRESA, :ctxt_ID, :ctxt_DESCRICAO) ');
    Query.SQL.Add(' matching (ctxt_EMPRESA, ctxt_ID)                                              ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXT, 'ctxt_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGrupoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportaClienteTXT.fdtrnsExportaClienteTXT;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_exporta_cliente_txt               ');
    Query.SQL.Add(' where (ctxt_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (ctxt_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMExportaClienteTXT.fdqryTB_EXPORTA_CLIENTE_TXTctxt_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;


procedure MontandoArquivoTXT(CaminhoArq : string);
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objCidade  : TCidade;
  // para usar no TXT
  CaminhoArqTXT : string;
  VarTXT : TextFile;

  vCliCod        : string;
  vCliNome       : string;
  vCliApelido    : string;
  vCliDocumento  : string;
  vCliEndereco   : string;
  vCliNumero     : string;
  vCliComplemento : string;
  vCliCep        : string;
  vCliBairro     : string;
  vCliTel        : string;
  vCliEmail      : string;
  vCliCidade     : string;
  vCliEstado     : string;

begin

  if not DirectoryExists(CaminhoArq) then
    exit;

  CaminhoArqTXT := (CaminhoArq + '\Cliente.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXT, CaminhoArqTXT);

  Rewrite(VarTXT);

  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMBase.fdconBase;
  qryCliente.Transaction := DMExportaClienteTXT.fdtrnsExportaClienteTXT;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                     ');
    SQL.Add(' tb_cliente.cli_id,                                                         ');
    SQL.Add(' tb_cliente.cli_rsocial_nome,                                               ');
    SQL.Add(' tb_cliente.cli_fantasia_apelido,                                           ');
    SQL.Add(' tb_cliente.cli_cnpj_cpf,                                                   ');
    SQL.Add(' tb_cliente.cli_email,                                                      ');
    SQL.Add(' tb_cliente.cli_endereco,                                                   ');
    SQL.Add(' tb_cliente.cli_complemento,                                                ');
    SQL.Add(' tb_cliente.cli_numero,                                                     ');
    SQL.Add(' tb_cliente.cli_bairro,                                                     ');
    SQL.Add(' tb_cliente.cli_cidade,                                                     ');
    SQL.Add(' tb_cliente.cli_cep,                                                        ');
    SQL.Add(' tb_cliente.cli_tipo_pessoa,                                                ');
    SQL.Add(' tb_cliente.cli_telefone,                                                   ');
    SQL.Add(' tb_cidade.cid_nome,                                                        ');
    SQL.Add(' tb_cidade.cid_estado,                                                      ');
    SQL.Add(' tb_estado.est_sigla                                                        ');
    SQL.Add(' from tb_cidade                                                             ');
    SQL.Add(' right outer join tb_cliente on (tb_cidade.cid_id = tb_cliente.cli_cidade)  ');
    SQL.Add(' left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)     ');
    SQL.Add(' where                                                                      ');
    SQL.Add(' (                                                                          ');
    SQL.Add(' (tb_cliente.cli_empresa = 1)                                               ');
    SQL.Add(' )                                                                          ');
    SQL.Add(' order by tb_cliente.cli_id                                                 ');
    Open;
  end;

//  Vou inibir, pois, quando mando automaticamente (pelo F12 do cadastro), dá erro aqui.
//  with FrmManExportaClienteTXT do
//  begin
//    gridExportaClienteTXT.DataSource := nil;
//    gridExportaClienteTXT.Columns.Clear;
//    qryCliente.DisableControls;
//    gridExportaClienteTXT.DataSource := dtsCliente;
//    qryCliente.EnableControls;
//    //lblImportandoChipII.Caption := lblImportandoChipII.Caption + 'Importando';
//  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      vclicod         := qryCliente.FieldByName('cli_id').AsString;
      vCliNome        := qryCliente.FieldByName('cli_rsocial_nome').AsString;
      vCliApelido     := qryCliente.FieldByName('cli_fantasia_apelido').AsString;
      vCliDocumento   := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cli_cnpj_cpf').AsString);
      vCliEndereco    := qryCliente.FieldByName('cli_endereco').AsString;
      vCliNumero      := qryCliente.FieldByName('cli_numero').AsString;
      vCliComplemento := qryCliente.FieldByName('cli_complemento').AsString;
      vCliCidade      := qryCliente.FieldByName('cid_nome').AsString;
      vCliEstado      := qryCliente.FieldByName('est_sigla').AsString;
      vCliCep         := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cli_cep').AsString);
      vCliBairro      := qryCliente.FieldByName('cli_bairro').AsString;
      vCliTel         := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cli_telefone').AsString);
      vCliEmail       := qryCliente.FieldByName('cli_email').AsString;
    end;

    Writeln(VarTXT, vCliCod + '|' + vCliNome + '|' + vCliApelido + '|' + vCliDocumento + '|' + vCliEndereco + '|' + vCliNumero + '|' + vCliComplemento + '|' + vCliCidade + '|' + vCliEstado + '|' + vCliCep + '|' + vCliBairro + '|' + vCliTel + '|' + vCliEmail); // escreve no arquivo e desce uma linha

    qryCliente.Next
  end;

  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);

  Closefile(VarTXT); //fecha o handle de arquivo
end;

end.
