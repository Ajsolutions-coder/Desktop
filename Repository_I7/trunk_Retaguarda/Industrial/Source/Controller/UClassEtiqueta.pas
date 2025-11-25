unit UClassEtiqueta;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.IniFiles, Vcl.Forms, ACBrDevice, ACBrETQ, ACBrETQClass;

Type
  TEtiqueta = Class
  Protected
    FPEtiq_empresa: Integer;
    FPEtiq_id: Integer;
    FPEtiq_produto: Integer;
    FPEtiq_costureiro: Integer;
    FPEtiq_quantidade: Integer;
    FPEtiq_pontos: Integer;
    FPEtiq_qtde_recepcionada: Integer;

  Published
    property Etiq_empresa : Integer read FPEtiq_empresa write FPEtiq_empresa;
    property Etiq_id : Integer read FPEtiq_id write FPEtiq_id;
    property Etiq_produto : Integer read FPEtiq_produto write FPEtiq_produto;
    property Etiq_costureiro : Integer read FPEtiq_costureiro write FPEtiq_costureiro;
    property Etiq_quantidade : Integer read FPEtiq_quantidade write FPEtiq_quantidade;
    property Etiq_pontos : Integer read FPEtiq_pontos write FPEtiq_pontos;
    property Etiq_qtde_recepcionada : Integer read FPEtiq_qtde_recepcionada write FPEtiq_qtde_recepcionada;
  End;

  TGondolaConf = record
    Modelo           : Integer;
    Porta            : string;
    LimparMemoria    : Boolean;
    DPI              : Integer;
    Temperatura      : Integer;
    Avanco           : Integer;
    TipoImpressao    : Integer;
    TipoEtiqueta     : Integer;

    Costureiro01     : Integer;
    Costureiro02     : Integer;
    Fechamento       : Integer;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();

  function RetornarConfGondola(): TGondolaConf;
  procedure ConfigurarGondola(pGondola: TGondolaConf);

  procedure AbrirQueryEtiquetaGondola();
  procedure FecharQueryEtiquetaGondola();

  procedure AtivarACBrETQ(pGondola: TGondolaConf);
  procedure AtivarACBrETQMateriaPrima(pGondola: TGondolaConf);

  procedure ImprimirGondolaSimples(pGondola: TGondolaConf; pImpressora: string);
  function MontarEtiqueta(pGondola: TGondolaConf; pContador : Integer) : string;

  function RetornaDadosMarca(pEtiqueta: Integer): TEtiqueta;
  procedure GravarEtiqueta(pID: Integer; pBarras: string);
  procedure AtualizarStatusImpressao(pID: Integer);
  procedure AtualizarRecepcionadaCapa(pControle: Integer; pRecepcionada: Integer);
  procedure ReimprimirEitquetas(pGondola : TGondolaConf; pImpressora: string);
  procedure ReimprimirEitquetaMateriaPrima(pGondola : TGondolaConf; pImpressora: string);

  procedure AbrirQueryRelEtiquetas(pDataInicio, pDataFim: TDate);
  procedure FecharQueryRelEtiquetas();

  procedure AbrirQueryRelGraficoEtiquetas(pDataInicio, pDataFim: TDate);
  procedure FecharQueryRelGraficoEtiquetas();

  // Materia Prima
  procedure ConfigurarGondolaMateriaPrima(pGondola: TGondolaConf);
  function RetornarConfGondolaMateriaPrima(): TGondolaConf;
  procedure ImprimirEtiquetaMateriaPrima(pGondola: TGondolaConf; pImpressora: string; pRecepcao : Integer);
  procedure MontarEtiquetaMateriaPrima(pGondola: TGondolaConf; pContador : Integer);
  procedure AtualizarStatusImpressaoMateriaPrima(pID: Integer; pImpressao: Integer);

  // Envasamento
  procedure ConfigurarGondolaEnvasamento(pGondola: TGondolaConf);
  function RetornarConfGondolaEnvasamento(): TGondolaConf;
  procedure ImprimirEtiquetaEnvasamento(pGondola: TGondolaConf; pImpressora: string; pRecepcao : Integer);
  procedure MontarEtiquetaEnvasamento(pGondola: TGondolaConf);
  //procedure AtualizarStatusImpressaoMateriaPrima(pID: Integer; pImpressao: Integer);

  var
    QryAnterior, QryNovo : TFDQuery;
    vModeloImpressora    : string;
    Qtde_Etiquetas       : Integer;

