unit UClassGondola;

interface

uses Winapi.ShellAPI, UDMGondola, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, ACBrETQ, ACBrDevice, System.IniFiles, Forms, ACBrETQClass, Winapi.Windows, WinSpool;

type

  TGondola = Class
  Protected
    FGdlProduto      : Integer;
    FGdlValor        : Currency;
    FGdlUN           : String;
    FGdlCodigoBarras : String;
    FGdlQuantidade  : Integer;
    FGdlUsuario     : Integer;
    FGdlSelecionado : string;
    FGdlDescricao   : string;
    FGdlPrecoVenda  : Currency;
    FGdlVariacao    : Integer;
    FGdlPedidoVenda : Integer;
    FGdlNotaFiscal  : Integer;

  Published
    property GdlProduto     :   Integer   read FGdlProduto      write FGdlProduto        ;
    property GdlValor       :   Currency  read FGdlValor        write FGdlValor        ;
    property GdlUN          :   string    read FGdlUN           write FGdlUN        ;
    property GdlCodigoBarras:   string    read FGdlCodigoBarras write FGdlCodigoBarras        ;
    property GdlQuantidade  :   Integer   read FGdlQuantidade   write FGdlQuantidade     ;
    property GdlUsuario     :   Integer   read FGdlUsuario      write FGdlUsuario        ;
    property GdlSelecionado :   string    read FGdlSelecionado  write FGdlSelecionado    ;
    property GdlDescricao   :   string    read FGdlDescricao    write FGdlDescricao      ;
    property GdlPrecoVenda  :   Currency  read FGdlPrecoVenda   write FGdlPrecoVenda;
    property GdlVariacao    :   Integer   read FGdlVariacao     write FGdlVariacao;
    property GdlPedidoVenda :   Integer   read FGdlPedidoVenda  write FGdlPedidoVenda;
    property GdlNotaFiscal  :   Integer   read FGdlNotaFiscal   write FGdlNotaFiscal;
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
//    Copias           : Integer;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  procedure ExcluirProdutosGondolaSelecionados();
  procedure IncluirGondola(pGondola: TGondola);

  // Acbr Gondola
  procedure AtivarACBrETQ(pGondola: TGondolaConf);

  procedure ConfigurarGondola(pGondola: TGondolaConf);
  function RetornarConfGondola(): TGondolaConf;

  procedure IncluirProdutoGondola(pGondola: TGondola; pTransacao: TFDTransaction);

  procedure AlterarSelecao(pOpcao: string);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassProduto;

procedure AbrirQueryLista;
begin
  DMGondola.fdqryLISTA_GONDOLA.Close;
  DMGondola.fdqryLISTA_GONDOLA.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryLISTA_GONDOLA.Open();
end;

procedure FecharQueryLista;
begin
  DMGondola.fdqryLISTA_GONDOLA.Close;
  if (DMGondola.fdtrnsGondola.Active) then
    DMGondola.fdtrnsGondola.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMGondola.fdqryLISTA_GONDOLA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMGondola.fdqryLISTA_GONDOLA);
  DMGondola.fdqryLISTA_GONDOLA.SQL.Clear;
  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(SqlPadrao);
  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' where ( tb_gondola.gdl_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMGondola.fdqryLISTA_GONDOLA.SQL.Add(' order by tb_produto.prd_descricao');
  DMGondola.fdqryLISTA_GONDOLA.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMGondola.fdtrnsGondola.StartTransaction;
  DMGondola.fdqryTB_GONDOLA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMGondola.fdqryTB_GONDOLA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMGondola.fdqryTB_GONDOLAGDL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMGondola.fdqryTB_GONDOLAGDL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GONDOLA');
    DMGondola.fdqryTB_GONDOLAGDL_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMGondola.fdqryTB_GONDOLAGDL_QUANTIDADE.AsInteger := 1;
    DMGondola.fdqryTB_GONDOLAGDL_SELECIONADO.AsString := 'S';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMGondola.fdtrnsGondola;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMGondola.fdqryTB_GONDOLA.SQL.Text;
    QryAnterior.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('gdl_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMGondola.fdqryTB_GONDOLA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMGondola.fdqryTB_GONDOLA.Close;
  DMGondola.fdqryTB_GONDOLA.ParamByName('gdl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGondola.fdqryTB_GONDOLA.ParamByName('gdl_id').AsInteger := pAbertura.pInteger01;
  DMGondola.fdqryTB_GONDOLA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGraID, vGraDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGraID := DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMGondola.fdqryTB_GONDOLA.State in [dsEdit, dsInsert]) then
        DMGondola.fdqryTB_GONDOLA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMGondola.fdqryTB_GONDOLA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMGondola.fdqryTB_GONDOLA;
      UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', vGraID, vGraDesc, Acao, getNow, QryAnterior, QryNovo, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
    end;
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMGondola.fdqryTB_GONDOLA.State in [dsEdit]) then
      DMGondola.fdqryTB_GONDOLA.Cancel;
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.Rollback;
  end;
  DMGondola.fdqryTB_GONDOLA.Close;
