unit UClassRecepcaoCompra;

interface

uses UClassGlobal, UDMRecepcaoCompra, UClassFornecedor, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes,
       Messages, Variants, Dialogs, ComObj, UClassUnidadeMedida, UClassAuditoria, System.IniFiles,
  UClassProduto, UClassPedidoCompra, UDMPedidoCompra, Vcl.Forms, ACBrDevice, ACBrETQ, ACBrETQClass;

Type

  TGondolaConf = record
    Modelo           : Integer;
    Porta            : string;
    LimparMemoria    : Boolean;
    DPI              : Integer;
    Temperatura      : Integer;
    Avanco           : Integer;
    TipoImpressao    : Integer;
    TipoEtiqueta     : Integer;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryPedidoCompra(pStatus, pPedido, pFornecedor, pProduto, pTipoData:string; pDataInicial, pDataFinal: TDate);
  function RetornarQtdeRecebidoItem(pPedidoCompra, pSequencia: Integer): Double;
  procedure AtualizarPedidoCompra(Acao: string = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorRecepcaoCompra(Acao: string);
  procedure MovimentarEstoque(pAcao : string);

  procedure ImprimirGondolaSimples(pGondola: TGondolaConf; pImpressora: string);
  function MontarEtiqueta(pGondola: TGondolaConf; pContador : Integer) : string;
  function RetornarConfGondola(): TGondolaConf;
  procedure ConfigurarGondola(pGondola: TGondolaConf);
  procedure ReimprimirEitquetas(pGondola : TGondolaConf; pImpressora: string);

  procedure AbrirQueryEtiquetaGondola();
  procedure FecharQueryEtiquetaGondola();
  procedure AtualizarStatusImpressao(pID: Integer);

  procedure AtivarACBrETQ(pGondola: TGondolaConf);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialRecepcaoCompraItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirRecepcaoCompraItem(pPedidoCompra: integer);
  procedure CalcularValorUnitario();
  procedure CalcularValorRecepcaoCompraItem();

  // Importar Compra
  function RetornaQueryPesquisa : TFDQuery;
  procedure ImportarPedidoCompra(pPedidoCompra: Integer);


  // Pagamentos
  procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
  procedure FecharListaPagamentos();
  procedure ExcluirFinanceiro();

  // Lançar Custo
  procedure AbrirQueryListaCusto(pPedidoCompra: integer);
  procedure FecharQueryListaCusto();
  procedure AbrirQueryCusto(pAbertura: TParametro);
  procedure IncluirCustoProdutos();
  procedure ExcluirCustoProduto(pPedidoCompra: integer);
  procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroCusto(Botao, Acao: string);
  procedure CalcularPrecoVendaProduto();
  procedure CalcularLucroProduto();
  procedure CalcularCustoAdicional(pValor: Currency);
  procedure MarcarDesmarcarCustos(pSelecionar: string);
  procedure AtualizarCustoProdutos();
  procedure EnviarProdutosGondola();
  procedure DesmarcarGondola();

var
  QryItemAnterior, QryItemNovo : TFDQuery;
  vModeloImpressora            : string;
  vAcaoManutencao              : string;   // Variavel que vai controlar a Ação do formulario de Manutenção
                                           // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
implementation

uses UClassPagamento, UDMEtiquetaRecepcaoCompraItens;


procedure AbrirQueryLista;
begin
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Close;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.ParamByName('rcom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.ParamByName('rcom_dt_emissao').AsDate := getDate;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Open();
end;

procedure FecharQueryLista();
begin
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Close;
  if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
    DMRecepcaoCompra.fdtrnsRecepcaoCompra.Commit;
end;

procedure AtivarACBrETQ(pGondola: TGondolaConf);        // Zebra
begin
  with DMEtiquetasRecepcaoCompraItens.ACBrETQ do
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

function RetornarConfGondola(): TGondolaConf;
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

procedure AbrirQueryEtiquetaGondola();
begin

end;

procedure FecharQueryEtiquetaGondola();
begin

end;

procedure ImprimirGondolaSimples(pGondola: TGondolaConf; pImpressora: string);
var
   i: Integer;
   Contador : Integer;
   vBarras : string;
begin
  UClassRecepcaoCompra.AbrirQueryEtiquetaGondola;
  //DMEtiqueta.fdqryLISTA_ETIQUETA.First;
  try
    //while not(DMEtiqueta.fdqryLISTA_ETIQUETA.Eof) do
    //   begin
       Contador          := 0;
       vBarras           := EmptyStr;
       vModeloImpressora := pImpressora;

       for i := 1 to DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_QUANTIDADE.AsInteger do
       begin
          Contador := Contador + 1;
          vBarras  := MontarEtiqueta(pGondola, Contador);

          // vamos gravar os itens na tabela Etiquetas_itens.
          //GravarEtiqueta(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA.AsInteger, vBarras);
       end;
 //     DMEtiqueta.fdqryLISTA_ETIQUETA.Next;
 //   end;
       UClassRecepcaoCompra.AtualizarStatusImpressao(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_RECEPCAO_COMPRA.AsInteger);
  finally
     FecharQueryEtiquetaGondola;
  end;
end;

procedure AtualizarStatusImpressao(pID: Integer);
var
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasRecepcaoCompraItens.fdtrnsETIQUETASRECEPCAOCOMPRAITENS;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEPCAO_COMPRA_ITEM set RCOI_IMPRESSAO = :RCOI_IMPRESSAO                     ');
    Query.SQL.Add(' where (RCOI_EMPRESA = :RCOI_EMPRESA) and (RCOI_RECEPCAO_COMPRA = :RCOI_RECEPCAO_COMPRA) ');
    Query.ParamByName('RCOI_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('RCOI_RECEPCAO_COMPRA').AsInteger := pID;
    Query.ParamByName('RCOI_IMPRESSAO').AsString        := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryPedidoCompra(pStatus, pPedido, pFornecedor, pProduto, pTipoData:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA);
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Clear;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(SqlPadrao);
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' where (tb_recepcao_compra.rcom_empresa = :rcom_empresa)');

  if (pStatus <> EmptyStr) then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_status = ' + QuotedStr(pStatus) + ')' );

  if (pPedido <> EmptyStr) then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_id = ' + pPedido + ')' );

  if (pFornecedor <> EmptyStr) then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_fornecedor = ' + pFornecedor + ')' );


   //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'E') then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'N') then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_dt_envio between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'R') then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_dt_recebimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and (tb_recepcao_compra.rcom_id in (select tb_recepcao_compra_item.rcoi_recepcao_compra                                               ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' from tb_recepcao_compra_item                                                                 ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' where                                                                                     ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' (tb_recepcao_compra_item.rcoi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' and                                                                                     ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' (tb_recepcao_compra_item.rcoi_produto = ' + pProduto + ')                                  ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add('                                )                                                                                            ');
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add('     )                                                                                                                       ');
  end;

  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.SQL.Add(' order by tb_recepcao_compra.rcom_id desc');
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.ParamByName('rcom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Open();
end;

function RetornarQtdeRecebidoItem(pPedidoCompra, pSequencia: Integer): Double;
var
  Query: TFDQuery;
  vQtde: Double;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                        ');
    Query.SQL.Add('     coalesce(sum(tb_recepcao_compra_item.rcoi_quantidade), 0) as qtde         ');
    Query.SQL.Add(' from tb_recepcao_compra_item                                                  ');
    Query.SQL.Add('    left outer join tb_recepcao_compra on (tb_recepcao_compra_item.rcoi_empresa = tb_recepcao_compra.rcom_empresa) and (tb_recepcao_compra_item.rcoi_recepcao_compra = tb_recepcao_compra.rcom_id) ');
    Query.SQL.Add(' where                                                                         ');
    Query.SQL.Add('    (                                                                          ');
    Query.SQL.Add('       (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa)                  ');
    Query.SQL.Add('    and                                                                        ');
    Query.SQL.Add('       (tb_recepcao_compra_item.rcoi_pedido_compra = :rcoi_pedido_compra)      ');
    Query.SQL.Add('    and                                                                        ');
    Query.SQL.Add('       (tb_recepcao_compra_item.rcoi_seq_pedido = :rcoi_sequencia)             ');
    Query.SQL.Add('    and                                                                        ');
    Query.SQL.Add('       (tb_recepcao_compra.rcom_status = ''A'')                                ');
    Query.SQL.Add('    )                                                                          ');

    Query.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcoi_pedido_compra').AsInteger := pPedidoCompra;
    Query.ParamByName('rcoi_sequencia').AsInteger := pSequencia;
    Query.Open;
    vQtde := Query.FieldByName('qtde').AsFloat;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vQtde;
end;

procedure AtualizarPedidoCompra(Acao: string = '');
var
  vAberturaCompra, vAberturaItem: TParametro;
begin
  // Percorre Itens para atualizar pedido compra
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.DisableControls;
  try
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.First;
    while not(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Eof) do
    begin
      // se item não tiver pedido compra
      if not(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger > 0) then
      begin
        DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Next;
        Continue;
      end;

      vAberturaCompra.pInteger01 := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger;
      UClassPedidoCompra.IniciarCadastro('A', vAberturaCompra);
      try
        vAberturaItem.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
        vAberturaItem.pInteger02 := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger;
        UClassPedidoCompra.IniciarCadastroItem('A', vAberturaItem);

        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat           := UClassRecepcaoCompra.RetornarQtdeRecebidoItem(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                                                                                                       DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger);

        if (Acao = 'C') then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DT_RECEBIMENTO.Clear
        else
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DT_RECEBIMENTO.AsDateTime       := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO.AsDateTime;        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FINALIZA_RECEB_PARCIAL.AsString := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_FINALIZA_RECEB_PARCIAL.AsString;

        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_OBS_RECEB_PARCIAL.AsString      := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_OBS_RECEB_PARCIAL.AsString;
      finally
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.State in [dsEdit]) then
          UClassPedidoCompra.FinalizarCadastroItem('CON', 'A');

        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
        UClassPedidoCompra.FinalizarCadastro('CON', 'R');
      end;
      DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.EnableControls;
  end;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRecepcaoCompra.fdtrnsRecepcaoCompra.StartTransaction;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassRecepcaoCompra.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_RECEPCAO_COMPRA');
    pAbertura.pInteger01 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    // 4 - Preecher os campos chave
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_STATUS.AsString := 'A';
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_LANCAMENTO.AsDateTime := getNow;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_EMISSAO.AsDateTime := getDate;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO.AsDateTime := getDate;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR.AsCurrency := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR_IPI.AsCurrency := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR_ST.AsCurrency := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;

    if (pAbertura.pInteger02 > 0) then
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_NOTA_FISCAL.AsInteger := pAbertura.pInteger02;

    // 5 - Aplicar um commit não cíclico
    if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.State in [dsEdit, dsInsert]) then
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Post;
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.CommitRetaining;

    UClassRecepcaoCompra.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Edit;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoCompra.AbrirQuery(pAbertura);

    // 2 - Colocar o dataset em modo de edição
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.SQL.Text;
    QryAnterior.ParamByName('rcom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('rcom_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoCompra.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString;
    vDesc := 'RECEPCAO COMPRA: ' + DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais
      UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);

      UClassRecepcaoCompra.AtualizarPedidoCompra();
      // Movimenta Estoque
      UClassRecepcaoCompra.MovimentarEstoque(Acao);

      // Lançamento dos custos
      if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Active) or not(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
      begin
        UClassRecepcaoCompra.IncluirCustoProdutos();
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      end;

      // Alterar Preço de Custo e Venda dos produtos
      if (Acao = 'I') or (Acao = 'R') then
        UClassRecepcaoCompra.AtualizarCustoProdutos();

      // Enviar produtos pra Gôndola
      UClassRecepcaoCompra.EnviarProdutosGondola();

      // Desmarcar Gôndola
      UClassRecepcaoCompra.DesmarcarGondola();

      // Desmarcar custos
      UClassRecepcaoCompra.MarcarDesmarcarCustos('N');

    end
    else
    if (Acao = 'C') then
    begin
      // Movimenta Estoque
      UClassRecepcaoCompra.MovimentarEstoque(Acao);
      //Exluir Custos dos Produtos.
      UClassProduto.ExcluirProdutoCusto('REC.COMPRA', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
      // Excluir Pagamentos
      UClassRecepcaoCompra.ExcluirFinanceiro();

      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Edit;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_STATUS.AsString := 'C';
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.post;
      UClassRecepcaoCompra.AtualizarPedidoCompra(Acao);
    end
    else
    if (Acao = 'E') then
    begin
      // Movimenta Estoque
      UClassRecepcaoCompra.MovimentarEstoque(Acao);

      //Exluir Custos dos Produtos.
      UClassProduto.ExcluirProdutoCusto('REC.COMPRA', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
      // Excluir Pagamentos
      UClassRecepcaoCompra.ExcluirFinanceiro();
      // Excluir Itens
      UClassRecepcaoCompra.ExcluirRecepcaoCompraItem(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger);

      UClassRecepcaoCompra.AtualizarPedidoCompra();

      // Excluir Pedido Compra
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA;
      UClassAuditoria.AuditarQuery('TB_RECEPCAO_COMPRA', 'RECEPCAO COMPRA', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMRecepcaoCompra.fdtrnsRecepcaoCompra, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.State in [dsEdit, dsInsert]) then
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Post;
    // Comitar e fechar Transação
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Active)) then
        Exit;
      // Movimenta Estoque
      UClassRecepcaoCompra.MovimentarEstoque(Acao);
      //Exluir Custos dos Produtos.
      UClassProduto.ExcluirProdutoCusto('REC.COMPRA', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
      // Excluir Pagamentos
      UClassRecepcaoCompra.ExcluirFinanceiro();
      // Excluir Itens
      UClassRecepcaoCompra.ExcluirRecepcaoCompraItem(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger);

      // Excluir Demonstrativo
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Delete;
      if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
        DMRecepcaoCompra.fdtrnsRecepcaoCompra.Commit;
    end
    else
    begin
      if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.State in [dsEdit]) then
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Cancel;
      if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
        DMRecepcaoCompra.fdtrnsRecepcaoCompra.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassRecepcaoCompra.FecharQueryListaItens;
  UClassRecepcaoCompra.FecharListaPagamentos;
  UClassRecepcaoCompra.FecharQueryListaCusto;

  // Fechar Query Manutenção
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Close;
  // Fechar Query Lookup
  UClassRecepcaoCompra.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassRecepcaoCompra.AbrirQueryLookups();

  // Abrir Query Lista Itens
  UClassRecepcaoCompra.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Recebimentos
  UClassRecepcaoCompra.AbrirQueryListaPagamentos(pAbertura);

  // Abrir Query Lista Custos
  UClassRecepcaoCompra.AbrirQueryListaCusto(pAbertura.pInteger01);

  // Abrir Query para manutenção da Nota Fiscal
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Close;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.ParamByName('rcom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.ParamByName('rcom_id').AsInteger := pAbertura.pInteger01;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.Open;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
  UClassUnidadeMedida.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassFornecedor.FecharQueryPesquisa;
  UClassUnidadeMedida.FecharQueryPesquisa;
end;

procedure CalcularValorRecepcaoCompra(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Pedido
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA.OnCalcFields(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA);
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_SUB_TOTAL.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_SUB_TOTAL.AsCurrency;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_VALOR_TOTAL.AsCurrency;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR_IPI.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_VALOR_IPI.AsCurrency;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR_ST.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_VALOR_ST.AsCurrency;
    // Custo Total
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_TOTAL_CUSTO.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_TOTAL_CUSTO.AsCurrency;
    // Custo total recebido
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_TOTAL_CUSTO_RECEBIDO.AsCurrency := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_TOTAL_CUSTO_RECEBIDO.AsCurrency
                                                                               + DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_CUSTO_ADICIONAL.AsCurrency;

  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
begin
  // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('REC.COMPRA', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger, 0, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
  end;
  if (pAcao = 'E') then
    Exit;
  // Percorre Itens para lançar movimentação
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.DisableControls;
  try
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.First;
    while not(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Eof) do
    begin
      if (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsCurrency > 0) then
      begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'REC.COMPRA';
          objProdutoMov.PrdmOrigemNumero     := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
          objProdutoMov.PrdmOrigemItem       := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsCurrency;
          objProdutoMov.PrdmCustoUN          := (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency / DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsCurrency);
          objProdutoMov.PrdmCusto            := (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency);

          objProdutoMov.PrdmFornecedor       := (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger);
          objProdutoMov.PrdmLote             := (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_LOTE.AsString);

          objProdutoMov.PrdmDtLancamento     := getNow();
          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'R') or (pAcao = 'N') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO.AsDateTime;
            objProdutoMov.PrdmTipo           := 'ENT';
            objProdutoMov.PrdmHistorico      := 'ENTRADA REF A RECEPCAO DE COMPRA: '+ DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            objProdutoMov.PrdmDtMovimento      := getDate;
            objProdutoMov.PrdmTipo             := 'SAI';
            objProdutoMov.PrdmHistorico        := 'SAÍDA REF AO CANCELAMENTO DA RECEPCAO DE COMPRA: '+ DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString;
          end;

          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
        finally
          FreeAndNil(objProdutoMov);
        end;
      end;
      DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.EnableControls;
  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Close;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.ParamByName('rcoi_recepcao_compra').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
   DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Close;
end;

procedure ReimprimirEitquetas(pGondola : TGondolaConf; pImpressora: string);
var
   i: Integer;
   Contador : Integer;
   vBarras  : string;
begin
   vModeloImpressora := pImpressora;
   Contador := DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SEQUENCIA.AsInteger;
   vBarras := UClassRecepcaoCompra.MontarEtiqueta(pGondola, Contador);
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
  with DMEtiquetasRecepcaoCompraItens.ACBrETQ do
  begin
    try
       ContadorExibir := FormatFloat('000', pContador);
       ContadorBarras := FormatFloat('0000', pContador);
       Contagem := 'SEQ: ' + ContadorExibir + '/' + FormatFloat('000', DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_QUANTIDADE.AsInteger);
       Costureiro := 'COSTUREIRO: ' + DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_DESCRICAO.AsString;
       Tamanho := Length(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_DESCRICAO.AsString);
       if Tamanho >= 34 then
       begin
          NomeLimitado :=  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_LOTE.AsString, 1, 34),' ',34);
       end
       else
       begin
          NomeLimitado :=  DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_LOTE.AsString;
       end;
       // caso a impressora S4M não imprima até o fim da etiqueta, ou seja, o tamanho da linha chegue até no meio ou um pouco mais somente, vá no menu do display dela e altera o parâmetro "Print Width".
