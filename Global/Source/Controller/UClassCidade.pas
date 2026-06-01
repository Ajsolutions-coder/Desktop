unit UClassCidade;

interface

uses UClassGlobal, UDMCidade, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassPais;

Type
  TCidade = Class
  Protected
    FCidId: Integer;
    FCidNome: string;
    FCidUF: string;
    FCidCep: string;
    FCidCodMunicipio: string;
    FCidRegiao: integer;
    FCidEstado: Integer;
    FCidPais: TPais;
    FCidCodNFSe: string;
    FCidIBS: Currency;
    FCidGovRedutor: Currency;

  Published
    property CidId           : Integer read FCidId           write FCidId;
    property CidNome         : string  read FCidNome         write FCidNome;
    property CidUF           : string  read FCidUF           write FCidUF;
    property CidCep          : string  read FCidCep          write FCidCep;
    property CidCodMunicipio : string  read FCidCodMunicipio write FCidCodMunicipio;
    property CidRegiao       : Integer read FCidRegiao       write FCidRegiao;
    property CidEstado       : Integer read FCidEstado       write FCidEstado;
    property CidPais         : TPais   read FCidPais         write FCidPais;

    property CidCodNFSe      : string   read FCidCodNFSe     write FCidCodNFSe;
    property CidIBS          : Currency read FCidIBS         write FCidIBS;
    property CidGovRedutor   : Currency read FCidGovRedutor  write FCidGovRedutor;


  End;

  TEstado = Class
  Protected
    FEstId: Integer;
    FEstNome: string;
    FEstSigla: string;
    FEstRegiao: string;
    FPaiNome: string;
    FEstICMSAliq: Currency;
    FEstICMSAliqConsFinal: Currency;
    FEstFCPAliq: Currency;
  Published
    property EstId : Integer read FEstId write FEstId;
    property EstNome : string read FEstNome write FEstNome;
    property EstSigla : string read FEstSigla write FEstSigla;
    property EstRegiao : string read FEstRegiao write FEstRegiao;
    property PaiNome : string read FPaiNome write FPaiNome;
    property EstICMSAliq : currency read FEstICMSAliq write FEstICMSAliq;
    property EstICMSAliqConsFinal : currency read FEstICMSAliqConsFinal write FEstICMSAliqConsFinal;
    property EstFCPAliq : currency read FEstFCPAliq write FEstFCPAliq;
  end;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarDadosCidade(pCidId: Integer; pCodMunicipio: string = ''; pNomeCid: string = ''; pSigla: string = ''): TCidade;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ProximoID(): Integer;
  function RetornaDadosEstado(pEstadoId: Integer; pUF: string = ''): TEstado;

  function RetornaQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure AbrirQueryPesquisa();


implementation

{ TCidade }

procedure AbrirQueryLista;
begin
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  DMCidade.fdqryLISTA_ESTADO.Open();
  DMCidade.fdqryLISTA_CIDADE.Open();
end;

procedure FecharQueryLista;
begin
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  if (DMCidade.fdtrnsCidade.Active) then
    DMCidade.fdtrnsCidade.Commit;
end;

function RetornarDadosCidade(pCidId: Integer; pCodMunicipio: string = ''; pNomeCid: string = ''; pSigla: string = ''): TCidade;
var
  Query: TFDQuery;
  Cidade: TCidade;
  vBuscaNome: Boolean;
  vTotBusca: Integer;
