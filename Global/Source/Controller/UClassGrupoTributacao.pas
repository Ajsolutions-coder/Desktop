unit UClassGrupoTributacao;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassMsgFiscal;

type
  TGrupoTrib = Class
  Protected
    FTrbId: Integer;
    FTrbDescricao: string;
    FTrbNcm: string;
    FTrbPisCstSai       : string;
    FTrbPisAliqSai      : Currency;
    FTrbPisNat          : string;
    FTrbPisCstEnt       : string;
    FTrbPisAliqEnt      : Currency;
    FTrbCofinsCstSai    : string;
    FTrbCofinsAliqSai   : Currency;
    FTrbCofinsNat       : string;
    FTrbCofinsCstEnt    : string;
    FTrbCofinsAliqEnt   : Currency;
    FTrbIpiCstEnt       : string;
    FTrbIpiAliqEnt      : Currency;
    FTrbIpiCstSai       : string;
    FTrbIpiAliqSai      : Currency;
    FTrbIpiEnq          : string;

  Published
    property TrbId : integer read FTrbId write FTrbId;
    property TrbDescricao : string read FTrbDescricao write FTrbDescricao;
    property TrbNcm : string read FTrbNcm write FTrbNcm;

    property TrbPisCstSai       : string   read FTrbPisCstSai     write FTrbPisCstSai     ;
    property TrbPisAliqSai      : Currency read FTrbPisAliqSai    write FTrbPisAliqSai    ;
    property TrbPisNat          : string   read FTrbPisNat        write FTrbPisNat        ;
    property TrbPisCstEnt       : string   read FTrbPisCstEnt     write FTrbPisCstEnt     ;
    property TrbPisAliqEnt      : Currency read FTrbPisAliqEnt    write FTrbPisAliqEnt    ;
    property TrbCofinsCstSai    : string   read FTrbCofinsCstSai  write FTrbCofinsCstSai  ;
    property TrbCofinsAliqSai   : Currency read FTrbCofinsAliqSai write FTrbCofinsAliqSai ;
    property TrbCofinsNat       : string   read FTrbCofinsNat     write FTrbCofinsNat     ;
    property TrbCofinsCstEnt    : string   read FTrbCofinsCstEnt  write FTrbCofinsCstEnt  ;
    property TrbCofinsAliqEnt   : Currency read FTrbCofinsAliqEnt write FTrbCofinsAliqEnt ;
    property TrbIpiCstEnt       : string   read FTrbIpiCstEnt     write FTrbIpiCstEnt     ;
    property TrbIpiAliqEnt      : Currency read FTrbIpiAliqEnt    write FTrbIpiAliqEnt    ;
    property TrbIpiCstSai       : string   read FTrbIpiCstSai     write FTrbIpiCstSai     ;
    property TrbIpiAliqSai      : Currency read FTrbIpiAliqSai    write FTrbIpiAliqSai    ;
    property TrbIpiEnq          : string   read FTrbIpiEnq        write FTrbIpiEnq        ;

  End;

  TTrbiTributo = Class
  Protected
    FTrbiGrupotributacao   : integer;
    FTrbiEstado           : integer;
    FTrbiNaturezaOperacao : Integer;
    FTrbiIcmsOrigem       : string;
    FTrbiIcmsCst          : string;
    FTrbiIcmsCsosn        : string;
    FTrbiIcmsAliq         : Currency;
    FTrbiIcmsModBc        : integer;
    FTrbiIcmsBCValor      : Currency;
    FTrbiIcmsRedBc        : Currency;
    FTrbiIcmsStMva        : Currency;
    FTrbiIcmsStAliq       : Currency;
    FTrbiIcmsStRedBc      : Currency;
    FTrbiFCPAliq          : Currency;
    FTrbiFCPSTAliq        : Currency;
    FTrbiIcmsStModBc      : integer;
    FTrbiTipoProduto      : string;
    FTrbiRegimeDest       : string;
    FTrbiCfop             : string;
    FTrbiMsg              : TMsgFiscal;
    FTrbiMotDeson         : Integer;
    FTrbiCodBenef         : string;
    FTrbiCodCredPresumido : string;
    FTrbiCredPresumidoAliq : Currency;
    FTrbiDifAliq        : Currency;

    FTrbiICMSMono        : Currency;
    FTrbiICMSMonoReten   : Currency;
    FTrbiICMSRedMono     : Currency;
    FTrbiICMSMonoRet     : Currency;
    FTrbiICMSMotRedMono  : String;
    FTrbiMonoDifAliq     : Currency;

    FTrbiAjusteFiscal    : Integer;
    FTrbiAliqAjuste      : Currency;

  Published
    destructor Destroy; override;
    property TrbiGrupoTributacao  : integer     read  FTrbiGrupoTributacao          write FTrbiGrupoTributacao;
    property TrbiEstado           : integer    read  FTrbiEstado       write FTrbiEstado;
    property TrbiNaturezaOperacao : integer    read  FTrbiNaturezaOperacao       write FTrbiNaturezaOperacao;
    property TrbiIcmsOrigem       : string     read  FTrbiIcmsOrigem   write FTrbiIcmsOrigem;
    property TrbiIcmsCst          : string     read  FTrbiIcmsCst      write FTrbiIcmsCst;
    property TrbiIcmsCsosn        : string     read  FTrbiIcmsCsosn    write FTrbiIcmsCsosn;
    property TrbiIcmsAliq         : Currency   read  FTrbiIcmsAliq     write FTrbiIcmsAliq;
    property TrbiIcmsModBc        : integer     read  FTrbiIcmsModBc    write FTrbiIcmsModBc;
    property TrbiIcmsBCValor      : Currency   read  FTrbiIcmsBCValor     write FTrbiIcmsBCValor;
    property TrbiIcmsRedBc        : Currency   read  FTrbiIcmsRedBc    write FTrbiIcmsRedBc;
    property TrbiIcmsStMva        : Currency   read  FTrbiIcmsStMva    write FTrbiIcmsStMva;
    property TrbiIcmsStAliq       : Currency   read  FTrbiIcmsStAliq   write FTrbiIcmsStAliq;
    property TrbiIcmsStRedBc      : Currency   read  FTrbiIcmsStRedBc  write FTrbiIcmsStRedBc;
    property TrbiFCPAliq          : Currency   read  FTrbiFCPAliq      write FTrbiFCPAliq;
    property TrbiFCPSTAliq        : Currency   read  FTrbiFCPSTAliq    write FTrbiFCPSTAliq;
    property TrbiIcmsStModBc      : integer     read  FTrbiIcmsStModBc  write FTrbiIcmsStModBc;
    property TrbiTipoProduto      : string     read  FTrbiTipoProduto  write FTrbiTipoProduto;
    property TrbiRegimeDest       : string     read  FTrbiRegimeDest   write FTrbiRegimeDest;
    property TrbiCfop             : string     read  FTrbiCfop  write FTrbiCfop;
    property TrbiMsg              : TMsgFiscal read  FTrbiMsg  write FTrbiMsg;
    property TrbiMotDeson         : integer    read  FTrbiMotDeson       write FTrbiMotDeson;
    property TrbiCodBenef         : string     read  FTrbiCodBenef  write FTrbiCodBenef;
    property TrbiCodCredPresumido : string     read  FTrbiCodCredPresumido  write FTrbiCodCredPresumido;
    property TrbiDifAliq          : Currency  read  FTrbiDifAliq      write FTrbiDifAliq;
    property TrbiICMSMono        : Currency  read  FTrbiICMSMono       write FTrbiICMSMono      ;
    property TrbiICMSMonoReten   : Currency  read  FTrbiICMSMonoReten  write FTrbiICMSMonoReten ;
    property TrbiICMSRedMono     : Currency  read  FTrbiICMSRedMono    write FTrbiICMSRedMono   ;
    property TrbiICMSMonoRet     : Currency  read  FTrbiICMSMonoRet    write FTrbiICMSMonoRet   ;
    property TrbiICMSMotRedMono  : String    read  FTrbiICMSMotRedMono write FTrbiICMSMotRedMono;
    property TrbiMonoDifAliq     : Currency  read  FTrbiMonoDifAliq    write FTrbiMonoDifAliq   ;
    property TrbiAjusteFiscal    : Integer   read  FTrbiAjusteFiscal   write FTrbiAjusteFiscal  ;
    property TrbiAliqAjuste      : Currency  read  FTrbiAliqAjuste     write FTrbiAliqAjuste   ;
    property TrbiCredPresumidoAliq      : Currency  read  FTrbiCredPresumidoAliq     write FTrbiCredPresumidoAliq   ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  function RetornarDadosGrupoTrib(pGrupo: Integer): TGrupoTrib;

  // Tributos UF - Inter Estaduais
  procedure AbrirQueryLookup(pAcao: string);
  procedure FecharQueryLookup();
  procedure AbrirQueryListaItem(pGrupoTrib: Integer);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function ProximoSequencial(pGrupo: Integer): Integer;
  procedure IniciarCadastroItem(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  function RetornarDadosTributo(pGrupoTrib, pNatOp: Integer; pUF: string; pOrigem, pTipoProd: string; pRegimeDest: string = 'T'): TTrbiTributo;
  function RetornarDadosTributoNFCE(pGrupoTrib: Integer; pUF: string; pOrigem, pTipoProd: string; pRegimeDest: string = 'C'): TTrbiTributo;
  function RetornarGrupoTribNCM(NCM: String): Integer;
  procedure ExcluirGrupoTribItem(pId: integer);

  procedure AtualizarGrupoProdutos(pId: integer);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;

implementation

uses UDMGrupoTributacao, UDMEstado,
  UClassNaturezaOperacao, UClassAuditoria, UDMProduto, UClassProduto,
  UClassCEST, USplash, UClassProdutoTributacao;

procedure AbrirQueryLista;
begin
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.Close;
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.Close;
  if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
    DMGrupoTributacao.fdtrnsGrupoTributacao.Commit;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO);
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.SQL.Clear;
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.SQL.Add(pOrder)
  else
    DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.SQL.Add(' order by tb_grupo_tributacao.trb_descricao');

  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIBUTACAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Close;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.ParamByName('trb_id').AsInteger := pAbertura.pInteger01;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Open;

  UClassGrupoTributacao.AbrirQueryListaItem(DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGruId, vGrupoDesc, vUF: String;
  vId: Integer;
begin
  vId := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger;
  //vUF := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vGruId := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsString;
    vGrupoDesc := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.State in [dsEdit, dsInsert]) then
      begin
        DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ULTIMA_ALTERACAO.AsDateTime := getNow();
        DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Post;
      end;

      if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
        DMGrupoTributacao.fdtrnsGrupoTributacao.Commit;

      if Acao = 'A' then
        UClassGrupoTributacao.AtualizarGrupoProdutos(vId);
    end
    else
    if (Acao = 'E') then
    begin
      // ExcluirItens
      UClassGrupoTributacao.ExcluirGrupoTribItem(DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger);

      DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Delete;

      if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
        DMGrupoTributacao.fdtrnsGrupoTributacao.Commit;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'DP') then Acao := 'A';
      QryNovo := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO;
      UClassAuditoria.AuditarQuery('TB_GRUPO_TRIBUTACAO', 'GRUPO TRIBUTAÇÃO', vGruID, vGrupoDesc, Acao, getNow, QryAnterior, QryNovo, TFDTransaction(DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Transaction), TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    // ExcluirItens
    if (Acao = 'DP') then
    begin
      UClassGrupoTributacao.ExcluirGrupoTribItem(DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger);
      DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Delete;

      if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
        DMGrupoTributacao.fdtrnsGrupoTributacao.Commit;
    end
    else
    begin

      if (DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.State in [dsEdit]) then
        DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Cancel;

      if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
        DMGrupoTributacao.fdtrnsGrupoTributacao.Rollback;

      if (Acao = 'I') then
        TGlobal.GetInstance.DeletarID('TB_GRUPO_TRIBUTACAO', vId);
    end;
  end;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMGrupoTributacao.fdtrnsGrupoTributacao.StartTransaction;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Insert;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAOTRB_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GRUPO_TRIBUTACAO', False);
  end;
  if (Acao = 'A') or (Acao = 'DP') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.SQL.Text;
    QryAnterior.ParamByName('trb_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryPesquisa();
begin
  DMGrupoTributacao.fdqryPESQUISA_GRUPO_TRIBUTACAO.Close;
  DMGrupoTributacao.fdqryPESQUISA_GRUPO_TRIBUTACAO.Open;
end;

procedure FecharQueryPesquisa();
begin
  DMGrupoTributacao.fdqryPESQUISA_GRUPO_TRIBUTACAO.Close;
end;

function RetornarDadosGrupoTrib(pGrupo: Integer): TGrupoTrib;
var
  Query: TFDQuery;
  vNCMGrupo: TGrupoTrib;
begin
  vNCMGrupo := TGrupoTrib.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                 ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_empresa,                   ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_id,                        ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_descricao,                 ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ncm,                       ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_pis_cst_sai,               ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_pis_aliq_sai,              ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_pis_nat,                   ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_pis_cst_ent,               ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_pis_aliq_ent,              ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_cofins_cst_sai,            ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_cofins_aliq_sai,           ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_cofins_nat,                ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_cofins_cst_ent,            ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_cofins_aliq_ent,           ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ipi_cst_ent,               ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ipi_aliq_ent,              ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ipi_cst_sai,               ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ipi_aliq_sai,              ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_ipi_enq                    ');
    Query.SQL.Add(' from tb_grupo_tributacao                               ');
    Query.SQL.Add('where                                                   ');
    Query.SQL.Add('   (                                                    ');
//    Query.SQL.Add('      (tb_grupo_tributacao.trb_empresa = :trb_empresa)  ');
//    Query.SQL.Add('     and                                                ');
    Query.SQL.Add('      (tb_grupo_tributacao.trb_id = :trb_id)            ');
    Query.SQL.Add('   )                                                    ');
//    if pEmpresa = 0 then
//    Query.ParamByName('trb_empresa').AsInteger := TGlobal.GetInstance.EmpId
//    else
//    Query.ParamByName('trb_empresa').AsInteger := pEmpresa;

    Query.ParamByName('trb_id').AsInteger := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vNCMGrupo.TrbId             := Query.FieldByName('trb_id').AsInteger;
      vNCMGrupo.TrbDescricao      := Query.FieldByName('trb_descricao').AsString;
      vNCMGrupo.TrbNcm            := Query.FieldByName('trb_ncm').AsString;

      vNCMGrupo.TrbPisCstSai     := Query.FieldByName('trb_pis_cst_sai').AsString;
      vNCMGrupo.TrbPisAliqSai    := Query.FieldByName('trb_pis_aliq_sai').AsCurrency;
      vNCMGrupo.TrbPisNat        := Query.FieldByName('trb_pis_nat').AsString;
      vNCMGrupo.TrbPisCstEnt     := Query.FieldByName('trb_pis_cst_ent').AsString;
      vNCMGrupo.TrbPisAliqEnt    := Query.FieldByName('trb_pis_aliq_ent').AsCurrency;
      vNCMGrupo.TrbCofinsCstSai  := Query.FieldByName('trb_pis_cst_sai').AsString;
      vNCMGrupo.TrbCofinsAliqSai := Query.FieldByName('trb_cofins_aliq_sai').AsCurrency;
      vNCMGrupo.TrbCofinsNat     := Query.FieldByName('trb_cofins_nat').AsString;
      vNCMGrupo.TrbCofinsCstEnt  := Query.FieldByName('trb_pis_cst_ent').AsString;
      vNCMGrupo.TrbCofinsAliqEnt := Query.FieldByName('trb_cofins_aliq_ent').AsCurrency;
      vNCMGrupo.TrbIpiCstEnt     := Query.FieldByName('trb_ipi_cst_ent').AsString;
      vNCMGrupo.TrbIpiAliqEnt    := Query.FieldByName('trb_ipi_aliq_ent').AsCurrency;
      vNCMGrupo.TrbIpiCstSai     := Query.FieldByName('trb_ipi_cst_sai').AsString;
      vNCMGrupo.TrbIpiAliqSai    := Query.FieldByName('trb_ipi_aliq_sai').AsCurrency;
      vNCMGrupo.TrbIpiEnq        := Query.FieldByName('trb_ipi_enq').AsString;
    end
    else
      vNCMGrupo.FTrbId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNCMGrupo;
end;

// Tributos UF - Inter Estaduais
procedure AbrirQueryLookup(pAcao: string);
begin
  DMEstado.fdqryPESQUISA_ESTADO.Open();
  UClassNaturezaOperacao.AbrirQueryPesquisa(pAcao, EmptyStr);
end;

procedure FecharQueryLookup();
begin
  DMEstado.fdqryPESQUISA_ESTADO.Close;
  UClassNaturezaOperacao.FecharQueryPesquisa;
end;

procedure AbrirQueryListaItem(pGrupoTrib: Integer);
begin
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIB_ITEM.Close;
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIB_ITEM.ParamByName('trbi_grupo_tributacao').AsInteger := pGrupoTrib;
  DMGrupoTributacao.fdqryLISTA_GRUPO_TRIB_ITEM.Open();
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Close;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.ParamByName('trbi_grupo_tributacao').AsInteger   := pAbertura.pInteger01;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.ParamByName('trbi_sequencia').AsInteger          := pAbertura.pInteger02;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Open();
end;

function ProximoSequencial(pGrupo: Integer): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_grupo_trib_item.trbi_sequencia), 0) + 1 PROXIMO_ID ');
    Query.SQL.Add('from tb_grupo_trib_item ');
    Query.SQL.Add('where                                                            ');
    Query.SQL.Add(' (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tributacao) ');

    Query.ParamByName('trbi_grupo_tributacao').AsInteger := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IniciarCadastroItem(Acao: String; pAbertura: TParametro);
