unit UClassRegraTributaria;

interface

uses UClassGlobal, UDMRegraTributaria, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms, UClassCST, UClassClassTrib;
Type
  TRegraTributaria = Class
  Protected
    FRtbId                 : Integer;
    FRtbDescricao          : string;
    FRtbCSTCBSIBS          : string;
    FRtbClassTrib          : string;
    FRtbIBSUFAliq          : Currency;
    FRtbIBSUFDif           : Currency;
    FRtbIBSUFRed           : Currency;
    FRtbIBSUFDeson         : Currency;
    FRtbIBSMunAliq         : Currency;
    FRtbIBSMunDif          : Currency;
    FRtbIBSMunRed          : Currency;
    FRtbIBSMunDeson        : Currency;
    FRtbIBSCpresAliq       : Currency;
    FRtbCBSAliq            : Currency;
    FRtbCBSDif             : Currency;
    FRtbCBSRed             : Currency;
    FRtbCBSDeson           : Currency;
    FRtbCpresCod           : Integer;
    FRtbCBSCpresAliq       : Currency;
    FRtbMonoCBSAliq        : Currency;
    FRtbMonoIBSAliq        : Currency;
    FRtbMonoCBSReten       : Currency;
    FRtbMonoIBSReten       : Currency;
    FRtbMonoCBSRet         : Currency;
    FRtbMonoIBSRet         : Currency;
    FRtbMonoCBSDif         : Currency;
    FRtbMonoIBSDif         : Currency;
    FRtbRegCST             : string;
    FRtbRegClassTrib       : string;
    FRtbRegIBSUFAliq       : Currency;
    FRtbRegIBSMunAliq      : Currency;
    FRtbRegCBSAliq         : Currency;
    FRtbISCST              : string;
    FRtbISClassTrib        : string;
    FRtbISAliq             : Currency;
    FRtbISEspAliq          : Currency;
    FRtbRegraTributaria    : Integer;
    FRtbNaturezaOperacao   : Integer;
    FRtbEstado             : Integer;
    FRtbRegimeDest         : string;
    FRtbZonaFranca         : string;

    FCST: TCST;
    FClassTrib: TClassTrib;

  Published
    property RtbId : Integer              read FRtbId write FRtbId;
    property RtbDescricao: string            read FRtbDescricao write FRtbDescricao;
    property RtbCSTCBSIBS          : string          read  FRtbCSTCBSIBS        write  FRtbCSTCBSIBS       ;
    property RtbClassTrib          : string          read  FRtbClassTrib        write  FRtbClassTrib       ;
    property RtbIBSUFAliq          : Currency        read  FRtbIBSUFAliq        write  FRtbIBSUFAliq       ;
    property RtbIBSUFDif           : Currency        read  FRtbIBSUFDif         write  FRtbIBSUFDif        ;
    property RtbIBSUFRed           : Currency        read  FRtbIBSUFRed         write  FRtbIBSUFRed        ;
    property RtbIBSUFDeson         : Currency        read  FRtbIBSUFDeson       write  FRtbIBSUFDeson      ;
    property RtbIBSMunAliq         : Currency        read  FRtbIBSMunAliq       write  FRtbIBSMunAliq      ;
    property RtbIBSMunDif          : Currency        read  FRtbIBSMunDif        write  FRtbIBSMunDif       ;
    property RtbIBSMunRed          : Currency        read  FRtbIBSMunRed        write  FRtbIBSMunRed       ;
    property RtbIBSMunDeson        : Currency        read  FRtbIBSMunDeson      write  FRtbIBSMunDeson     ;
    property RtbCpresCod           : Integer          read  FRtbCpresCod      write  FRtbCpresCod     ;
    property RtbIBSCpresAliq       : Currency        read  FRtbIBSCpresAliq     write  FRtbIBSCpresAliq    ;
    property RtbCBSAliq            : Currency        read  FRtbCBSAliq          write  FRtbCBSAliq         ;
    property RtbCBSDif             : Currency        read  FRtbCBSDif           write  FRtbCBSDif          ;
    property RtbCBSRed             : Currency        read  FRtbCBSRed           write  FRtbCBSRed          ;
    property RtbCBSDeson           : Currency        read  FRtbCBSDeson         write  FRtbCBSDeson        ;
    property RtbCBSCpresAliq       : Currency        read  FRtbCBSCpresAliq     write  FRtbCBSCpresAliq    ;
    property RtbMonoCBSAliq        : Currency        read  FRtbMonoCBSAliq      write  FRtbMonoCBSAliq     ;
    property RtbMonoIBSAliq        : Currency        read  FRtbMonoIBSAliq      write  FRtbMonoIBSAliq     ;
    property RtbMonoCBSReten       : Currency        read  FRtbMonoCBSReten     write  FRtbMonoCBSReten    ;
    property RtbMonoIBSReten       : Currency        read  FRtbMonoIBSReten     write  FRtbMonoIBSReten    ;
    property RtbMonoCBSRet         : Currency        read  FRtbMonoCBSRet       write  FRtbMonoCBSRet      ;
    property RtbMonoIBSRet         : Currency        read  FRtbMonoIBSRet       write  FRtbMonoIBSRet      ;
    property RtbMonoCBSDif         : Currency        read  FRtbMonoCBSDif       write  FRtbMonoCBSDif      ;
    property RtbMonoIBSDif         : Currency        read  FRtbMonoIBSDif       write  FRtbMonoIBSDif      ;
    property RtbRegCST             : string          read  FRtbRegCST           write  FRtbRegCST          ;
    property RtbRegClassTrib       : string          read  FRtbRegClassTrib     write  FRtbRegClassTrib    ;
    property RtbRegIBSUFAliq       : Currency        read  FRtbRegIBSUFAliq     write  FRtbRegIBSUFAliq    ;
    property RtbRegIBSMunAliq      : Currency        read  FRtbRegIBSMunAliq    write  FRtbRegIBSMunAliq   ;
    property RtbRegCBSAliq         : Currency        read  FRtbRegCBSAliq       write  FRtbRegCBSAliq      ;
    property RtbISCST              : string          read  FRtbISCST            write  FRtbISCST           ;
    property RtbISClassTrib        : string          read  FRtbISClassTrib      write  FRtbISClassTrib     ;
    property RtbISAliq             : Currency        read  FRtbISAliq           write  FRtbISAliq          ;
    property RtbISEspAliq          : Currency        read  FRtbISEspAliq        write  FRtbISEspAliq       ;
    property RtbRegraTributaria    : Integer         read  FRtbRegraTributaria  write  FRtbRegraTributaria ;
    property RtbNaturezaOperacao   : Integer         read  FRtbNaturezaOperacao write  FRtbNaturezaOperacao;
    property RtbEstado             : Integer         read  FRtbEstado           write  FRtbEstado          ;
    property RtbRegimeDest         : string          read  FRtbRegimeDest       write  FRtbRegimeDest      ;
    property RtbZonaFranca         : string          read  FRtbZonaFranca       write  FRtbZonaFranca      ;
    property CST                   : TCST            read  FCST       write  FCST      ;
    property ClassTrib             : TClassTrib      read  FClassTrib           write  FClassTrib      ;

    constructor Create(); reintroduce;
    destructor Destroy; override;

  End;

  TRegraTributariaController = Class
  Protected
    QryAnterior, QryNovo: TFDQuery;

  Published
    FDMRegraTributaria: TDMRegraTributaria;

    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa();
    class function RetornarDadosRegraTributaria(pID: Integer; pClassTrib: string = ''): TRegraTributaria;
    class function RetornarDadosRegraTributariaCestaBasica(): TRegraTributaria;
    class function RetornarDadosRegraTributariaRestaurante(): TRegraTributaria;
    class function RetornarDadosRegraTributariaGas(): TRegraTributaria;
    class function BuscarRegraTributaria(pID, pNatOp, pCidade: Integer; pRegimeDest: string = 'T'): TRegraTributaria;
    class procedure AbrirQueryLista();
    class procedure FecharQueryLista();
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
    class procedure AbrirListaRegrasEspecificas(pPai: Integer);

    procedure AbrirQuery(pAbertura: TParametro);
    procedure AbrirRegrasEspecificas();
    procedure AbrirQueryLookup(pAcao: String);
    procedure FecharQueryLookup();
    procedure FecharQuery();
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);
    constructor Create(); reintroduce;
    destructor Destroy; override;
    class function AbrirTelaPesquisa(Owner: TComponent): Integer;

  End;