begin
  vBuscaNome := False;
  Cidade := TCidade.Create;
  Query := TFDQuery.Create(nil);
  vTotBusca := 0;
  try
    repeat
      vTotBusca := vTotBusca + 1;
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCidade.fdtrnsCidade;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                            ');
      Query.SQL.Add('  tb_cidade.cid_id,               ');
      Query.SQL.Add('  tb_cidade.cid_estado,           ');
      Query.SQL.Add('  tb_cidade.cid_nome,             ');
      Query.SQL.Add('  tb_estado.est_sigla,            ');
      Query.SQL.Add('  tb_cidade.cid_cep,              ');
      Query.SQL.Add('  tb_cidade.cid_codigo_municipio, ');
      Query.SQL.Add('  tb_cidade.cid_regiao,           ');
      Query.SQL.Add('  tb_cidade.cid_cod_nfse,         ');
      Query.SQL.Add('  tb_cidade.cid_ibs,              ');
      Query.SQL.Add('  tb_cidade.cid_gov_redutor,      ');
      Query.SQL.Add('  tb_estado.est_pais              ');
      Query.SQL.Add('from tb_cidade ');
      Query.SQL.Add('  left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) ');

      if not(pCodMunicipio = EmptyStr) then
      begin
        Query.SQL.Add('where ');
        Query.SQL.Add('  (tb_cidade.cid_codigo_municipio = :cid_codigo_municipio) ');
        Query.ParamByName('cid_codigo_municipio').AsString := pCodMunicipio;
      end
      else
      if (PCidId > 0) then
      begin
        Query.SQL.Add('where ');
        Query.SQL.Add('  (tb_cidade.cid_id = :CID_ID) ');
        Query.ParamByName('CID_ID').AsInteger := PCidId;
      end
      else
      if (not(pNomeCid = EmptyStr) and not(pSigla = EmptyStr)) then
      begin
        Query.SQL.Add('where ');
        Query.SQL.Add('  (tb_cidade.cid_nome = :cid_nome) ');
        Query.SQL.Add('  and                              ');
        Query.SQL.Add('  (tb_estado.est_sigla = :est_sigla) ');
        Query.ParamByName('cid_nome').AsString := UpperCase(pNomeCid);
        Query.ParamByName('est_sigla').AsString := UpperCase(pSigla);
      end;

      Query.Open;

      if (Query.RecordCount > 0) then
      begin
        vTotBusca := 2;
        Cidade.CidId           := Query.FieldByName('cid_id').AsInteger;
        Cidade.CidEstado       := Query.FieldByName('cid_estado').AsInteger;
        Cidade.CidNome         := Query.FieldByName('cid_nome').AsString;
        Cidade.CidUF           := Query.FieldByName('est_sigla').AsString;
        Cidade.CidCep          := Query.FieldByName('cid_cep').AsString;
        Cidade.CidCodMunicipio := Query.FieldByName('cid_codigo_municipio').AsString;
        Cidade.CidRegiao       := Query.FieldByName('cid_regiao').AsInteger;
        Cidade.CidPais         := UClassPais.RetornarDadosPais(Query.FieldByName('est_pais').AsInteger);
        Cidade.CidCodNFSe      := Query.FieldByName('cid_cod_nfse').AsString;
        Cidade.CidIbs          := Query.FieldByName('cid_ibs').AsCurrency;
        Cidade.CidGovRedutor   := Query.FieldByName('cid_gov_redutor').AsCurrency;

        // Se não tem cod NFSe usa codigo municipio
        if (Trim(Cidade.FCidCodNFSe) = EmptyStr) then
          Cidade.CidCodNFSe := Cidade.CidCodMunicipio;

      end
      else
      begin
        if (vBuscaNome = False) then
          vBuscaNome := True;

        Cidade.FCidId := 0;
      end;
      Query.Close;
    until vTotBusca = 2;
  finally
    FreeAndNil(Query);
  end;
  Result := Cidade;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCidade.fdqryLISTA_CIDADE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCidade.fdqryLISTA_CIDADE);
  DMCidade.fdqryLISTA_CIDADE.SQL.Clear;
  DMCidade.fdqryLISTA_CIDADE.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMCidade.fdqryLISTA_CIDADE.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCidade.fdqryLISTA_CIDADE.SQL.Add(' order by tb_cidade.cid_nome');
  DMCidade.fdqryLISTA_CIDADE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCidade.fdqryTB_CIDADE.Close;
  DMCidade.fdqryTB_CIDADE.ParamByName('cid_id').AsInteger := pAbertura.pInteger01;
  DMCidade.fdqryTB_CIDADE.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCidade.fdqryTB_CIDADE.State in [dsEdit, dsInsert]) then
        DMCidade.fdqryTB_CIDADE.Post;
      if (DMCidade.fdtrnsCidade.Active) then
        DMCidade.fdtrnsCidade.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMCidade.fdqryTB_CIDADE.Delete;
      if (DMCidade.fdtrnsCidade.Active) then
        DMCidade.fdtrnsCidade.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCidade.fdqryTB_CIDADE.State in [dsEdit]) then
      DMCidade.fdqryTB_CIDADE.Cancel;
    if (DMCidade.fdtrnsCidade.Active) then
      DMCidade.fdtrnsCidade.Rollback;
  end;
  DMCidade.fdqryTB_CIDADE.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCidade.fdqryTB_CIDADE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCidade.fdqryTB_CIDADE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCidade.fdqryTB_CIDADECID_ID.AsInteger := ProximoID;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCidade.fdqryTB_CIDADE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCidade.fdtrnsCidade;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_cidade.cid_id) + 1 PROXIMO_ID from tb_cidade ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMCidade.fdtrnsCidade.Active) then
      DMCidade.fdtrnsCidade.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornaDadosEstado(pEstadoId: Integer; pUF: string = ''): TEstado;