begin
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Insert;
    // 3 - Preencher Chaves
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_EMPRESA.AsInteger          := TGlobal.GetInstance.EmpId;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_GRUPO_TRIBUTACAO.AsInteger := pAbertura.pInteger01;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_SEQUENCIA.AsInteger        := UClassGrupoTributacao.ProximoSequencial(DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_GRUPO_TRIBUTACAO.AsInteger);
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_MOD_BC.AsString       := '3';
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ORIGEM.AsString       := '0';
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ALIQ.AsCurrency       := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_DIF_ALIQ.AsCurrency        := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_RED_BC.AsCurrency     := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MOD_BC.AsString    := '4';
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_MVA.AsCurrency     := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_ALIQ.AsCurrency    := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ICMS_ST_RED_BC.AsCurrency  := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_FCP_ALIQ.AsCurrency        := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_FCP_ST_ALIQ.AsCurrency     := 0;
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_MOT_DESON.AsInteger        := 0;
  end;
  if (Acao = 'A') or (Acao = 'DP') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('trbi_grupo_tributacao').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('trbi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
    // 2 - Colocar o dataset em modo de edição
    DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  vID, vDesc: String;
begin
  if (Botao = 'CON') then
  begin
    vID := DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_SEQUENCIA.AsString;
    vDesc := 'SEQ: ' + DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_SEQUENCIA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Modified) then
        DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEMTRBI_ULTIMA_ALTERACAO.AsDateTime := getNow();

      if (DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.State in [dsInsert, dsEdit]) then
        DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Active) then
        DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'DP') then Acao := 'A';
      QryItemNovo := DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO;
      UClassAuditoria.AuditarQuery('TB_GRUPO_TRIBUTACAO', 'TRIBUTOS', vID, vDesc, Acao, getNow, QryItemAnterior, QryItemNovo, TFDTransaction(DMGrupoTributacao.fdqryTB_GRUPO_TRIBUTACAO.Transaction), TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'DP') then
    begin
      DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Delete;

      if (DMGrupoTributacao.fdtrnsGrupoTributacao.Active) then
        DMGrupoTributacao.fdtrnsGrupoTributacao.Commit;
    end
    else
    if (DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.State in [dsEdit, dsInsert]) then
      DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Cancel;
  end;
  DMGrupoTributacao.fdqryTB_GRUPO_TRIB_ITEM.Close;