//       SeqLimitado := formatfloat('#0.00', DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAETIQ_PONTOS.AsCurrency);
//       NomeProduto := NomeLimitado + ' - ' + SeqLimitado;
//       NrControle := 'CONTROLE: ' + FormatFloat('000000', DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger);
//       // vou montar o código de barras para fugir do digito verificador desta forma:
//       // 7 digitos para o ID (não sei o motivo mas o leitor começa a ler do 2º digito para frente na etiqueta.
//       // 4 digitos para o Sequencial (o que me interessa para poder controlar qual etiquta já foi lida
//       // 2 digitos finais zerados só para ficar com o dígito.
//       CodigoBarras := FormatFloat('0000000', DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger) + ContadorBarras + '00';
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

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString;
    vDescPedido := 'Item: ' + DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsString + ' - ' + DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais
      if (Acao <> 'V') then
        UClassRecepcaoCompra.CalcularValorRecepcaoCompraItem();

      if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Post;

      if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
        DMRecepcaoCompra.fdtrnsRecepcaoCompra.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM;
      UClassAuditoria.AuditarQuery('TB_RECEPCAO_COMPRA', 'RECEPCAO COMPRA ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMRecepcaoCompra.fdtrnsRecepcaoCompra, TGlobal.GetInstance.UsuId);
    end;
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Cancel;
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.Rollback;
  end;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_RECEPCAO_COMPRA.AsInteger := pAbertura.pInteger01;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger := UClassRecepcaoCompra.SequencialRecepcaoCompraItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsCurrency  := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO.AsCurrency  := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsFloat := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI.AsFloat := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_ST.AsFloat := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsFloat := 0;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsFloat    := 0;

    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FINALIZA_RECEB_PARCIAL.AsString := 'N';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('rcoi_recepcao_compra').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('rcoi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Close;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.ParamByName('rcoi_recepcao_compra').AsInteger := pAbertura.pInteger01;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.ParamByName('rcoi_sequencia').AsInteger := pAbertura.pInteger02;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM.Open;
end;

function SequencialRecepcaoCompraItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_recepcao_compra_item.rcoi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_recepcao_compra_item                                                   ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_recepcao_compra_item.rcoi_empresa = :rcoi_empresa) and                   ');
    Query.SQL.Add('  (tb_recepcao_compra_item.rcoi_recepcao_compra = :rcoi_recepcao_compra)       ');
    Query.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcoi_recepcao_compra').AsInteger := pNotaFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirRecepcaoCompraItem(pPedidoCompra: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_recepcao_compra_item            ');
    Query.SQL.Add(' where (rcoi_empresa = :rcoi_empresa) and     ');
    Query.SQL.Add('      (rcoi_recepcao_compra = :rcoi_recepcao_compra)  ');
    Query.ParamByName('rcoi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcoi_recepcao_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorUnitario();
begin
  // Calcular Valor unitario
  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat > 0) then
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency := TGlobal.GetInstance.Arredondar((DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsFloat
                                                                                                             - DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_ST.AsFloat
                                                                                                             - DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI.AsFloat)
                                                                                                             / DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat, 4);