implementation

uses UManRegraTributaria, UntPesquisar, UDMEstado,
  UClassNaturezaOperacao, UPesquisarRegraTrib, UClassCredPresumido;

procedure TRegraTributariaController.AbrirRegrasEspecificas();
begin
  FDMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.Close;
  FDMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.ParamByName('rtb_regra_tributaria').AsInteger := FDMRegraTRibutaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger;
  FDMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.Open;
end;

class procedure TRegraTributariaController.AbrirListaRegrasEspecificas(
  pPai: Integer);
begin
  DMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.Close;
  DMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.ParamByName('rtb_regra_tributaria').AsInteger := pPai;
  DMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.Open;
end;

class function TRegraTributariaController.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
  vFrmManRegraTributaria: TFrmManRegraTributaria;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Regra_Tributaria');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try
    vFrmManRegraTributaria := TFrmManRegraTributaria.Create(AOwner, pAcao, pAbertura);
    if (vFrmManRegraTributaria.ShowModal = mrOk) then
      result := vFrmManRegraTributaria.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(vFrmManRegraTributaria);
  end;
end;

procedure TRegraTributariaController.AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
  begin
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Transaction := pAbertura.pTransacao;
  end
  else
  begin
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Transaction := FDMRegraTributaria.fdtransRegra;
  end;
  FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Close;
  FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.ParamByName('rtb_id').AsInteger := pAbertura.pInteger01;
  FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Open();