end;

function RetornarDadosTributo(pGrupoTrib, pNatOp: Integer; pUF: string; pOrigem, pTipoProd: string; pRegimeDest: string = 'T'): TTrbiTributo;
var
  Query: TFDQuery;
  vTributo: TTrbiTributo;
begin
  vTributo := TTrbiTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_empresa,                                                  ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_grupo_tributacao,                                         ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_sequencia,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_estado,                                                   ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_natureza_operacao,                                        ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_cfop,                                                     ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_tipo_produto,                                             ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_regime_dest,                                              ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_origem,                                              ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_cod_benef,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_cod_cred_presumido,                                       ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_mot_deson,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_cst,                                                 ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_csosn,                                               ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_dif_aliq, 0) as trbi_dif_aliq,                   ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_aliq, 0) as trbi_icms_aliq,                 ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_bc_valor, 0) as trbi_icms_bc_valor,         ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_mod_bc, 3) as trbi_icms_mod_bc,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_red_bc, 0) as trbi_icms_red_bc,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_mva, 0) as trbi_icms_st_mva,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_aliq, 0) as trbi_icms_st_aliq,           ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_red_bc, 0) as trbi_icms_st_red_bc,       ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_mod_bc, 4) as trbi_icms_st_mod_bc,       ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_fcp_aliq, 0) as trbi_fcp_aliq,                   ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_fcp_st_aliq, 0) as trbi_fcp_st_aliq,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_mono, 0) as trbi_icms_mono,                 ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_mono_reten, 0) as trbi_icms_mono_reten,     ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_red_mono, 0) as trbi_icms_red_mono,         ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_mot_red_mono,                                        ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_mono_ret, 0) as trbi_icms_mono_ret,         ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_mono_dif_aliq, 0) as trbi_mono_dif_aliq,         ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_aliq_ajuste, 0) as trbi_aliq_ajuste,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_cred_presumido_aliq, 0) as trbi_cred_presumido_aliq, ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_ajuste_fiscal,                                            ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_msg_fiscal                                                ');
    Query.SQL.Add(' from tb_grupo_trib_item                                                               ');
    Query.SQL.Add('    left outer join tb_estado on (tb_grupo_trib_item.trbi_estado = tb_estado.est_id)   ');
    Query.SQL.Add(' where                                                                                 ');
    // comentado por Diego 27/06/24 pode dar problema