implementation

uses UDMEtiqueta, UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMEtiquetaItens,
  UClassNotaFiscalRecebida, UDMNotaFiscalRecebida, UDMOrdemProducao, UDMProduto;

//Saldo Plano Contas
procedure AbrirQueryRelEtiquetas(pDataInicio, pDataFim: TDate);
begin
  DMEtiqueta.fdqryRel_Etiquetas.Close;
  //DMEtiqueta.fdqryRel_Etiquetas.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiqueta.fdqryRel_Etiquetas.ParamByName('data_inicial').AsDate := pDataInicio;
  DMEtiqueta.fdqryRel_Etiquetas.ParamByName('data_final').AsDate   := pDataFim;
  DMEtiqueta.fdqryRel_Etiquetas.Open;
end;

procedure FecharQueryRelEtiquetas();
begin
  DMEtiqueta.fdqryRel_Etiquetas.Close;
end;

procedure AbrirQueryRelGraficoEtiquetas(pDataInicio, pDataFim: TDate);
begin
  DMEtiqueta.fdqryGrafico_Etiqueta.Close;
  DMEtiqueta.fdqryGrafico_Etiqueta.ParamByName('etiq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiqueta.fdqryGrafico_Etiqueta.ParamByName('data_inicial').AsDate := pDataInicio;
  DMEtiqueta.fdqryGrafico_Etiqueta.ParamByName('data_final').AsDate   := pDataFim;
  DMEtiqueta.fdqryGrafico_Etiqueta.Open;
end;

procedure FecharQueryRelGraficoEtiquetas();
begin
  DMEtiqueta.fdqryGrafico_Etiqueta.Close;
end;


procedure AbrirQueryLista;
begin
  DMEtiqueta.fdqryLISTA_ETIQUETA.Close;
  DMEtiqueta.fdqryLISTA_ETIQUETA.ParamByName('etiq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiqueta.fdqryLISTA_ETIQUETA.Open();
end;

procedure FecharQueryLista;
begin
  DMEtiqueta.fdqryLISTA_ETIQUETA.Close;
  if (DMEtiqueta.fdqryLISTA_ETIQUETA.Active) then
    DMEtiqueta.fdtrnsETIQUETA.Commit;
end;

procedure AbrirQueryEtiquetaGondola();
begin

end;

procedure FecharQueryEtiquetaGondola();
begin

end;



procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMEtiqueta.fdqryTB_ETIQUETAETIQ_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEtiqueta.fdqryTB_ETIQUETA.State in [dsEdit, dsInsert]) then
          DMEtiqueta.fdqryTB_ETIQUETA.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassETIQUETA.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassETIQUETA.ExcluirMarcaEmpresaHeranca();
      DMEtiqueta.fdqryTB_ETIQUETA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEtiqueta.fdqryTB_ETIQUETA;
      UClassAuditoria.AuditarQuery('TB_ETIQUETAS', 'ETIQUETAS', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMEtiqueta.fdtrnsETIQUETA, TGlobal.GetInstance.UsuId);
    end;

    if (DMEtiqueta.fdtrnsETIQUETA.Active) then
      DMEtiqueta.fdtrnsETIQUETA.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEtiqueta.fdqryTB_ETIQUETA.State in [dsEdit]) then
      DMEtiqueta.fdqryTB_ETIQUETA.Cancel;

    if (DMEtiqueta.fdtrnsETIQUETA.Active) then
      DMEtiqueta.fdtrnsETIQUETA.Rollback;
  end;
  //UClassCascalho.FecharQueryPesquisa;
  //UClassTransportador.FecharQueryPesquisa;
  //DMEtiqueta.fdqryTB_ETIQUETA.Refresh;
  DMEtiqueta.fdqryTB_ETIQUETA.Close;

  UClassEtiqueta.FecharQueryLista;
  UClassEtiqueta.AbrirQueryLista();
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMEtiqueta.fdqryLISTA_ETIQUETA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEtiqueta.fdqryLISTA_ETIQUETA);
  DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Clear;
  DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Add(SqlPadrao);
  DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Add(' where ( tb_etiquetas.etiq_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Add(' order by tb_etiquetas.etiq_id desc');
  DMEtiqueta.fdqryLISTA_ETIQUETA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEtiqueta.fdtrnsETIQUETA.StartTransaction;
  DMEtiqueta.fdqryTB_ETIQUETA.Close;
  //UClassCostureiro.AbrirQueryPesquisa();
  //UClassTransportador.AbrirQueryPesquisa();
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEtiqueta.fdqryTB_ETIQUETA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEtiqueta.fdqryTB_ETIQUETAEtiq_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMEtiqueta.fdqryTB_ETIQUETAEtiq_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ETIQUETAS');

    // 4 - Preecher os campos chave
    DMEtiqueta.fdqryTB_ETIQUETAETIQ_EMISSAO.AsDateTime := UClassGlobal.getDate;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEtiqueta.fdqryTB_ETIQUETA.SQL.Text;
    QryAnterior.ParamByName('etiq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('etiq_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMEtiqueta.fdqryTB_ETIQUETA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMEtiqueta.fdqryTB_ETIQUETA.Close;
  DMEtiqueta.fdqryTB_ETIQUETA.ParamByName('etiq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiqueta.fdqryTB_ETIQUETA.ParamByName('etiq_id').AsInteger := pAbertura.pInteger01;
  DMEtiqueta.fdqryTB_ETIQUETA.Open;
end;

function RetornaDadosMarca(pETIQUETA: Integer): TETIQUETA;
var
  Query: TFDQuery;
  vETIQUETA: TETIQUETA;
begin
  vETIQUETA := TETIQUETA.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                       ');
    Query.SQL.Add(' tb_etiquetas.etiq_id,                        ');
    Query.SQL.Add(' tb_etiquetas.etiq_qtde_recepcionada          ');
    Query.SQL.Add(' from tb_etiquetas                            ');
    Query.SQL.Add(' where                                        ');
    Query.SQL.Add(' (tb_etiquetas.etiq_empresa  = :etiq_empresa) ');
    Query.SQL.Add(' and (tb_etiquetas.etiq_id = :etiq_id)        ');
    Query.ParamByName('etiq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('etiq_id').AsInteger      := pETIQUETA;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vETIQUETA.FPEtiq_Id := Query.FieldByName('etiq_id').AsInteger;
      vETIQUETA.FPEtiq_qtde_recepcionada := Query.FieldByName('etiq_qtde_recepcionada').AsInteger;
    end
    else
      vETIQUETA.FPEtiq_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vETIQUETA;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_ETIQUETAS (ETIQ_EMPRESA, ETIQ_ID) ');
    Query.SQL.Add(' values (:ETIQ_EMPRESA, :ETIQ_ID)                           ');
    Query.SQL.Add(' matching (ETIQ_EMPRESA, ETIQ_ID)                           ');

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
        //UClassExportarCadastro.ExportarCadastro(Query, DMEtiqueta.fdqryTB_ETIQUETA, 'ETIQ_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMarcaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_ETIQUETA             ');
    Query.SQL.Add(' where (ETIQ_EMPRESA = :empresa) and ');
    Query.SQL.Add(' (ETIQ_ID = :codigo)                 ');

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
        //UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMEtiqueta.fdqryTB_ETIQUETAETIQ_ID.AsInteger);
        DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImprimirGondolaSimples(pGondola: TGondolaConf; pImpressora: string);
var
   i: Integer;
   Contador : Integer;
   vBarras : string;
begin
  UClassEtiqueta.AbrirQueryEtiquetaGondola;
  //DMEtiqueta.fdqryLISTA_ETIQUETA.First;
  try
    //while not(DMEtiqueta.fdqryLISTA_ETIQUETA.Eof) do
    //   begin
       Contador          := 0;
       vBarras           := EmptyStr;
       vModeloImpressora := pImpressora;

       for i := 1 to DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_QUANTIDADE.AsInteger do
       begin
          Contador := Contador + 1;
          vBarras  := MontarEtiqueta(pGondola, Contador);

          // vamos gravar os itens na tabela Etiquetas_itens.
          GravarEtiqueta(DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger, vBarras);
       end;
 //     DMEtiqueta.fdqryLISTA_ETIQUETA.Next;
 //   end;
       UClassEtiqueta.AtualizarStatusImpressao(DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger);
  finally
     FecharQueryEtiquetaGondola;
  end;
end;

function MontarEtiqueta(pGondola: TGondolaConf; pContador : Integer) : string;
var
   ContadorExibir: string;
   Contagem: string;
   Costureiro: string;
   NomeProduto: string;
   NomeLimitado: string;
   SeqLimitado: string;
   NrControle: string;
   CodigoBarras: string;
   ContadorBarras: string;
   Tamanho: Integer;

begin
  Contagem := '';
  Costureiro := '';
  ContadorExibir := '';
  NomeProduto := '';
  NomeLimitado := '';
  NrControle := '';
  SeqLimitado := '';
  CodigoBarras := '';
  ContadorBarras := '';
  Tamanho := 0;

  AtivarACBrETQ(pGondola);
  with DMEtiqueta.ACBrETQ do
  begin
    try
       ContadorExibir := FormatFloat('000', pContador);
       ContadorBarras := FormatFloat('0000', pContador);
       Contagem := 'SEQ: ' + ContadorExibir + '/' + FormatFloat('000', DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_QUANTIDADE.AsInteger);
       Costureiro := 'COSTUREIRO: ' + DMEtiqueta.fdqryLISTA_ETIQUETACOST_NOME.AsString;
       Tamanho := Length(DMEtiqueta.fdqryLISTA_ETIQUETAPRD_DESCRICAO.AsString);
       if Tamanho >= 34 then
       begin
          NomeLimitado :=  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMEtiqueta.fdqryLISTA_ETIQUETAPRD_DESCRICAO.AsString, 1, 34),' ',34);
       end
       else
       begin
          NomeLimitado :=  DMEtiqueta.fdqryLISTA_ETIQUETAPRD_DESCRICAO.AsString;
       end;
       // caso a impressora S4M não imprima até o fim da etiqueta, ou seja, o tamanho da linha chegue até no meio ou um pouco mais somente, vá no menu do display dela e altera o parâmetro "Print Width".
       SeqLimitado := formatfloat('#0.00', DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_PONTOS.AsCurrency);
       NomeProduto := NomeLimitado + ' - ' + SeqLimitado;
       NrControle := 'CONTROLE: ' + FormatFloat('000000', DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger);
       // vou montar o código de barras para fugir do digito verificador desta forma:
       // 7 digitos para o ID (não sei o motivo mas o leitor começa a ler do 2º digito para frente na etiqueta.
       // 4 digitos para o Sequencial (o que me interessa para poder controlar qual etiquta já foi lida
       // 2 digitos finais zerados só para ficar com o dígito.
       CodigoBarras := FormatFloat('0000000', DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger) + ContadorBarras + '00';
       IniciarEtiqueta;
       if (vModeloImpressora = 'Zebra') then
          begin
             // 30, 30 = fonte
             ImprimirTexto(orNormal, '0', 30, 30, 2, 0, NomeProduto, 0, True);
             // 8 = posição DA linha      11 = posição NA linha        8 = altura do codigo
             //ImprimirBarras(orNormal, barEAN13, 2, 2, 8, 11, CodigoBarras, 8, becSIM); // pediram para voltar o codigo para o fim de novo. (passei o '11' para '45').
             ImprimirBarras(orNormal, barEAN13, 2, 2, 8, 45, CodigoBarras, 8, becSIM);
             // 11 = posição DA linha      45 = posição NA linha
             //ImprimirTexto(orNormal, '0', 30, 30, 11, 45, NrControle, 0, True); // por causa do codigo que foi para o fim. (passei o '45' para '11').
             ImprimirTexto(orNormal, '0', 30, 30, 11, 11, NrControle, 0, True);
             // 21 = posição DA linha       0 = posição NA linha
             ImprimirTexto(orNormal, '0', 30, 30, 21, 0, Costureiro, 0, True);
             // 21 = posição DA linha      54 = posição NA linha
             ImprimirTexto(orNormal, '0', 30, 30, 21, 54, Contagem, 0, True);
          end;

       if (vModeloImpressora = 'Argox') then
          begin
             ImprimirTexto(orNormal, 2, 2, 2, 20, 3, NomeProduto);
             ImprimirBarras(orNormal, barEAN13, 2, 2, 8, 5, CodigoBarras, 8, becSIM);
             ImprimirTexto(orNormal, 2, 2, 1, 14, 50, NrControle);
             ImprimirTexto(orNormal, 2, 2, 1, 9, 50, Contagem);
             ImprimirTexto(orNormal, 2, 2, 1, 2, 3, Costureiro);
          end;
       FinalizarEtiqueta((1), pGondola.Avanco);
       Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
      Result := CodigoBarras;
    end;
  end;
end;

function RetornarConfGondola(): TGondolaConf;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
  vGondola: TGondolaConf;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA_COSTUREIRO', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA_COSTUREIRO', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA_COSTUREIRO', 'TipoEtiqueta', 0);
    //vGondola.Copias      := ArquivoINI.ReadInteger('GONDOLA', 'Copias', 0);

    vGondola.Costureiro01  := ArquivoINI.ReadInteger('METAS_SETORES', 'Costureiro01', 0);
    vGondola.Costureiro02  := ArquivoINI.ReadInteger('METAS_SETORES', 'Costureiro02', 0);
    vGondola.Fechamento    := ArquivoINI.ReadInteger('METAS_SETORES', 'Fechamento', 0);

    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;

procedure AtivarACBrETQ(pGondola: TGondolaConf);        // Zebra
begin
  with DMEtiqueta.ACBrETQ do
  begin
     DPI           := TACBrETQDPI(pGondola.DPI);
     Modelo        := TACBrETQModelo(pGondola.Modelo);
     Porta         := pGondola.Porta;
     LimparMemoria := pGondola.LimparMemoria;
     Avanco        := pGondola.Avanco;
     Ativar;
  end;
end;

procedure AtivarACBrETQMateriaPrima(pGondola: TGondolaConf);        // Zebra
begin
  with DMNotaFiscalRecebida.ACBrETQ do
  begin
     DPI           := TACBrETQDPI(pGondola.DPI);
     Modelo        := TACBrETQModelo(pGondola.Modelo);
     Porta         := pGondola.Porta;
     LimparMemoria := pGondola.LimparMemoria;
     Avanco        := pGondola.Avanco;
     Ativar;
  end;
end;

procedure AtivarACBrETQEnvasamento(pGondola: TGondolaConf);        // Zebra
begin
  with DMOrdemProducao.ACBrETQ do
  begin
     DPI           := TACBrETQDPI(pGondola.DPI);
     Modelo        := TACBrETQModelo(pGondola.Modelo);
     Porta         := pGondola.Porta;
     LimparMemoria := pGondola.LimparMemoria;
     Avanco        := pGondola.Avanco;
     Ativar;
  end;
end;

procedure ConfigurarGondola(pGondola: TGondolaConf);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA_COSTUREIRO', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA_COSTUREIRO', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA_COSTUREIRO', 'TipoEtiqueta', pGondola.TipoEtiqueta);
      //ArquivoINI.WriteString('GONDOLA', 'Copias', IntToStr(pGondola.Copias));

      ArquivoINI.WriteInteger('METAS_SETORES', 'Costura01', pGondola.Costureiro01);
      ArquivoINI.WriteInteger('METAS_SETORES', 'Costura02', pGondola.Costureiro02);
      ArquivoINI.WriteInteger('METAS_SETORES', 'Fechamento', pGondola.Fechamento);

    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Gôndola: ' + e.Message);
    end;
  end;
end;

procedure GravarEtiqueta(pID: Integer; pBarras: string);
var
  Query         : TFDQuery;
  ControleBarras: string;
  Controle      : Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    ControleBarras := Copy(pBarras, 8, 4);
    Controle       := StrToInt(ControleBarras);

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ETIQUETA_ITENS (ETQTI_EMPRESA, ETQTI_ID, ETQTI_ETIQUETA, ETQTI_BARRAS, ETQTI_RECOLHIDA, ETQTI_SEQUENCIA, ETQTI_SELECIONADO)       ');
    Query.SQL.Add('                        values (:ETQTI_EMPRESA, :ETQTI_ID, :ETQTI_ETIQUETA, :ETQTI_BARRAS, :ETQTI_RECOLHIDA, :ETQTI_SEQUENCIA, :ETQTI_SELECIONADO)');
    Query.ParamByName('ETQTI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ETQTI_ID').AsInteger         := TGlobal.GetInstance.proximoID('TB_ETIQUETA_ITENS');;
    Query.ParamByName('ETQTI_ETIQUETA').AsInteger   := pID;
    Query.ParamByName('ETQTI_BARRAS').AsString      := pBarras;
    Query.ParamByName('ETQTI_RECOLHIDA').AsString   := 'N';
    Query.ParamByName('ETQTI_SEQUENCIA').AsInteger  := Controle;
    Query.ParamByName('ETQTI_SELECIONADO').AsString := 'N';

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusImpressao(pID: Integer);
var
  Query         : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ETIQUETAS set ETIQ_IMPRESSAO = :ETIQ_IMPRESSAO       ');
    Query.SQL.Add(' where (ETIQ_EMPRESA = :ETIQ_EMPRESA) and (ETIQ_ID = :ETIQ_ID)  ');
    Query.ParamByName('ETIQ_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ETIQ_ID').AsInteger         := pID;
    Query.ParamByName('ETIQ_IMPRESSAO').AsString   := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarRecepcionadaCapa(pControle: Integer; pRecepcionada: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsETIQUETA;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ETIQUETAS set ETIQ_QTDE_RECEPCIONADA = :ETIQ_QTDE_RECEPCIONADA  ');
    Query.SQL.Add(' where (ETIQ_EMPRESA = :ETIQ_EMPRESA) and (ETIQ_ID = :ETIQ_ID)             ');
    Query.ParamByName('ETIQ_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ETIQ_ID').AsInteger                := pControle;
    Query.ParamByName('ETIQ_QTDE_RECEPCIONADA').AsInteger := (pRecepcionada + 1);
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ReimprimirEitquetas(pGondola : TGondolaConf; pImpressora: string);
var
   i: Integer;
   Contador : Integer;
   vBarras  : string;
begin
   vModeloImpressora := pImpressora;
   Contador := DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENSETQTI_SEQUENCIA.AsInteger;
   vBarras := UClassEtiqueta.MontarEtiqueta(pGondola, Contador);
end;

procedure ReimprimirEitquetaMateriaPrima(pGondola : TGondolaConf; pImpressora: string);
var
   i: Integer;
   Contador : Integer;
begin
   vModeloImpressora := pImpressora;
   Contador := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_SEQUENCIA.AsInteger;
   UClassEtiqueta.MontarEtiquetaMateriaPrima(pGondola, Contador);
end;

procedure ConfigurarGondolaMateriaPrima(pGondola: TGondolaConf);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA_MAT_PRIMA', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA_MAT_PRIMA', 'TipoEtiqueta', pGondola.TipoEtiqueta);
      //ArquivoINI.WriteString('GONDOLA', 'Copias', IntToStr(pGondola.Copias));

    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Gôndola: ' + e.Message);
    end;
  end;
end;

function RetornarConfGondolaMateriaPrima(): TGondolaConf;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
  vGondola: TGondolaConf;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA_MAT_PRIMA', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA_MAT_PRIMA', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'TipoEtiqueta', 0);
    //vGondola.Copias      := ArquivoINI.ReadInteger('GONDOLA', 'Copias', 0);

    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;

procedure ConfigurarGondolaEnvasamento(pGondola: TGondolaConf);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA_ENVASAMENTO', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA_ENVASAMENTO', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA_ENVASAMENTO', 'TipoEtiqueta', pGondola.TipoEtiqueta);

    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Gôndola: ' + e.Message);
    end;
  end;
end;

function RetornarConfGondolaEnvasamento(): TGondolaConf;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
  vGondola: TGondolaConf;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA_ENVASAMENTO', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA_ENVASAMENTO', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA_ENVASAMENTO', 'TipoEtiqueta', 0);
    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;

procedure ImprimirEtiquetaMateriaPrima(pGondola: TGondolaConf; pImpressora: string; pRecepcao : Integer);
var
   i                 : Integer;
   Contador          : Integer;
   Qtde_Produto_Nota : Integer;
   Fator_Produto     : string;
   Volume_Produto    : Integer;
   //Qtde_Etiquetas    : Integer;
begin
  try
    DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.First;
    while not (DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Eof) do
    begin
       vModeloImpressora := pImpressora;

       if DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_SELECIONADO.AsString = 'S' then
       begin
         Contador := 0;
         Qtde_Produto_Nota := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_QUANTIDADE.AsInteger;
         Fator_Produto     := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMAPRD_FATOR_VOLUME.AsString;
         Volume_Produto    := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMAPRD_VOLUME.AsInteger;

         if (Fator_Produto = 'D') then
            begin
               Qtde_Etiquetas := Round(Qtde_Produto_Nota / Volume_Produto);
            end
         else
            begin
               Qtde_Etiquetas := Round(Qtde_Produto_Nota * Volume_Produto);
            end;

         for i := 1 to Qtde_Etiquetas do
         begin
            Contador := Contador + 1;
            MontarEtiquetaMateriaPrima(pGondola, Contador);
         end;
         AtualizarStatusImpressaoMateriaPrima(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_RECEPCAO_COMPRA.AsInteger, DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_SEQUENCIA.AsInteger);
       end;
       DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Next;
    end;
  finally
    DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  end;
end;

procedure MontarEtiquetaMateriaPrima(pGondola: TGondolaConf; pContador : Integer);
var
   ContadorExibir    : string;
   Contagem          : string;
   Descricao_Produto : string;
   Lote              : string;
   Lote_Barras       : string;
   SeqLimitado       : string;
   NrControle        : string;
   CodFornecedor     : string;
   CodProduto        : string;
   CodigoBarras      : string;
   CodNotaFiscal     : string;

begin
  Contagem          := '';
  Descricao_Produto := '';
  Lote              := '';
  Lote_Barras       := '';
  NrControle        := '';
  SeqLimitado       := '';
  CodFornecedor     := '';
  CodProduto        := '';
  CodigoBarras      := '';
  CodNotaFiscal     := '';

  AtivarACBrETQMateriaPrima(pGondola);
  with DMNotaFiscalRecebida.ACBrETQ do
  begin
    try
       ContadorExibir    := FormatFloat('000', Qtde_Etiquetas);
       Contagem          := 'SEQ: ' + FormatFloat('000', pContador) + '/' + ContadorExibir;
       Descricao_Produto := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_DESCRICAO.AsString;
       Lote_Barras       := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_LOTE.AsString, ' ', 18);
       Lote              := DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_LOTE.AsString;
       CodFornecedor     := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOM_FORNECEDOR.AsString, '0', 4);
       CodProduto        := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_PRODUTO.AsString, '0', 4);
       CodNotaFiscal     := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOM_NOTA_FISCAL.AsString, '0', 4);
       CodigoBarras      := CodNotaFiscal + CodFornecedor + CodProduto + Lote_Barras;

       IniciarEtiqueta;
       if (vModeloImpressora = 'Zebra') then
          begin
             // Se algum dia utilizarem "Zebra", é só incrementar aqui.
          end;

       if (vModeloImpressora = 'Argox') then
          begin
             // na Argox o texto começa a ser impresso debaixo para cima, portanto, por isto começa do 20 e vai decrescendo. (...20, 20, 12, etc).
             ImprimirBarras(orNormal, barCODE128, 2, 2, 20, 6, CodigoBarras, 6, becSIM);
             ImprimirTexto(orNormal, 2, 2, 2, 32, 6, TGlobal.GetInstance.EmpFantasia);
             ImprimirTexto(orNormal, 2, 2, 1, 32, 62, Contagem);
             ImprimirTexto(orNormal, 2, 2, 2, 12, 6, Descricao_Produto);
             ImprimirTexto(orNormal, 2, 2, 2, 3, 6, Lote);
          end;

       FinalizarEtiqueta((1), pGondola.Avanco);
       Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
    end;
  end;