end;

class procedure TRegraTributariaController.AbrirQueryLista;
begin
  DMRegraTributaria.fdqryLISTA_REGRA_TRIBUTARIA.Close;
  DMRegraTributaria.fdqryLISTA_REGRA_TRIBUTARIA.Open;
end;

procedure TRegraTributariaController.AbrirQueryLookup(pAcao: String);
begin
  TCSTController.AbrirQueryPesquisa();
  TCredPresController.AbrirQueryPesquisa();
  DMEstado.fdqryPESQUISA_ESTADO.Open();
  UClassNaturezaOperacao.AbrirQueryPesquisa(pAcao, EmptyStr);
end;

class procedure TRegraTributariaController.AbrirQueryPesquisa();
begin
  DMRegraTributaria.fdqryPESQUISA_REGRA_TRIBUTARIA.Close;
  DMRegraTributaria.fdqryPESQUISA_REGRA_TRIBUTARIA.Open;
end;

class function TRegraTributariaController.AbrirTelaPesquisa(Owner: TComponent): Integer;
begin
  Result := 0;
  TRegraTributariaController.AbrirQueryPesquisa();
  FrmPesquisarRegraTrib := TFrmPesquisarRegraTrib.Create(Owner);
  try
    if (FrmPesquisarRegraTrib.ShowModal = mrOk) then
    begin
      Result := DMRegraTributaria.fdqryPESQUISA_REGRA_TRIBUTARIARTB_ID.AsInteger;
    end;
  finally
    FreeAndNil(FrmPesquisarRegraTrib);
    TRegraTributariaController.FecharQueryPesquisa();
  end;
end;

class function TRegraTributariaController.BuscarRegraTributaria(pID, pNatOp, pCidade: Integer; pRegimeDest: string = 'T'): TRegraTributaria;
var
  Query: TFDQuery;
  vRegra: TRegraTributaria;