//    Query.SQL.Add('       (tb_grupo_trib_item.trbi_empresa = :trbi_empresa)                               ');
//    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tributacao)             ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_natureza_operacao = :trbi_natureza_operacao)           ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_estado.est_sigla = :est_sigla)                                              ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_regime_dest = :trbi_regime_dest)                       ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_icms_origem = :trbi_icms_origem)                       ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_tipo_produto = :trbi_tipo_produto)                     ');

//    Query.ParamByName('trbi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('trbi_grupo_tributacao').AsInteger  := pGrupoTrib;
    Query.ParamByName('trbi_natureza_operacao').AsInteger := pNatOp;
    Query.ParamByName('est_sigla').AsString               := pUF;
    Query.ParamByName('trbi_regime_dest').AsString        := pRegimeDest;
    Query.ParamByName('trbi_icms_origem').AsString        := pOrigem;
    Query.ParamByName('trbi_tipo_produto').AsString       := pTipoProd;

    Query.Open;
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vTributo.TrbiGrupoTributacao         := Query.FieldByName('trbi_grupo_tributacao').AsInteger;
      vTributo.TrbiEstado                  := Query.FieldByName('trbi_estado').AsInteger;
      vTributo.TrbiNaturezaOperacao        := Query.FieldByName('trbi_natureza_operacao').AsInteger;
      vTributo.TrbiCfop                    := Query.FieldByName('trbi_cfop').AsString;
      vTributo.TrbiTipoProduto             := Query.FieldByName('trbi_tipo_produto').AsString;
      vTributo.TrbiRegimeDest              := Query.FieldByName('trbi_regime_dest').AsString;
      vTributo.TrbiIcmsorigem              := Query.FieldByName('trbi_icms_origem').AsString;
      vTributo.TrbiIcmsCst                 := Query.FieldByName('trbi_icms_cst').AsString;
      vTributo.TrbiIcmsCsosn               := Query.FieldByName('trbi_icms_csosn').AsString;
      vTributo.TrbiCodBenef                := Query.FieldByName('trbi_cod_benef').AsString;
      vTributo.TrbiCodCredPresumido        := Query.FieldByName('trbi_cod_cred_presumido').AsString;
      vTributo.TrbiCredPresumidoAliq       := Query.FieldByName('trbi_cred_presumido_aliq').AsCurrency;
      vTributo.TrbiMotDeson                := Query.FieldByName('trbi_mot_deson').AsInteger;
      vTributo.TrbiDifAliq                 := Query.FieldByName('trbi_dif_aliq').AsCurrency;
      vTributo.TrbiIcmsAliq                := Query.FieldByName('trbi_icms_aliq').AsCurrency;
      vTributo.TrbiIcmsBCValor             := Query.FieldByName('trbi_icms_bc_valor').AsCurrency;
      vTributo.TrbiIcmsModBc               := Query.FieldByName('trbi_icms_mod_bc').AsInteger;
      vTributo.TrbiIcmsRedBc               := Query.FieldByName('trbi_icms_red_bc').AsCurrency;
      vTributo.TrbiIcmsStMva               := Query.FieldByName('trbi_icms_st_mva').AsCurrency;
      vTributo.TrbiIcmsStAliq              := Query.FieldByName('trbi_icms_st_aliq').AsCurrency;
      vTributo.TrbiIcmsStRedBc             := Query.FieldByName('trbi_icms_st_red_bc').AsCurrency;
      vTributo.TrbiFCPAliq                 := Query.FieldByName('trbi_fcp_aliq').AsCurrency;
      vTributo.TrbiFCPSTAliq               := Query.FieldByName('trbi_fcp_st_aliq').AsCurrency;
      vTributo.TrbiIcmsStModBc             := Query.FieldByName('trbi_icms_st_mod_bc').AsInteger;
      vTributo.TrbiIcmsMono                := Query.FieldByName('trbi_icms_mono').AsCurrency;
      vTributo.TrbiICMSMonoReten           := Query.FieldByName('trbi_icms_mono_reten').AsCurrency;
      vTributo.TrbiICMSRedMono             := Query.FieldByName('trbi_icms_red_mono').AsCurrency;
      vTributo.TrbiICMSMotRedMono          := Query.FieldByName('trbi_icms_mot_red_mono').AsString;
      vTributo.TrbiIcmsMonoRet             := Query.FieldByName('trbi_icms_mono_ret').AsCurrency;
      vTributo.TrbiMonoDifAliq             := Query.FieldByName('trbi_mono_dif_aliq').AsCurrency;
      vTributo.TrbiAliqAjuste              := Query.FieldByName('trbi_aliq_ajuste').AsCurrency;
      vTributo.TrbiAjusteFiscal            := Query.FieldByName('trbi_ajuste_fiscal').AsInteger;

      vTributo.TrbiMsg                     := UClassMsgFiscal.RetornarDadosMsg(Query.FieldByName('trbi_msg_fiscal').AsInteger);
    end
    else
    begin
      vTributo.TrbiGrupoTributacao := 0;
      vTributo.TrbiAjusteFiscal := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTributo;