end;

procedure ImprimirEtiquetaEnvasamento(pGondola: TGondolaConf; pImpressora: string; pRecepcao : Integer);
var
   i, Qtde_Ope, QtdePrde : Integer;
begin
  try
    DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.First;
    while not (DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.Eof) do
    begin
       vModeloImpressora := pImpressora;

       Qtde_Ope := DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_QUANTIDADE.AsInteger;
       QtdePrde := DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOPRDE_QUANTIDADE.AsInteger;

       Qtde_Etiquetas := Round(Qtde_Ope / QtdePrde);
       for i := 1 to Qtde_Etiquetas do
         begin
            MontarEtiquetaEnvasamento(pGondola);
         end;
       DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.Next;
    end;
  finally
    //DMOrdemProducao.fdtrnsOrdemProducao.CommitRetaining;
  end;
end;

procedure MontarEtiquetaEnvasamento(pGondola: TGondolaConf);
var
  Descricao_Produto : string;
  Lote              : string;
  Lote_Barras       : string;
  ProdutoMestre     : string;
  ProdutoItem       : string;
  CodigoBarras      : string;
  Empresa           : string;
  OrdemProducao     : string;
  Emissao           : string;
  Validade          : TDateTime;
  TextoVal          : string;
  Quantidade        : string;