begin
  vRegra := TRegraTributaria.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegraTributaria.fdtransRegra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select first 1                                                                                   ');
    Query.SQL.Add('      estado.est_ibs,                                                                              ');
    Query.SQL.Add('      cidade.cid_ibs,                                                                              ');
    Query.SQL.Add('      tb_regra_tributaria.* ,                                                                      ');
    Query.SQL.Add('      tb_class_trib.*,                                                                             ');
    Query.SQL.Add('      tb_cst.*                                                                                     ');
    Query.SQL.Add('  from tb_regra_tributaria                                                                         ');
    Query.SQL.Add('     inner join tb_cst on (tb_regra_tributaria.rtb_cst_cbs_ibs = tb_cst.cst_codigo)                ');
    Query.SQL.Add('     inner join tb_class_trib on (tb_regra_tributaria.rtb_class_trib = tb_class_trib.ctrb_codigo)  ');
    Query.SQL.Add('     inner join tb_cidade cidade on (cidade.cid_id = :cidade)                                      ');
    Query.SQL.Add('     inner join tb_estado estado on (estado.est_id = cidade.cid_estado)                            ');
    Query.SQL.Add('     left outer join tb_estado on (tb_regra_tributaria.rtb_estado = tb_estado.est_id)              ');
    Query.SQL.Add('  where                                                                                            ');
    Query.SQL.Add('     (                                                                                             ');
    Query.SQL.Add('       (tb_regra_tributaria.rtb_id = :rtb_id) or                                                   ');
    Query.SQL.Add('       (                                                                                           ');
    Query.SQL.Add('         (tb_regra_tributaria.rtb_regra_tributaria = :rtb_id)                                      ');
    Query.SQL.Add('         and                                                                                       ');
    Query.SQL.Add('         (tb_regra_tributaria.rtb_natureza_operacao = :rtb_natureza_operacao)                      ');
    Query.SQL.Add('         and                                                                                       ');
    Query.SQL.Add('         ((tb_regra_tributaria.rtb_regime_dest = :rtb_regime_dest)                                 ');
    Query.SQL.Add('            or (coalesce(tb_regra_tributaria.rtb_regime_dest, ''T'') = ''T''))                     ');
    Query.SQL.Add('         and                                                                                       ');
    Query.SQL.Add('         ((coalesce(tb_estado.est_id, 0) = coalesce(cidade.cid_estado, 0))                         ');
    Query.SQL.Add('           or (coalesce(tb_regra_tributaria.rtb_estado, 0) = 0))                                   ');
    Query.SQL.Add('       )                                                                                           ');
    Query.SQL.Add('      )                                                                                            ');
    Query.SQL.Add('                                                                                                   ');
    Query.SQL.Add('  order by case when coalesce(tb_estado.est_sigla, '''') <> '''' then 0 else 1 end,                ');
    Query.SQL.Add('      case when coalesce(tb_regra_tributaria.rtb_regime_dest, ''T'') <> ''T'' then 0 else 1 end,   ');
    Query.SQL.Add('      tb_regra_tributaria.rtb_id desc                                                              ');



    Query.ParamByName('rtb_id').AsInteger := pID;
    Query.ParamByName('rtb_natureza_operacao').AsInteger := pNatOp;
    Query.ParamByName('cidade').AsInteger := pCidade;
    Query.ParamByName('rtb_regime_dest').AsString  := pRegimeDest;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vRegra.RtbID              := Query.FieldByName('rtb_id').AsInteger;
      vRegra.RtbDescricao       := Query.FieldByName('rtb_descricao').AsString;
      vRegra.RtbCSTCBSIBS       :=   Query.FieldByName('rtb_cst_cbs_ibs').AsString;
      vRegra.RtbClassTrib       :=   Query.FieldByName('rtb_class_trib').AsString;
      vRegra.RtbIBSUFAliq       :=   Query.FieldByName('rtb_ibs_uf_aliq').AsCurrency;
      vRegra.RtbIBSUFDif        :=   Query.FieldByName('rtb_ibs_uf_dif').AsCurrency;
      vRegra.RtbIBSUFRed        :=   Query.FieldByName('rtb_ibs_uf_red').AsCurrency;
      vRegra.RtbIBSUFDeson      :=   Query.FieldByName('rtb_ibs_uf_deson').AsCurrency;
      vRegra.RtbIBSMunAliq      :=   Query.FieldByName('rtb_ibs_mun_aliq').AsCurrency;
      vRegra.RtbIBSMunDif       :=   Query.FieldByName('rtb_ibs_mun_dif').AsCurrency;
      vRegra.RtbIBSMunRed       :=   Query.FieldByName('rtb_ibs_mun_red').AsCurrency;
      vRegra.RtbIBSMunDeson     :=   Query.FieldByName('rtb_ibs_mun_deson').AsCurrency;
      vRegra.RtbCpresCod        :=   Query.FieldByName('rtb_cpres_cod').AsInteger;
      vRegra.RtbIBSCpresAliq    :=   Query.FieldByName('rtb_ibs_cpres_aliq').AsCurrency;
      vRegra.RtbCBSAliq         :=   Query.FieldByName('rtb_cbs_aliq').AsCurrency;
      vRegra.RtbCBSDif          :=   Query.FieldByName('rtb_cbs_dif').AsCurrency;
      vRegra.RtbCBSRed          :=   Query.FieldByName('rtb_cbs_red').AsCurrency;
      vRegra.RtbCBSDeson        :=   Query.FieldByName('rtb_cbs_deson').AsCurrency;
      vRegra.RtbCBSCpresAliq    :=   Query.FieldByName('rtb_cbs_cpres_aliq').AsCurrency;
      vRegra.RtbMonoCBSAliq     :=   Query.FieldByName('rtb_mono_cbs_aliq').AsCurrency;
      vRegra.RtbMonoIBSAliq     :=   Query.FieldByName('rtb_mono_ibs_aliq').AsCurrency;
      vRegra.RtbMonoCBSReten    :=   Query.FieldByName('rtb_mono_cbs_reten').AsCurrency;
      vRegra.RtbMonoIBSReten    :=   Query.FieldByName('rtb_mono_ibs_reten').AsCurrency;
      vRegra.RtbMonoCBSRet      :=   Query.FieldByName('rtb_mono_cbs_ret').AsCurrency;
      vRegra.RtbMonoIBSRet      :=   Query.FieldByName('rtb_mono_ibs_ret').AsCurrency;
      vRegra.RtbMonoCBSDif      :=   Query.FieldByName('rtb_mono_cbs_dif').AsCurrency;
      vRegra.RtbMonoIBSDif      :=   Query.FieldByName('rtb_mono_ibs_dif').AsCurrency;
      vRegra.RtbRegCST          :=   Query.FieldByName('rtb_reg_cst').AsString;
      vRegra.RtbRegClassTrib    :=   Query.FieldByName('rtb_reg_class_trib').AsString;
      vRegra.RtbRegIBSUFAliq    :=   Query.FieldByName('rtb_reg_ibs_uf_aliq').AsCurrency;
      vRegra.RtbRegIBSMunAliq   :=   Query.FieldByName('rtb_reg_ibs_mun_aliq').AsCurrency;
      vRegra.RtbRegCBSAliq      :=   Query.FieldByName('rtb_reg_cbs_aliq').AsCurrency;
      vRegra.RtbISCST           :=   Query.FieldByName('rtb_is_cst').AsString;
      vRegra.RtbISClassTrib     :=   Query.FieldByName('rtb_is_class_trib').AsString;
      vRegra.RtbISAliq          :=   Query.FieldByName('rtb_is_aliq').AsCurrency;
      vRegra.RtbISEspAliq       :=   Query.FieldByName('rtb_is_esp_aliq').AsCurrency;
      vRegra.RtbRegraTributaria :=   Query.FieldByName('rtb_regra_tributaria').AsInteger;
      vRegra.RtbNaturezaOperacao:=   Query.FieldByName('rtb_natureza_operacao').AsInteger;
      vRegra.RtbEstado          :=   Query.FieldByName('rtb_estado').AsInteger;
      vRegra.RtbRegimeDest      :=   Query.FieldByName('rtb_regime_dest').AsString;
      vRegra.RtbZonaFranca      :=   Query.FieldByName('rtb_zona_franca').AsString;

      vRegra.ClassTrib.CtrbCodigo           := Query.FieldByName('CTRB_CODIGO').AsString;
      vRegra.ClassTrib.CtrbDescricao        := Query.FieldByName('CTRB_DESCRICAO').AsString;
      vRegra.ClassTrib.CtrbPercReducaoIBS   := Query.FieldByName('CTRB_PERC_REDUCAO_IBS').AsCurrency;
      vRegra.ClassTrib.CtrbPercReducaoCBS   := Query.FieldByName('CTRB_PERC_REDUCAO_CBS').AsCurrency;
      vRegra.ClassTrib.CtrbReducaoBC        := Query.FieldByName('CTRB_REDUCAO_BC').AsString;
      vRegra.ClassTrib.CtrbTributacaoRegular:= Query.FieldByName('CTRB_TRIBUTACAO_REGULAR').AsString;
      vRegra.ClassTrib.CtrbCreditoPresumido := Query.FieldByName('CTRB_CREDITO_PRESUMIDO').AsString;
      vRegra.ClassTrib.CtrbCST              := Query.FieldByName('CTRB_CST').AsString;

      vRegra.CST.CstCodigo               := Query.FieldByName('CST_CODIGO').AsString;
      vRegra.CST.CstDescricao            := Query.FieldByName('CST_DESCRICAO').AsString;
      vRegra.CST.CstExigeTributacao      := Query.FieldByName('CST_EXIGE_TRIBUTACAO').AsString;
      vRegra.CST.CstReducaoBC            := Query.FieldByName('CST_REDUCAO_BC').AsString;
      vRegra.CST.CstReducaoAliquota      := Query.FieldByName('CST_REDUCAO_ALIQUOTA').AsString;
      vRegra.CST.CstTransferenciaCredito := Query.FieldByName('CST_TRANSFERENCIA_CREDITO').AsString;
      vRegra.CST.CstDiferimento          := Query.FieldByName('CST_DIFERIMENTO').AsString;
      vRegra.CST.CstMonofasica           := Query.FieldByName('CST_MONOFASICA').AsString;

      if not(vRegra.RtbIBSUFAliq > 0) then
        vRegra.RtbIBSUFAliq := Query.FieldByName('est_ibs').AsCurrency;

      if not(vRegra.RtbIBSMunAliq > 0) then
        vRegra.RtbIBSMunAliq := Query.FieldByName('cid_ibs').AsCurrency;

      if not(vRegra.RtbIBSUFRed > 0) then
        vRegra.RtbIBSUFRed := vRegra.ClassTrib.CtrbPercReducaoIBS;

      if not(vRegra.RtbIBSMunRed > 0) then
        vRegra.RtbIBSMunRed := vRegra.ClassTrib.CtrbPercReducaoIBS;

      if not(vRegra.RtbCBSRed > 0) then
        vRegra.RtbCBSRed := vRegra.ClassTrib.CtrbPercReducaoCBS;

      if not(vRegra.RtbRegIBSUFAliq > 0) then
        vRegra.RtbRegIBSUFAliq := Query.FieldByName('est_ibs').AsCurrency;

      if not(vRegra.RtbRegIBSMunAliq > 0) then
        vRegra.RtbRegIBSMunAliq := Query.FieldByName('cid_ibs').AsCurrency;

    end
    else
    begin
      vRegra.RtbID := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vRegra;