var
  Query: TFDQuery;
  Estado: TEstado;
begin
  Estado := TEstado.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCidade.fdtrnsCidade;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('  tb_estado.est_id,     ');
    Query.SQL.Add('  tb_estado.est_nome,   ');
    Query.SQL.Add('  tb_estado.est_pais,   ');
    Query.SQL.Add('  tb_estado.est_sigla,  ');
    Query.SQL.Add('  tb_estado.est_regiao, ');
    Query.SQL.Add('  coalesce(tb_estado.est_icms_aliq, 0) as est_icms_aliq, ');
    Query.SQL.Add('  coalesce(tb_estado.est_icms_aliq_cons_final, 0) as est_icms_aliq_cons_final, ');
    Query.SQL.Add('  coalesce(tb_estado.est_fcp_aliq, 0) as est_fcp_aliq, ');
    Query.SQL.Add('  tb_pais.pai_nome      ');
    Query.SQL.Add('from tb_estado          ');
    Query.SQL.Add('  left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id) ');
    Query.SQL.Add('where                  ');
    if (pEstadoId > 0) then
      Query.SQL.Add('  (tb_estado.est_id = :est_id)')
    else
    if (pUF <> '') then
      Query.SQL.Add('  (tb_estado.est_sigla = :est_sigla)');

    if (pEstadoId > 0) then
      Query.ParamByName('est_id').AsInteger := pEstadoId
    else
    if (pUF <> '') then
      Query.ParamByName('est_sigla').AsString := pUF;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Estado.EstId := Query.FieldByName('est_id').AsInteger;
      Estado.EstNome := Query.FieldByName('est_nome').AsString;
      Estado.EstSigla := Query.FieldByName('est_sigla').AsString;
      Estado.EstRegiao := Query.FieldByName('est_regiao').AsString;
      Estado.PaiNome := Query.FieldByName('pai_nome').AsString;
      Estado.EstICMSAliq := Query.FieldByName('est_icms_aliq').AsCurrency;
      Estado.EstICMSAliqConsFinal := Query.FieldByName('est_icms_aliq_cons_final').AsCurrency;
      Estado.EstFCPAliq := Query.FieldByName('est_fcp_aliq').AsCurrency;
    end
    else
    begin
      Estado.EstId := 0;
      Estado.EstICMSAliq := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Estado;
end;

function RetornaQueryPesquisa(): TFDQuery;
begin
  Result := DMCidade.fdqryPESQUISA_CIDADE;
end;

procedure FecharQueryPesquisa();
begin
  DMCidade.fdqryPESQUISA_CIDADE.Close;
end;


procedure AbrirQueryPesquisa();
begin
  DMCidade.fdqryPESQUISA_CIDADE.Open;
end;

end.