begin
  Descricao_Produto := '';
  Lote              := '';
  Lote_Barras       := '';
  ProdutoMestre     := '';
  ProdutoItem       := '';
  CodigoBarras      := '';
  Validade          := 0;
  Quantidade        := '';

  AtivarACBrETQEnvasamento(pGondola);
  with DMOrdemProducao.ACBrETQ do
  begin
    try
       Empresa           := TGlobal.GetInstance.EmpFantasia;
       OrdemProducao     := TGlobal.GetInstance.PreencherEspacoEsquerda(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_ORDEM_PRODUCAO.AsString, '0', 2);
       Descricao_Produto := TGlobal.GetInstance.PreencherEspacoEsquerda(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOPRD_DESCRICAO.AsString, '0', 6);
       ProdutoMestre     := TGlobal.GetInstance.PreencherEspacoEsquerda(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO.AsString, '0', 4);
       ProdutoItem       := TGlobal.GetInstance.PreencherEspacoEsquerda(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsString, '0', 4);
       Emissao           := 'FAB: ' + DateTimeToStr(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_DT_EMISSAO.AsDateTime);
       Validade          := IncMonth(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_DT_EMISSAO.AsDateTime, 6);
       TextoVal          := 'VAL: ' + DateToStr(Validade);
       Lote              := TGlobal.GetInstance.PreencherEspacoEsquerda(DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOOPE_LOTE.AsString, '0', 6);
       CodigoBarras      := Empresa + OrdemProducao + ProdutoMestre + Lote + ProdutoItem;
       Quantidade        := 'QUANT.: ' + DMOrdemProducao.fdqryETIQUETA_ENVASAMENTOPRDE_QUANTIDADE.AsString + ' KGS';

       IniciarEtiqueta;
       if (vModeloImpressora = 'Zebra') then
          begin
             // Se algum dia utilizarem "Zebra", é só incrementar aqui.
              ImprimirTexto(orNormal, '0', 100, 100, 3, 3, 'PEDIDO DE TESTE AGORA: ', 0, True);