end;

function RetornarDadosTributoNFCE(pGrupoTrib: Integer; pUF: string; pOrigem, pTipoProd: string; pRegimeDest: string = 'C'): TTrbiTributo;
var
  Query: TFDQuery;
  vTributo: TTrbiTributo;
begin
  vTributo := TTrbiTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_empresa,                                                  ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_grupo_tributacao,                                         ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_sequencia,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_estado,                                                   ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_natureza_operacao,                                        ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_cfop,                                                     ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_tipo_produto,                                             ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_regime_dest,                                              ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_origem,                                              ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_cod_benef,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_mot_deson,                                                ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_cst,                                                 ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_icms_csosn,                                               ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_dif_aliq, 0) as trbi_dif_aliq,                   ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_aliq, 0) as trbi_icms_aliq,                 ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_bc_valor, 0) as trbi_icms_bc_valor,         ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_mod_bc, 3) as trbi_icms_mod_bc,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_red_bc, 0) as trbi_icms_red_bc,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_mva, 0) as trbi_icms_st_mva,             ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_aliq, 0) as trbi_icms_st_aliq,           ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_red_bc, 0) as trbi_icms_st_red_bc,       ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_icms_st_mod_bc, 4) as trbi_icms_st_mod_bc,       ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_fcp_aliq, 0) as trbi_fcp_aliq,                   ');
    Query.SQL.Add('     coalesce(tb_grupo_trib_item.trbi_fcp_st_aliq, 0) as trbi_fcp_st_aliq,             ');
    Query.SQL.Add('     tb_grupo_trib_item.trbi_msg_fiscal                                                ');
    Query.SQL.Add(' from tb_grupo_trib_item                                                               ');
    Query.SQL.Add('    left outer join tb_estado on (tb_grupo_trib_item.trbi_estado = tb_estado.est_id)   ');
    Query.SQL.Add(' where                                                                                 ');
    // comentado por Diego 27/06/24 pode dar problema