end;

constructor TRegraTributariaController.Create;
begin
  Application.CreateForm(TDMRegraTributaria, FDMRegraTributaria);
end;

destructor TRegraTributariaController.Destroy;
begin
  FreeAndNil(FDMRegraTributaria);

  if (Assigned(QryAnterior)) then
    FreeAndNil(QryAnterior);
  inherited;
end;

procedure TRegraTributariaController.FecharQuery;
begin
  FDMRegraTributaria.fdqryLISTA_REGRAS_ESPECIFICAS.Close;
  FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Close;
end;

class procedure TRegraTributariaController.FecharQueryLista;
begin
  DMRegraTributaria.fdqryLISTA_REGRA_TRIBUTARIA.Close;
end;

procedure TRegraTributariaController.FecharQueryLookup;
begin
  TCSTController.FecharQueryPesquisa();
  TCredPresController.FecharQueryPesquisa();
  DMEstado.fdqryPESQUISA_ESTADO.Close;
  UClassNaturezaOperacao.FecharQueryPesquisa;
end;

class procedure TRegraTributariaController.FecharQueryPesquisa;
begin
  DMRegraTributaria.fdqryPESQUISA_REGRA_TRIBUTARIA.Close;
end;

procedure TRegraTributariaController.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vIDAuditoria := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsString;
    vDescAuditoria := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.State in [dsEdit, dsInsert]) then
        FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA;
      UClassAuditoria.AuditarQuery('TB_REGRA_TRIBUTARIA', 'REGRA TRIBUTARIA',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   FDMRegraTributaria.fdtransRegra,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (FDMRegraTributaria.fdtransRegra.Active) then
      FDMRegraTributaria.fdtransRegra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.State in [dsEdit, dsInsert]) then
      FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Cancel;
    if (FDMRegraTributaria.fdtransRegra.Active) then
      FDMRegraTributaria.fdtransRegra.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_REGRA_TRIBUTARIA', vId, False);
  end;
  FecharQuery;