//              ImprimirTexto(orNormal, '0', 35, 35, 18, 3, 'CLIENTE: ' + FormatFloat('00000', DMPDV.fdqryETQ_PEDIDO_VENDAPDV_CLIENTE.AsInteger), 0, True);
//              ImprimirTexto(orNormal, '0', 35, 35, 23, 3, Copy(DMPDV.fdqryETQ_PEDIDO_VENDACLI_RSOCIAL_NOME.AsString, 1, 50) , 0, True);
//              ImprimirTexto(orNormal, '0', 35, 35, 28, 3, 'CIDADE: ' + Copy(DMPDV.fdqryETQ_PEDIDO_VENDACID_NOME.AsString, 01, 23) + ' - ' + DMPDV.fdqryETQ_PEDIDO_VENDAEST_SIGLA.AsString, 0, True);
//              ImprimirTexto(orNormal, '0', 100, 100, 38, 25, Informa, 0, True);
          end;
       if (vModeloImpressora = 'Argox') then
          begin
            // na Argox o texto começa a ser impresso debaixo para cima, portanto, por isto começa do 20 e vai decrescendo. (...20, 20, 12, etc).
            ImprimirTexto(orNormal, 1, 2, 2, 32, 6, Empresa);
            ImprimirTexto(orNormal, 1, 2, 2, 32, 25, Emissao);
            ImprimirTexto(orNormal, 2, 2, 2, 29, 65, 'LOTE: ');
            ImprimirTexto(orNormal, 2, 2, 2, 29, 80, Lote);
            ImprimirTexto(orNormal, 1, 2, 2, 27, 25, TextoVal);
            ImprimirTexto(orNormal, 2, 2, 2, 17, 6, Descricao_Produto);
            ImprimirTexto(orNormal, 1, 2, 2, 11, 70, Quantidade);
            ImprimirBarras(orNormal, barCODE128, 2, 2, 2, 8, CodigoBarras, 6, becSIM);
          end;
       FinalizarEtiqueta((1), pGondola.Avanco);
       Imprimir(1, pGondola.Avanco);
    finally
      Desativar;
    end;
  end;
end;

procedure AtualizarStatusImpressaoMateriaPrima(pID: Integer; pImpressao: Integer);
var
  Query         : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEPCAO_COMPRA_ITEM set RCOI_IMPRESSAO = ''S''                    ');
    Query.SQL.Add(' where (RCOI_EMPRESA = :RCOI_EMPRESA) and (RCOI_RECEPCAO_COMPRA = :RCOI_RECEPCAO_COMPRA) and (RCOI_SEQUENCIA = :RCOI_SEQUENCIA)');
    Query.ParamByName('RCOI_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('RCOI_SEQUENCIA').AsInteger       := pImpressao;
    Query.ParamByName('RCOI_RECEPCAO_COMPRA').AsInteger := pID;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