//    Query.SQL.Add('       (tb_grupo_trib_item.trbi_empresa = :trbi_empresa)                               ');
//    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tributacao)             ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_estado.est_sigla = :est_sigla)                                              ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_regime_dest = :trbi_regime_dest)                       ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_icms_origem = :trbi_icms_origem)                       ');
    Query.SQL.Add('    and                                                                                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_tipo_produto = :trbi_tipo_produto)                     ');

//    Query.ParamByName('trbi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('trbi_grupo_tributacao').AsInteger  := pGrupoTrib;
    Query.ParamByName('est_sigla').AsString               := pUF;
    Query.ParamByName('trbi_regime_dest').AsString        := pRegimeDest;
    Query.ParamByName('trbi_tipo_produto').AsString       := pTipoProd;
    Query.ParamByName('trbi_icms_origem').AsString        := pOrigem;

    Query.Open;
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vTributo.TrbiGrupoTributacao         := Query.FieldByName('trbi_grupo_tributacao').AsInteger;
      vTributo.TrbiEstado                  := Query.FieldByName('trbi_estado').AsInteger;
      vTributo.TrbiNaturezaOperacao        := Query.FieldByName('trbi_natureza_operacao').AsInteger;
      vTributo.TrbiCfop                    := Query.FieldByName('trbi_cfop').AsString;
      vTributo.TrbiTipoProduto             := Query.FieldByName('trbi_tipo_produto').AsString;
      vTributo.TrbiRegimeDest              := Query.FieldByName('trbi_regime_dest').AsString;
      vTributo.TrbiIcmsorigem              := Query.FieldByName('trbi_icms_origem').AsString;
      vTributo.TrbiIcmsCst                 := Query.FieldByName('trbi_icms_cst').AsString;
      vTributo.TrbiIcmsCsosn               := Query.FieldByName('trbi_icms_csosn').AsString;
      vTributo.TrbiCodBenef                := Query.FieldByName('trbi_cod_benef').AsString;
      vTributo.TrbiMotDeson                := Query.FieldByName('trbi_mot_deson').AsInteger;
      vTributo.TrbiDifAliq                 := Query.FieldByName('trbi_dif_aliq').AsCurrency;
      vTributo.TrbiIcmsAliq                := Query.FieldByName('trbi_icms_aliq').AsCurrency;
      vTributo.TrbiIcmsBCValor             := Query.FieldByName('trbi_icms_bc_valor').AsCurrency;
      vTributo.TrbiIcmsModBc               := Query.FieldByName('trbi_icms_mod_bc').AsInteger;
      vTributo.TrbiIcmsRedBc               := Query.FieldByName('trbi_icms_red_bc').AsCurrency;
      vTributo.TrbiIcmsStMva               := Query.FieldByName('trbi_icms_st_mva').AsCurrency;
      vTributo.TrbiIcmsStAliq              := Query.FieldByName('trbi_icms_st_aliq').AsCurrency;
      vTributo.TrbiIcmsStRedBc             := Query.FieldByName('trbi_icms_st_red_bc').AsCurrency;
      vTributo.TrbiFCPAliq                 := Query.FieldByName('trbi_fcp_aliq').AsCurrency;
      vTributo.TrbiFCPSTAliq               := Query.FieldByName('trbi_fcp_st_aliq').AsCurrency;
      vTributo.TrbiIcmsStModBc             := Query.FieldByName('trbi_icms_st_mod_bc').AsInteger;
      vTributo.TrbiMsg                     := UClassMsgFiscal.RetornarDadosMsg(Query.FieldByName('trbi_msg_fiscal').AsInteger);
    end
    else
      vTributo.TrbiGrupoTributacao := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTributo;
end;

function RetornarGrupoTribNCM(NCM: String): Integer;
var
  Query: TFDQuery;
  vNCMGrupo: TGrupoTrib;