end;

procedure CalcularValorRecepcaoCompraItem();
begin
  // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat *
                                                                                                            DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsFloat), 2);

  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SUB_TOTAL.AsFloat +
                                                                                                              DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_ST.AsFloat +
                                                                                                              DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI.AsFloat), 2);

  // Se fator de conversão for Multiplicar
  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO.AsString = 'M') then
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsFloat := (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat
                                                                                * DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO.AsFloat)
  else // Se for Dividir
  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO.AsString = 'D') then
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsFloat := (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat
                                                                                / DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO.AsFloat)
  else
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_ESTOQUE.AsFloat := (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat);
end;

// Importar Pedido Compra
function RetornaQueryPesquisa : TFDQuery;
begin
  DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRA.Close;
  DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRA;
end;

procedure ImportarPedidoCompra(pPedidoCompra: Integer);
var
  vAberturaItem: TParametro;
begin
  DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Close;
  DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
  DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Open();
  try
    if not(DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
      raise Exception.Create('Pedido de compra: ' + IntToStr(pPedidoCompra) + ' não possui itens a ser importados.');

    DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.First;
    while not(DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
      UClassRecepcaoCompra.IniciarCadastroItem('I', vAberturaItem);
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO.AsString := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat := (DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat - DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat);
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_TIPO_PRODUTO.AsString := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_CAIXA_MASTER.AsFloat := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsFloat;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO.AsString := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO.AsFloat := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_UNIDADE.AsString := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString;
      DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_IPI.AsCurrency := DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency;

      UClassRecepcaoCompra.FinalizarCadastroItem('CON', 'I');

      DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Close;
    UClassRecepcaoCompra.CalcularValorRecepcaoCompra('A');
  end;
end;

// Pagamentos
procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
begin
  DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.Close;
  DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.ParamByName('pag_id_origem').AsInteger := pAberturaItem.pInteger01;
  DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.Open();
end;

procedure FecharListaPagamentos();
begin
   DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.Close;
end;

procedure ExcluirFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
      UClassPagamento.ExcluirPagamentosGerados('REC.COMPRA',
                                                   DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger,
                                                   DMRecepcaoCompra.fdtrnsRecepcaoCompra);

  except
    on E: Exception do
    begin
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

// Lançar Custo
procedure AbrirQueryListaCusto(pPedidoCompra: integer);
begin
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'REC.COMPRA';
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pPedidoCompra;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Open();
end;

procedure FecharQueryListaCusto();
begin
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
end;

procedure AbrirQueryCusto(pAbertura: TParametro);
begin
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Close;
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_sequencia').AsInteger := pAbertura.pInteger02;
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Open();
end;

procedure IncluirCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
begin
  UClassRecepcaoCompra.ExcluirCustoProduto(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger);
  // Percorre Itens para lançar movimentação
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.DisableControls;
  try
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.First;
    while not(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Eof) do
    begin
      if (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsCurrency > 0) then
      begin
        // Incluir Produto Custo
        objProdutCusto := TProdutoCusto.Create;
        try
          objProdutCusto.PrdcProduto          := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger;
          objProdutCusto.PrdcDtMovimento      := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_DT_RECEBIMENTO.AsDateTime;
          objProdutCusto.PrdcFornecedor       := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger;
          objProdutCusto.PrdcPrecoCusto       := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency;
          objProdutCusto.PrdcCustoAdicional   := 0;
          objProdutCusto.PrdcPrecoNota        := TGlobal.GetInstance.Arredondar(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency / DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsCurrency, 4);
          objProdutCusto.PrdcLucro            := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcPrecoVenda       := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcOrigem           := 'REC.COMPRA';
          objProdutCusto.PrdcOrigemID         := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
          objProdutCusto.PrdcOrigemItem       := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger;
          // Valores novos
          objProdutCusto.PrdcAlterarVenda     := 'N';
          objProdutCusto.PrdcSelecionado      := 'N';
          objProdutCusto.PrdcGondola          := 'N';
          objProdutCusto.PrdcPrecoVendaNovo   := objProdutCusto.PrdcPrecoCustoNovo + (objProdutCusto.PrdcPrecoCustoNovo * objProdutCusto.PrdcLucroNovo /100);
          objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency / DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsCurrency, 4);
          objProdutCusto.PrdcPrecoCustoLiq    := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency;
          objProdutCusto.PrdcPrecoVendaSug    := objProdutCusto.PrdcPrecoCustoNovo + (objProdutCusto.PrdcPrecoCustoNovo * objProdutCusto.PrdcLucroNovo /100);
          // Incluir Movimentação para o Recebimento
          UClassProduto.IncluirProdutoCusto(objProdutCusto, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
        finally
          FreeAndNil(objProdutCusto);
        end;
      end;
      DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.EnableControls;
  end;
end;

procedure ExcluirCustoProduto(pPedidoCompra: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                              ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                    ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                  ');
    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString     := 'REC.COMPRA';
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pPedidoCompra;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);
begin
  vAcaoManutencao := Acao;
  // 1 - Abrir o dataset
  UClassRecepcaoCompra.AbrirQueryCusto(pAbertura);
  if (Acao = 'A') then
    DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Edit;
end;

procedure FinalizarCadastroCusto(Botao, Acao: string);
var
  mensagem: string;
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
        DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Post;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
      DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Cancel;
  end;
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTO.Close;
end;


procedure CalcularPrecoVendaProduto();
var
  vCustoTotal: Currency;
begin
  // Custo total = Custo Adicional
  vCustoTotal := DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
  // Preço de venda = Custo total + Lucro(%)
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency := vCustoTotal + (vCustoTotal * DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency / 100);
end;

procedure CalcularLucroProduto();
var
  vCustoTotal: Currency;
begin
  // Custo total = Custo  Custo Adicional
  vCustoTotal := DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
  // Preço de venda = Custo total + Lucro(%)
  DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency := ((DMRecepcaoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency
                                                                     - vCustoTotal) / vCustoTotal * 100);
end;

procedure CalcularCustoAdicional(pValor: Currency);
var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDiferencaCusto: Currency; //Vai receber a diferença entre o desconto solicitado e o que o sistema calculou
  QueryCalcular: TFDQuery;
begin
  // Encontrar porcentagem equivalente ao valor de desconto informado
  // pValor       esta para  PorcentagemDescnonto  assim como
  // TotalPedido  esta para  100%
  vPorcentagem := ((pValor * 100) / (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR.AsCurrency));

  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add(' update tb_produto_custo set                                                                                                                                                                                   ');
    QueryCalcular.SQL.Add('   tb_produto_custo.prdc_preco_custo_novo = (tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc)),                                                                                   ');
    QueryCalcular.SQL.Add('   tb_produto_custo.prdc_preco_venda_sug = ((tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc) + tb_produto_custo.prdc_custo_adicional) +                                          ');
    QueryCalcular.SQL.Add('                                           ((tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc) + tb_produto_custo.prdc_custo_adicional) * tb_produto_custo.prdc_lucro_novo / 100)) ');
    QueryCalcular.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                                                                                                                                                                      ');
    QueryCalcular.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                                                                                                                                                                        ');
    QueryCalcular.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                                                                                                                                                                      ');


    QueryCalcular.ParamByName('Perc').AsCurrency := (vPorcentagem / 100);
    QueryCalcular.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PRDC_ORIGEM').AsString := 'REC.COMPRA';
    QueryCalcular.ParamByName('PRDC_ORIGEM_ID').AsInteger := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;

  // Calcular Total Pedido
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassPedidoCompra.CalcularValorPedidoCompra('A');

  vValorDiferencaCusto := 0;
  // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
  vValorDiferencaCusto := (pValor - DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_CUSTO_ADICIONAL.AsCurrency);

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaCusto <> 0) then
  begin
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
    // Custo
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_CUSTO_ADICIONAL.AsCurrency := pValor;
    UClassPedidoCompra.CalcularValorPedidoCompra('A');
  end;
end;

procedure MarcarDesmarcarCustos(pSelecionar: string);
var
  vRegistro: TBookmark;
begin
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
      if not(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0)then
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := pSelecionar;
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

procedure AtualizarCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
begin
  // Percorre Itens para lançar movimentação
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcProduto          := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
        objProdutCusto.PrdcCustoAdicional   := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
        objProdutCusto.PrdcPrecoCustoNovo   := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency;
        objProdutCusto.PrdcPrecoCustoLiq    := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency;
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
        // Se Produto Custo permite alterar PRECO DE VENDA NOVO = PRECO DE VENDA SUGERIDO
        if (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') then
        begin
          DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
          DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
          DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
          DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;

          objProdutCusto.PrdcPrecoVendaNovo   := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency;
        end
        else
        begin
          objProdutCusto.PrdcPrecoVendaNovo   := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := ((objProdutCusto.PrdcPrecoVendaNovo
                                                   - (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional))
                                                   / (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional) * 100);
          if (objProdutCusto.PrdcLucroNovo < 0) then
            objProdutCusto.PrdcLucroNovo := 0;
        end;
        UClassProduto.AtualizarCustoVenda(objProdutCusto, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
      finally
        FreeAndNil(objProdutCusto);
      end;
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.CommitRetaining;
  end;
end;

procedure EnviarProdutosGondola();
var
  objProdutCusto: TProdutoCusto;
begin
  // Percorre Itens para lançar movimentação
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Mandar Produto para a gondola
      if (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA.AsString = 'S') then
      begin
        UClassProduto.EnviarProdutoGondola(DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger);
      end;
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMRecepcaoCompra.fdtrnsRecepcaoCompra.Active) then
      DMRecepcaoCompra.fdtrnsRecepcaoCompra.CommitRetaining;
  end;
end;

procedure DesmarcarGondola();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMRecepcaoCompra.fdtrnsRecepcaoCompra;
  try
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO_CUSTO set                  ');
    Query.SQL.Add('     PRDC_GONDOLA = ''N''                     ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and     ');
    Query.SQL.Add('       (PRDC_ORIGEM = ''REC.COMPRA'') and         ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)     ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

end.