end;

procedure ExcluirProdutosGondolaSelecionados();
var
  Query: TFDQuery;
begin
  DMGondola.fdqryLISTA_GONDOLA.First;
  while not(DMGondola.fdqryLISTA_GONDOLA.Eof) do
  begin
    if (DMGondola.fdqryLISTA_GONDOLAGDL_SELECIONADO.AsString = 'S') then
    begin
      UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', DMGondola.fdqryLISTA_GONDOLAGDL_PRODUTO.AsString, DMGondola.fdqryLISTA_GONDOLAPRD_DESCRICAO.AsString, 'E', getNow, QryAnterior, QryNovo, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
      DMGondola.fdqryLISTA_GONDOLA.Delete;
    end
    else
      DMGondola.fdqryLISTA_GONDOLA.Next;
  end;
  if (DMGondola.fdtrnsGondola.Active) then
    DMGondola.fdtrnsGondola.CommitRetaining;

  DMGondola.fdqryLISTA_GONDOLA.Refresh;
end;

procedure IncluirGondola(pGondola: TGondola);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGondola.fdtrnsGondola;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_GONDOLA (GDL_EMPRESA,      ');
    Query.SQL.Add('                                    GDL_ID,           ');
    Query.SQL.Add('                                    GDL_PRODUTO,      ');
    Query.SQL.Add('                                    GDL_VALOR,        ');
    Query.SQL.Add('                                    GDL_UN,           ');
    Query.SQL.Add('                                    GDL_CODIGO_BARRAS,');
    Query.SQL.Add('                                    GDL_QUANTIDADE,   ');
    Query.SQL.Add('                                    GDL_SELECIONADO,  ');
    Query.SQL.Add('                                    GDL_USUARIO,      ');
    Query.SQL.Add('                                    GDL_DESCRICAO)    ');
    Query.SQL.Add('                           values (:GDL_EMPRESA,      ');
    Query.SQL.Add('                                   :GDL_ID,           ');
    Query.SQL.Add('                                   :GDL_PRODUTO,      ');
    Query.SQL.Add('                                   :GDL_VALOR,        ');
    Query.SQL.Add('                                   :GDL_UN,           ');
    Query.SQL.Add('                                   :GDL_CODIGO_BARRAS,');
    Query.SQL.Add('                                   :GDL_QUANTIDADE,   ');
    Query.SQL.Add('                                   :GDL_SELECIONADO,  ');
    Query.SQL.Add('                                   :GDL_USUARIO,      ');
    Query.SQL.Add('                                   :GDL_DESCRICAO)    ');
    Query.SQL.Add('  matching (GDL_EMPRESA, GDL_PRODUTO, GDL_UN)         ');

    Query.ParamByName('gdl_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('gdl_id').AsInteger           := TGlobal.GetInstance.proximoID('TB_GONDOLA');
    Query.ParamByName('gdl_produto').AsInteger      := pGondola.GdlProduto;
    Query.ParamByName('gdl_valor').AsCurrency       := pGondola.GdlValor;
    Query.ParamByName('gdl_un').AsString            := pGondola.GdlUN;
    Query.ParamByName('gdl_codigo_barras').AsString := pGondola.GdlCodigoBarras;
    Query.ParamByName('gdl_quantidade').AsInteger   := pGondola.GdlQuantidade;
    Query.ParamByName('gdl_selecionado').AsString   := pGondola.GdlSelecionado;
    Query.ParamByName('gdl_usuario').AsInteger      := pGondola.GdlUsuario;
    Query.ParamByName('gdl_descricao').AsString     := pGondola.GdlDescricao;
    Query.ExecSQL;
    Query.Close;

    UClassAuditoria.AuditarQuery('TB_GONDOLA', 'GONDOLA DE PRODUTOS', IntToStr(pGondola.GdlProduto), pGondola.GdlDescricao, 'I', getNow, nil, nil, DMGondola.fdtrnsGondola, TGlobal.GetInstance.UsuId);
    if (DMGondola.fdtrnsGondola.Active) then
      DMGondola.fdtrnsGondola.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtivarACBrETQ(pGondola: TGondolaConf);    // Argox
begin
  with DMGondola.ACBrETQ do
  begin
     DPI           := TACBrETQDPI(pGondola.DPI);
     Modelo        := TACBrETQModelo(pGondola.Modelo);
     Porta         := pGondola.Porta;
     LimparMemoria := pGondola.LimparMemoria;
     Avanco        := pGondola.Avanco;
     Ativar;
  end;
end;

procedure IncluirProdutoGondola(pGondola: TGondola; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_GONDOLA (GDL_ID,             ');
    Query.SQL.Add('                         GDL_PRODUTO,        ');
    Query.SQL.Add('                         GDL_EMPRESA,        ');
    Query.SQL.Add('                         GDL_QUANTIDADE,     ');
    Query.SQL.Add('                         GDL_DESCRICAO,      ');
    Query.SQL.Add('                         GDL_UN,             ');
    Query.SQL.Add('                         GDL_SELECIONADO,    ');
    Query.SQL.Add('                         GDL_VARIACAO,       ');
    Query.SQL.Add('                         GDL_PRECO_VENDA,    ');
    Query.SQL.Add('                         GDL_PEDIDO_VENDA,   ');
    Query.SQL.Add('                         GDL_NOTA_FISCAL,    ');
    Query.SQL.Add('                         GDL_USUARIO)        ');
    Query.SQL.Add('                values (:GDL_ID,             ');
    Query.SQL.Add('                        :GDL_PRODUTO,        ');
    Query.SQL.Add('                        :GDL_EMPRESA,        ');
    Query.SQL.Add('                        :GDL_QUANTIDADE,     ');
    Query.SQL.Add('                        :GDL_DESCRICAO,      ');
    Query.SQL.Add('                        :GDL_UN,             ');
    Query.SQL.Add('                        :GDL_SELECIONADO,    ');
    Query.SQL.Add('                        :GDL_VARIACAO,       ');
    Query.SQL.Add('                        :GDL_PRECO_VENDA,    ');
    Query.SQL.Add('                        :GDL_PEDIDO_VENDA,   ');
    Query.SQL.Add('                        :GDL_NOTA_FISCAL,    ');
    Query.SQL.Add('                        :GDL_USUARIO)        ');

    Query.ParamByName('GDL_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('GDL_PRODUTO').AsInteger      := pGondola.GdlProduto;
    Query.ParamByName('GDL_ID').AsInteger           := TGlobal.GetInstance.proximoID('TB_GONDOLA', false);
    Query.ParamByName('GDL_QUANTIDADE').AsFloat     := pGondola.GdlQuantidade;
    Query.ParamByName('GDL_DESCRICAO').AsString     := pGondola.GdlDescricao;
    Query.ParamByName('GDL_UN').AsString            := pGondola.GdlUN;
    Query.ParamByName('GDL_SELECIONADO').AsString   := 'S';
    Query.ParamByName('GDL_USUARIO').AsInteger      := TGlobal.GetInstance.UsuId;
    Query.ParamByName('GDL_VARIACAO').AsInteger     := pGondola.GdlVariacao;
    Query.ParamByName('GDL_PRECO_VENDA').AsCurrency := pGondola.GdlPrecoVenda;
    Query.ParamByName('GDL_PEDIDO_VENDA').AsInteger     := pGondola.GdlPedidoVenda;
    Query.ParamByName('GDL_NOTA_FISCAL').AsInteger     := pGondola.GdlNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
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
      ArquivoINI.WriteString('GONDOLA', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA', 'TipoEtiqueta', pGondola.TipoEtiqueta);
//      ArquivoINI.WriteString('GONDOLA', 'Copias', IntToStr(pGondola.Copias));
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
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA', 'TipoEtiqueta', 0);
    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;

procedure AlterarSelecao(pOpcao: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGondola.fdtrnsGondola;

    Query.SQL.Text :=
      'update TB_GONDOLA ' +
      'set GDL_SELECIONADO = :OPCAO ' +
      'where GDL_EMPRESA = :EMP ';

    Query.ParamByName('EMP').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OPCAO').AsString := pOpcao;

    if not DMGondola.fdtrnsGondola.Active then
      DMGondola.fdtrnsGondola.StartTransaction;

    try
      Query.ExecSQL;
      DMGondola.fdtrnsGondola.Commit;
    except
      DMGondola.fdtrnsGondola.Rollback;
      raise;
    end;

  finally
    Query.Free;
  end;
end;


end.