begin
  vNCMGrupo := TGrupoTrib.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                 ');
    Query.SQL.Add('     tb_grupo_tributacao.trb_id                        ');
    Query.SQL.Add(' from tb_grupo_tributacao                               ');
    Query.SQL.Add('where                                                   ');
    Query.SQL.Add('   (                                                    ');
    Query.SQL.Add('      (tb_grupo_tributacao.trb_NCM = :trb_NCM)            ');
    Query.SQL.Add('   )                                                    ');

    Query.ParamByName('trb_ncm').Asstring := NCM;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result             := Query.FieldByName('trb_id').AsInteger;
    end
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGrupoTribItem(pId: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_grupo_trib_item                                             ');
    Query.SQL.Add(' where (tb_grupo_trib_item.trbi_empresa = :trbi_empresa) and                ');
    Query.SQL.Add('       (tb_grupo_trib_item.trbi_grupo_tributacao = :trbi_grupo_tributacao)  ');
    Query.ParamByName('trbi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('trbi_grupo_tributacao').AsInteger := pId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarGrupoProdutos(pId: integer);
var
  Query, QueryTrib : TFDQuery;
  pAbertura: TParametro;
  vGrupoTrib: TGrupoTrib;
  vObjGrupoTrib: TTrbiTributo;
  vObjNatOpPadrao: TNaturezaOperacao;
  i: integer;
begin
  ConstruiSplash('Filtrando produtos do Grupo de Tributação.' , 'V');
  Query := TFDQuery.Create(nil);
  QueryTrib := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;

    QueryTrib.Connection := DMBase.fdconBase;
    QueryTrib.Transaction := DMGrupoTributacao.fdtrnsGrupoTributacao;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('   select                                                            ');
    Query.SQL.Add('      prt.*,                                                         ');
    Query.SQL.Add('      p.prd_descricao                                                ');
    Query.SQL.Add('  from tb_produto_tributo prt                                        ');
    Query.SQL.Add('     left outer join tb_produto p on (p.prd_id = prt.prdt_produto)   ');
    Query.SQL.Add('  where                                                              ');
    Query.SQL.Add('      (prt.prdt_empresa = :prdt_empresa)                             ');
    Query.SQL.Add('    and                                                              ');
    Query.SQL.Add('      (prt.prdt_grupo_trib = :prdt_grupo)                            ');
    Query.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_grupo').AsInteger := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      pAbertura.pInteger01 := pID;
      i := 0;

      ConstruiSplash('Alterando produto' , 'V', True);

      FrmSplash.pbProgresso.Position := 1;
      FrmSplash.pbProgresso.Properties.Min := 1;
      FrmSplash.pbProgresso.Properties.Max := Query.RecordCount;

      while not(Query.Eof) do
      begin

        inc(i);
        FrmSplash.lblMsg.Caption := 'Alterando produto ' + Query.FieldByName('PRD_DESCRICAO').AsString;
        FrmSplash.pbProgresso.Position := i;
        FrmSplash.pbProgresso.Refresh;

        QueryTrib.Close;
        QueryTrib.SQL.Clear;
        QueryTrib.SQL.Add('  UPDATE TB_PRODUTO_TRIBUTO                           ');
        QueryTrib.SQL.Add(' SET                                                  ');
        QueryTrib.SQL.Add('     PRDT_IPI_CST = :PRDT_IPI_CST,                    ');
        QueryTrib.SQL.Add('     PRDT_IPI_ALIQ = :PRDT_IPI_ALIQ,                  ');
        QueryTrib.SQL.Add('     PRDT_IPI_ENQ = :PRDT_IPI_ENQ,                    ');
        QueryTrib.SQL.Add('     PRDT_IPI_CST_ENT = :PRDT_IPI_CST_ENT,            ');
        QueryTrib.SQL.Add('     PRDT_IPI_ALIQ_ENT = :PRDT_IPI_ALIQ_ENT,          ');
        QueryTrib.SQL.Add('     PRDT_PIS_CST_SAI = :PRDT_PIS_CST_SAI,            ');
        QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_SAI = :PRDT_PIS_ALIQ_SAI,          ');
        QueryTrib.SQL.Add('     PRDT_PIS_NAT = :PRDT_PIS_NAT,                    ');
        QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_ENT = :PRDT_PIS_ALIQ_ENT,          ');
        QueryTrib.SQL.Add('     PRDT_CONFINS_CST_SAI = :PRDT_CONFINS_CST_SAI,    ');
        QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_SAI = :PRDT_CONFINS_ALIQ_SAI,  ');
        QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_ENT = :PRDT_CONFINS_ALIQ_ENT,  ');
        QueryTrib.SQL.Add('     PRDT_ICMS_CSOSN = :PRDT_ICMS_CSOSN,              ');
        QueryTrib.SQL.Add('     PRDT_ICMS_CST = :PRDT_ICMS_CST,                  ');
        QueryTrib.SQL.Add('     PRDT_ICMS_ORIGEM = :PRDT_ICMS_ORIGEM,            ');
        QueryTrib.SQL.Add('     PRDT_ICMS_ALIQ = :PRDT_ICMS_ALIQ,                ');
        QueryTrib.SQL.Add('     PRDT_FCP_ALIQ = :PRDT_FCP_ALIQ,                  ');
        QueryTrib.SQL.Add('     PRDT_ICMS_RED_BC = :PRDT_ICMS_RED_BC,            ');
        QueryTrib.SQL.Add('     PRDT_ICMS_ST_ALIQ = :PRDT_ICMS_ST_ALIQ,          ');
        QueryTrib.SQL.Add('     PRDT_ICMS_MVA = :PRDT_ICMS_MVA,                  ');
        QueryTrib.SQL.Add('     PRDT_ICMS_ST_RED_BC = :PRDT_ICMS_ST_RED_BC,      ');
        QueryTrib.SQL.Add('     PRDT_FCP_ST_ALIQ = :PRDT_FCP_ST_ALIQ,            ');
        QueryTrib.SQL.Add('     PRDT_ICMS_MONO = :PRDT_ICMS_MONO,                ');
        QueryTrib.SQL.Add('     PRDT_ICMS_MONO_RETEN = :PRDT_ICMS_MONO_RETEN,    ');
        QueryTrib.SQL.Add('     PRDT_ICMS_RED_MONO = :PRDT_ICMS_RED_MONO,        ');
        QueryTrib.SQL.Add('     PRDT_ICMS_MOT_RED_MONO = :PRDT_ICMS_MOT_RED_MONO,');
        QueryTrib.SQL.Add('     PRDT_ICMS_MONO_RET = :PRDT_ICMS_MONO_RET,        ');
        QueryTrib.SQL.Add('     PRDT_MONO_DIF_ALIQ = :PRDT_MONO_DIF_ALIQ ,       ');
        QueryTrib.SQL.Add('     PRDT_COD_BENEF = :PRDT_COD_BENEF ,                ');
        QueryTrib.SQL.Add('     PRDT_COD_CRED_PRESUMIDO = :PRDT_COD_CRED_PRESUMIDO ,  ');
        QueryTrib.SQL.Add('     PRDT_CRED_PRESUMIDO_ALIQ = :PRDT_CRED_PRESUMIDO_ALIQ  ');
        QueryTrib.SQL.Add(' WHERE                                                ');
        QueryTrib.SQL.Add('     PRDT_EMPRESA = :PRDT_EMPRESA AND                 ');
        QueryTrib.SQL.Add('     PRDT_PRODUTO = :PRDT_PRODUTO                     ');

        vGrupoTrib := UClassGrupoTributacao.RetornarDadosGrupoTrib(Query.FieldByName('PRDT_GRUPO_TRIB').AsInteger);
        try
          // Mudar Tributos Pis Cofins IPI
          if (Query.FieldByName('PRDT_IPI_CST').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_IPI_CST').AsString := vGrupoTrib.TrbIpiCstSai;

          if (Query.FieldByName('PRDT_IPI_ALIQ').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := vGrupoTrib.TrbIpiAliqSai;

          if (Query.FieldByName('PRDT_IPI_ENQ').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_IPI_ENQ').AsString := vGrupoTrib.TrbIpiEnq;

          if (Query.FieldByName('PRDT_IPI_CST_ENT').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_IPI_CST_ENT').AsString := vGrupoTrib.TrbIpiCstEnt;

          if (Query.FieldByName('PRDT_IPI_ALIQ_ENT').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_IPI_ALIQ_ENT').AsCurrency := vGrupoTrib.TrbIpiAliqEnt;

          if (Query.FieldByName('PRDT_PIS_CST_SAI').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := vGrupoTrib.TrbPisCstSai;

          if (Query.FieldByName('PRDT_PIS_ALIQ_SAI').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := vGrupoTrib.TrbPisAliqSai;

          if (Query.FieldByName('PRDT_PIS_NAT').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_PIS_NAT').AsString := vGrupoTrib.TrbPisNat;

          if (Query.FieldByName('PRDT_PIS_ALIQ_ENT').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := vGrupoTrib.TrbPisAliqEnt;

          if (Query.FieldByName('PRDT_CONFINS_CST_SAI').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := vGrupoTrib.TrbCofinsCstSai;

          if (Query.FieldByName('PRDT_CONFINS_ALIQ_SAI').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := vGrupoTrib.TrbCofinsAliqSai;

          if (Query.FieldByName('PRDT_CONFINS_ALIQ_ENT').AsString = EmptyStr) then
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := vGrupoTrib.TrbCofinsAliqEnt;

          vObjNatOpPadrao := UClassNaturezaOperacao.RetornarNatOpPadrao('E');

          if not(vObjNatOpPadrao = nil ) or (vObjNatOpPadrao.NopId > 0) then
          begin
            // primero busca no grupo tributario uma tributacao para o consumidor final de qualquer natureza depois busca
            // da natureza principal
            vObjGrupoTrib := UClassGrupoTributacao.RetornarDadosTributoNFCE(Query.FieldByName('PRDT_GRUPO_TRIB').AsInteger,
                                                                            TGlobal.GetInstance.EstSigla,
                                                                            Query.FieldByName('PRDT_ICMS_ORIGEM').AsString,
                                                                            Query.FieldByName('PRDT_TIPO_PRODUTO').AsString);

            if not(vObjGrupoTrib.TrbiGrupoTributacao > 0) then
              vObjGrupoTrib := UClassGrupoTributacao.RetornarDadosTributo(Query.FieldByName('PRDT_GRUPO_TRIB').AsInteger,
                                                                          vObjNatOpPadrao.NopId,
                                                                          TGlobal.GetInstance.EstSigla,
                                                                          Query.FieldByName('PRDT_ICMS_ORIGEM').AsString,
                                                                          Query.FieldByName('PRDT_TIPO_PRODUTO').AsString);


            if (TGlobal.GetInstance.EmpCrt = 1) then
              QueryTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := vObjGrupoTrib.TrbiIcmsCsosn
            else
              QueryTrib.ParamByName('PRDT_ICMS_CST').AsString := vObjGrupoTrib.TrbiIcmsCst;

            QueryTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := vObjGrupoTrib.TrbiIcmsOrigem;
            QueryTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := vObjGrupoTrib.TrbiIcmsCsosn;
            QueryTrib.ParamByName('PRDT_ICMS_ALIQ').AsFloat := vObjGrupoTrib.TrbiIcmsAliq;
            QueryTrib.ParamByName('PRDT_FCP_ALIQ').AsFloat := vObjGrupoTrib.TrbiFCPAliq;
            QueryTrib.ParamByName('PRDT_ICMS_RED_BC').AsFloat := vObjGrupoTrib.TrbiIcmsRedBc;
            QueryTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsFloat := vObjGrupoTrib.TrbiIcmsStAliq;
            QueryTrib.ParamByName('PRDT_ICMS_MVA').AsFloat := vObjGrupoTrib.TrbiIcmsStMva;
            QueryTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsFloat := vObjGrupoTrib.TrbiIcmsStRedBc;
            QueryTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsFloat := vObjGrupoTrib.TrbiFCPSTAliq;

            QueryTrib.ParamByName('PRDT_ICMS_MONO').AsFloat := vObjGrupoTrib.TrbiIcmsMono;
            QueryTrib.ParamByName('PRDT_ICMS_MONO_RETEN').AsFloat := vObjGrupoTrib.TrbiIcmsMonoReten;
            QueryTrib.ParamByName('PRDT_ICMS_RED_MONO').AsFloat := vObjGrupoTrib.TrbiIcmsRedMono;
            QueryTrib.ParamByName('PRDT_ICMS_MOT_RED_MONO').AsString := vObjGrupoTrib.TrbiIcmsMotRedMono;
            QueryTrib.ParamByName('PRDT_ICMS_MONO_RET').AsFloat := vObjGrupoTrib.TrbiIcmsMonoRet;
            QueryTrib.ParamByName('PRDT_MONO_DIF_ALIQ').AsFloat := vObjGrupoTrib.TrbiMonoDifAliq;

            QueryTrib.ParamByName('PRDT_COD_BENEF').AsString := vObjGrupoTrib.TrbiCodBenef;
            QueryTrib.ParamByName('PRDT_COD_CRED_PRESUMIDO').AsString := vObjGrupoTrib.TrbiCodCredPresumido;
            QueryTrib.ParamByName('PRDT_CRED_PRESUMIDO_ALIQ').AsFloat := vObjGrupoTrib.TrbiCredPresumidoAliq;

          end;

          QueryTrib.ExecSQL;
          QueryTrib.Close;
        finally
          FreeAndNil(vGrupoTrib);
          FreeAndNil(vObjNatOpPadrao);
        end;

        Query.Next;
      end;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
    DestruirSplash;
  end;
end;

{ TTrbiTributo }

destructor TTrbiTributo.Destroy;
begin
  if Assigned(FTrbiMsg) then
    FreeAndNil(FTrbiMsg);
  inherited;
end;

end.