end;

procedure TRegraTributariaController.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  FDMRegraTributaria.fdtransRegra.StartTransaction;
  FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Insert;

    // 3 - Buscar o ultimo sequencial
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_REGRA_TRIBUTARIA', false);
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_STATUS.AsString := 'A';
    pAbertura.pInteger01 := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_ID.AsInteger;
    if (pAbertura.pInteger02 > 0) then
      FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIARTB_REGRA_TRIBUTARIA.AsInteger := pAbertura.pInteger02;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := FDMRegraTributaria.fdtransRegra;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := FDMRegraTributaria.fdqryTB_REGRA_TRIBUTARIA.SQL.Text;
    QryAnterior.ParamByName('rtb_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TRegraTributariaController.RetornarDadosRegraTributaria(pID: Integer; pClassTrib: string = ''): TRegraTributaria;
var
  Query: TFDQuery;
  vRegra: TRegraTributaria;
begin
  vRegra := TRegraTributaria.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegraTributaria.fdtransRegra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('    tb_regra_tributaria.*                                ');
    Query.SQL.Add('from tb_regra_tributaria                                 ');
    Query.SQL.Add('where                                                    ');
    if (pID > 0) then
    begin
      Query.SQL.Add('   (tb_regra_tributaria.rtb_id = :rtb_id)                ');
      Query.ParamByName('rtb_id').AsInteger := pID;
    end;

    if (pClassTrib <> '') then
    begin
      Query.SQL.Add('   (tb_regra_tributaria.rtb_class_trib = :rtb_class_trib) ');
      Query.SQL.Add(' and               ');
      Query.SQL.Add('   (tb_regra_tributaria.rtb_status = ''A'')               ');
      Query.SQL.Add(' and               ');
      Query.SQL.Add('   (coalesce(tb_regra_tributaria.rtb_regra_tributaria, 0) = 0) ');
      Query.ParamByName('rtb_class_trib').AsString := pClassTrib;
    end;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      vRegra.RtbID              :=   Query.FieldByName('rtb_id').AsInteger;
      vRegra.RtbDescricao       :=   Query.FieldByName('rtb_descricao').AsString;
      vRegra.RtbCSTCBSIBS       :=   Query.FieldByName('rtb_cst_cbs_ibs').AsString;
      vRegra.RtbClassTrib       :=   Query.FieldByName('rtb_class_trib').AsString;
      vRegra.RtbIBSUFAliq       :=   Query.FieldByName('rtb_ibs_uf_aliq').AsCurrency;
      vRegra.RtbIBSUFDif        :=   Query.FieldByName('rtb_ibs_uf_dif').AsCurrency;
      vRegra.RtbIBSUFRed        :=   Query.FieldByName('rtb_ibs_uf_red').AsCurrency;
      vRegra.RtbIBSUFDeson      :=   Query.FieldByName('rtb_ibs_uf_deson').AsCurrency;
      vRegra.RtbIBSMunAliq      :=   Query.FieldByName('rtb_ibs_mun_aliq').AsCurrency;
      vRegra.RtbIBSMunDif       :=   Query.FieldByName('rtb_ibs_mun_dif').AsCurrency;
      vRegra.RtbIBSMunRed       :=   Query.FieldByName('rtb_ibs_mun_red').AsCurrency;
      vRegra.RtbIBSMunDeson     :=   Query.FieldByName('rtb_ibs_mun_deson').AsCurrency;
      vRegra.RtbCpresCod        :=   Query.FieldByName('rtb_cpres_cod').AsInteger;
      vRegra.RtbIBSCpresAliq    :=   Query.FieldByName('rtb_ibs_cpres_aliq').AsCurrency;
      vRegra.RtbCBSAliq         :=   Query.FieldByName('rtb_cbs_aliq').AsCurrency;
      vRegra.RtbCBSDif          :=   Query.FieldByName('rtb_cbs_dif').AsCurrency;
      vRegra.RtbCBSRed          :=   Query.FieldByName('rtb_cbs_red').AsCurrency;
      vRegra.RtbCBSDeson        :=   Query.FieldByName('rtb_cbs_deson').AsCurrency;
      vRegra.RtbCBSCpresAliq    :=   Query.FieldByName('rtb_cbs_cpres_aliq').AsCurrency;
      vRegra.RtbMonoCBSAliq     :=   Query.FieldByName('rtb_mono_cbs_aliq').AsCurrency;
      vRegra.RtbMonoIBSAliq     :=   Query.FieldByName('rtb_mono_ibs_aliq').AsCurrency;
      vRegra.RtbMonoCBSReten    :=   Query.FieldByName('rtb_mono_cbs_reten').AsCurrency;
      vRegra.RtbMonoIBSReten    :=   Query.FieldByName('rtb_mono_ibs_reten').AsCurrency;
      vRegra.RtbMonoCBSRet      :=   Query.FieldByName('rtb_mono_cbs_ret').AsCurrency;
      vRegra.RtbMonoIBSRet      :=   Query.FieldByName('rtb_mono_ibs_ret').AsCurrency;
      vRegra.RtbMonoCBSDif      :=   Query.FieldByName('rtb_mono_cbs_dif').AsCurrency;
      vRegra.RtbMonoIBSDif      :=   Query.FieldByName('rtb_mono_ibs_dif').AsCurrency;
      vRegra.RtbRegCST          :=   Query.FieldByName('rtb_reg_cst').AsString;
      vRegra.RtbRegClassTrib    :=   Query.FieldByName('rtb_reg_class_trib').AsString;
      vRegra.RtbRegIBSUFAliq    :=   Query.FieldByName('rtb_reg_ibs_uf_aliq').AsCurrency;
      vRegra.RtbRegIBSMunAliq   :=   Query.FieldByName('rtb_reg_ibs_mun_aliq').AsCurrency;
      vRegra.RtbRegCBSAliq      :=   Query.FieldByName('rtb_reg_cbs_aliq').AsCurrency;
      vRegra.RtbISCST           :=   Query.FieldByName('rtb_is_cst').AsString;
      vRegra.RtbISClassTrib     :=   Query.FieldByName('rtb_is_class_trib').AsString;
      vRegra.RtbISAliq          :=   Query.FieldByName('rtb_is_aliq').AsCurrency;
      vRegra.RtbISEspAliq       :=   Query.FieldByName('rtb_is_esp_aliq').AsCurrency;
      vRegra.RtbRegraTributaria :=   Query.FieldByName('rtb_regra_tributaria').AsInteger;
      vRegra.RtbNaturezaOperacao:=   Query.FieldByName('rtb_natureza_operacao').AsInteger;
      vRegra.RtbEstado          :=   Query.FieldByName('rtb_estado').AsInteger;
      vRegra.RtbRegimeDest      :=   Query.FieldByName('rtb_regime_dest').AsString;
      vRegra.RtbZonaFranca      :=   Query.FieldByName('rtb_zona_franca').AsString;

      vRegra.CST      :=  TCSTController.RetornarDadosCst(vRegra.RtbCSTCBSIBS);
      vRegra.ClassTrib      :=   TClassTribController.RetornarDadosClassTrib(vRegra.RtbClassTrib);
    end
    else
    begin
      vRegra.RtbID := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vRegra;
end;


class function TRegraTributariaController.RetornarDadosRegraTributariaCestaBasica: TRegraTributaria;
begin
  Result := TRegraTributariaController.RetornarDadosRegraTributaria(0, '200003');
end;

class function TRegraTributariaController.RetornarDadosRegraTributariaGas: TRegraTributaria;
begin
  Result := TRegraTributariaController.RetornarDadosRegraTributaria(0, '620006');
end;

class function TRegraTributariaController.RetornarDadosRegraTributariaRestaurante: TRegraTributaria;
begin
  Result := TRegraTributariaController.RetornarDadosRegraTributaria(0, '200047');
end;

{ TRegraTributaria }

constructor TRegraTributaria.Create;
begin
  CST := TCST.Create;
  ClassTrib := TClassTrib.Create;
end;

destructor TRegraTributaria.Destroy;
begin
  FreeAndNil(CST);
  FreeAndNil(ClassTrib);
  inherited;
end;

end.
