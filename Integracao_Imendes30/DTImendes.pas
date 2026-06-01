unit DTImendes;

interface

uses
  System.SysUtils, System.Classes,REST.Types, REST.Client,
  REST.Response.Adapter, System.Generics.Collections, Vcl.Forms;

type TAmbiente = (Homologacao,Producao);
type TRegime = (SimplesNacional,LucroPresumido,LucroReal);

type Tretorno = record
  StatusCode:integer;
  Mensagem:string;
  StatusCodeComp:integer;
  MensagemComp:string;
  RetornoComp:string;
end;

type TRetornoTributos=class
  // Campos existentes - mantidos para compatibilidade
  StatusCode:integer;
  Mensagem:String;
  Codigo:string;
  Descricao:string;
  Ncm:string;
  Cest:string;
  CodAnp:string;
  CstPisCofins:string;
  AliqPis:Extended;
  AliqCofins:Extended;
  ReducaoAliqICMS:Extended;
  CodEFD:string;
  CstIPI:string;
  AliqIPI:Extended;
  Cst:string;
  AliqICMS:Extended;
  Fcp:Extended;
  CFOPVenda:string;
  CFOPCompra:string;
  AmpLegal:String;
  CodBeneficio : string;
  InicioVigencia : string;
  FimVigencia : string;
  IVA : Extended;
  CSOSN : string;

  // Novos campos do JSON - PIS/COFINS
  CstPisCofinsSai:string;
  CstPisCofinsEnt:string;
  NriPisCofins:string;
  AmpLegalPisCofins:string;
  DtVigIniPisCofins:string;
  DtVigFimPisCofins:string;

  // Novos campos do JSON - IPI
  CstIPIEnt:string;
  CodEnqIPI:string;
  ExIPI:string;

  // Novos campos do JSON - CBS
  CBS_cClassTrib:string;
  CBS_descrcClassTrib:string;
  CBS_cst:string;
  CBS_descrCST:string;
  CBS_aliquota:Extended;
  CBS_reducao:Extended;
  CBS_reducaoBcCBS:Extended;
  CBS_ampLegal:string;
  CBS_dtVigIni:string;
  CBS_dtVigFim:string;

  // Novos campos do JSON - REGRA (campos adicionais)
  RegraUF:string;
  RegraExcecao:integer;
  PICMSPDVRegra:Extended;
  SimbPDVRegra:string;
  ReducaoBCICMSST:Extended;
  AliqICMSST:Extended;
  PDifer:Extended;
  Antecipado:string;
  Desonerado:string;
  ICMSDeson:Extended;
  PICMSEfet:Extended;
  PRedBCEfet:Extended;
  PercIsencao:Extended;
  ESTDFinalidade:string;
  DtVigIniRegra:string;
  DtVigFimRegra:string;
  IndicDeduzDesonerado:string;

  // Novos campos do JSON - IBS (dentro de regra)
  IBS_cClassTrib:string;
  IBS_descrcClassTrib:string;
  IBS_cst:string;
  IBS_descrCST:string;
  IBS_ibsUF:Extended;
  IBS_ibsMun:Extended;
  IBS_reducaoaliqIBS:Extended;
  IBS_reducaoBcIBS:Extended;
  IBS_ampLegal:string;
  IBS_dtVigIni:string;
  IBS_dtVigFim:string;

  // Campos adicionais do grupo
  Lista:string;
  Tipo:string;

  // Novos campos - ISS (Imposto Sobre Servi�os) - se existir
  ISS_cClassTrib:string;
  ISS_descrcClassTrib:string;
  ISS_cst:string;
  ISS_descrCST:string;
  ISS_aliquota:Extended;
  ISS_reducao:Extended;
  ISS_ampLegal:string;
  ISS_dtVigIni:string;
  ISS_dtVigFim:string;

  PesqPeloIMendes:string;
  codBenef:string;
  CstIPISai:string;
  ReducaoBcIcms:Extended;
end;

type TRetornoCabecalho = class
  CNPJ:string;
  CNAE:string;
  CNAESecundario:string;
  FabricacaoPropria:string;
  CRT:integer;
  CodFaixa:integer;
  Ambiente:integer;
  Dia:integer;
  Mes:integer;
  Ano:integer;
  DataHora:string;
  ProdEnv:integer;
  ProdRet:integer;
  ComportamentosParceiro:string;
  ComportamentosCliente:string;
  Transacao:string;
  Mensagem:string;
  AcesPrimeiro:string;
  AcesExpirar:string;
  Versao:string;
  Municipio:string;
  Duracao:string;
end;

type TRetornoConsulta = class
  ProdutosPendentes_Interno:integer;
  ProdutosPendentes_EAN:integer;
  ProdutosPendentes_Devolvidos:integer;
  ProdutosPendentes_DataInicio:TDate;
  ProdutosPendentes_DataUltConsumo:TDate;

  Requisicoes:Integer;
  Enviados:Integer;
  Retornados:integer;
end;

type TRetornoProdDevovido = class
  Dev_ID:string;
  Dev_Codigo:string;
  Dev_Descricao:string;
  Dev_dtinclusao:TDate;
  Dev_dtdevolucao:tdate;
  Dev_motivo:string;
end;

type TRetornoAlterados = class
    Retornados:integer;
    Codigo:string;
    dtultcons:TDate;
    dtrev:TDate;
end;

type TRetornaProdutos = class
    ProdutosRetornados:Integer;
    id:string;
    descricao:string;
    Ean:string;
end;

const
 Url_Consulta      = 'http://consultatributos.com.br:8080/api/v1/public/RegrasFiscais';
 Url_Stratus       = 'http://consultatributos.com.br:8080/api/v1/public/GetStatusCliente/{cnpj}';
 Url_ConsultaDados = 'http://consultatributos.com.br:8080/api/v1/public/EnviaRecebeDados';

type
  TDTImendes = class(TComponent)
  private
    FCNAE: string;
    FCNPJ: string;
    FUF: string;
    FSenha: string;
    FAmbiente: TAmbiente;
    FLogin: string;
    FRegime: TRegime;
    FRegimeEspecial: string;
    FContribuinte: string;
    FCodFaixa: string;
    FCRT: string;
    FCaminhoLog: string;
    FGravaLog: Boolean;
    FRegimeTrib: string;

    procedure setCNAE(const Value: string);
    procedure setCNPJ(const Value: string);
    procedure setUF(const Value: string);
    procedure setAmbiente(const Value: TAmbiente);
    procedure setLogin(const Value: string);
    procedure setSenha(const Value: string);
    procedure setRegime(const Value: TRegime);
    procedure setCodfaixa(const Value: string);
    procedure setCRT(const Value: string);
    procedure setCaminhoLog(const Value: string);
    procedure Log(Mensagem:string);
    procedure JsonEnvioRecebimento(Tipo:Integer; JSON: string);
    procedure setGravaLog(const Value: Boolean);
    procedure setRegimeTrib(const Value: string);
    procedure setRegimeEspecial(const Value: string);protected
  public
    Retorno:Tretorno;
    RetornoTributos:TList<TRetornoTributos>;
    RetornoConsulta:TList<TRetornoConsulta>;
    RetornoProdDevolvido:TList<TRetornoProdDevovido>;
    RetornaAlterados:TList<TRetornoAlterados>;
    RetornaProdutos:TList<TRetornaProdutos>;
    RetornoCabecalho:TRetornoCabecalho;
    function ConsultaStatusCliente:Tretorno;
    function ConsultaTributos(CodigoDescricao: Tstringlist): TRetornoTributos;
    function ConsultaTributosEmLote(CodigoDescricao:Tstringlist):TRetornoTributos;
    function ConsultaHistoricodeAcessos:TRetornoConsulta;
    function RemoveDevolvidos(IdsDosProdutos:TStringList):Tretorno;
    function AlteraDados:TRetornoAlterados;
    function ListaProdutos(Descricao, Tipo: string): TRetornaProdutos;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property CNPJ:string read FCNPJ write setCNPJ;
    property CNAE:string read FCNAE write setCNAE;
    property UF:string read FUF write setUF;
    property Login:string read FLogin write setLogin;
    property Senha:string read FSenha write setSenha;
    property Ambiente:TAmbiente read FAmbiente write setAmbiente;
    property RegimeTributario:TRegime read FRegime write setRegime;
    property CRT:string read FCRT write setCRT;
    property CodFaixa:string read FCodFaixa write setCodfaixa;
    property GravaLog:Boolean read FGravaLog write setGravaLog;
    property CaminhoLog:string read FCaminhoLog write setCaminhoLog;

    procedure setContribuinte(const Value: string);
    property RegimeTrib:string read FRegimeTrib write setRegimeTrib;
    property RegimeEspecial:string read FRegimeEspecial write setRegimeEspecial;
    property TipoContribuinte:string read FContribuinte write setContribuinte;

  end;

procedure Register;

implementation

uses
  System.JSON, UClassGlobal;

procedure Register;
begin
  RegisterComponents('DT Inovacao', [TDTImendes]);
end;

{ TDTImendes }

{ TDTImendes }

function TDTImendes.AlteraDados: TRetornoAlterados;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornoAlterados;
  retProd:TRetornoProdDevovido;
  Json,Resumo,DetalheObj,ProdDevolvidoOBJ:TJSONObject;
  Detalhes,ProdDevolvido:TJSONArray;
  I:Integer;
  vData:string;
begin
   vBody :=
   '{' +
   '  "nomeServico": "ALTERADOS",' +
   '  "dados": "' + CNPJ + '|' + UF + '|"' +
   '}';
    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_ConsultaDados;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);
          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornaAlterados) then
       FreeAndNil(RetornaAlterados);

       RetornaAlterados      := TList<TRetornoAlterados>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp :=  Request.Response.StatusCode;
       Retorno.MensagemComp   := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       if Request.Response.StatusCode = 200 then
       begin
             Retorno.StatusCode :=  Request.Response.StatusCode;
             Retorno.Mensagem   :=  Request.Response.JSONText;

             Json          := TJSONObject.ParseJSONValue(Request.Response.Content) as TJSONObject;

             Resumo        := Json.GetValue<TJSONObject>('cabecalho') as TJSONObject;
             Detalhes      := Json.GetValue<TJSONArray>('produto') as TJSONArray;

             for I := 0 to Pred(Detalhes.Count) do
             begin
                    DetalheObj := Detalhes.Items[I] as TJsonObject;

                    ret := TRetornoAlterados.Create;
                    ret.Retornados := StrToInt( Resumo.Values['produtosRetornados'].Value );
                    vdata          := Copy( DetalheObj.Values['dtultcons'].Value,9,2) + '/' + Copy( DetalheObj.Values['dtultcons'].Value,6,2) + '/' + Copy( DetalheObj.Values['dtultcons'].Value,1,4);
                    ret.dtultcons  := StrToDate(vdata);
                    vdata          := Copy( DetalheObj.Values['dtrev'].Value,9,2) + '/' + Copy( DetalheObj.Values['dtrev'].Value,6,2) + '/' + Copy( DetalheObj.Values['dtrev'].Value,1,4);
                    ret.dtrev      := StrToDate(vdata);
                    ret.Codigo     := DetalheObj.Values['codigo'].Value;

                    RetornaAlterados.Add(ret);
             end;
       end else
       begin
            Retorno.StatusCode :=  Request.Response.StatusCode;
            Retorno.Mensagem   :=  Request.Response.JSONText;
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;
end;

function TDTImendes.ConsultaHistoricodeAcessos: TRetornoConsulta;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornoConsulta;
  retProd:TRetornoProdDevovido;
  Json,Resumo,DetalheObj,ProdDevolvidoOBJ:TJSONObject;
  Detalhes,ProdDevolvido:TJSONArray;
  I:Integer;
  vData:string;
begin
   vBody :=
   '{' +
   '  "nomeServico": "HISTORICOACESSO",' +
   '  "dados": "' + CNPJ + '"' +
   '}';
    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_ConsultaDados;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);
          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornoConsulta) then
       FreeAndNil(RetornoConsulta);

       if Assigned(RetornoProdDevolvido) then
       FreeAndNil(RetornoProdDevolvido);

       RetornoConsulta      := TList<TRetornoConsulta>.Create;
       RetornoProdDevolvido := TList<TRetornoProdDevovido>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp := Request.Response.StatusCode;
       Retorno.MensagemComp   := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       if Request.Response.StatusCode = 200 then
       begin
             ret := TRetornoConsulta.Create;
             Retorno.StatusCode :=  Request.Response.StatusCode;
             Retorno.Mensagem   :=  Request.Response.JSONText;

             Json          := TJSONObject.ParseJSONValue(Request.Response.Content) as TJSONObject;

             Resumo        := Json.GetValue<TJSONObject>('resumo') as TJSONObject;
             Detalhes      := Json.GetValue<TJSONArray>('detalhes') as TJSONArray;
             ProdDevolvido := Json.GetValue<TJSONArray>('prodDevolvidos') as TJSONArray;

             ret.ProdutosPendentes_Interno        := StrToInt( Resumo.Values['produtosPendentes_Interno'].Value );
             ret.ProdutosPendentes_EAN            := StrToInt( Resumo.Values['produtosPendentes_EAN'].Value );
             ret.ProdutosPendentes_Devolvidos     := StrToInt( Resumo.Values['produtosPendentes_Devolvidos'].Value );
             TRY
             try
             vdata                                := Copy( Resumo.Values['dataPrimeiroConsumo'].Value,9,2) + '/' + Copy( Resumo.Values['dataPrimeiroConsumo'].Value,6,2) + '/' + Copy( Resumo.Values['dataPrimeiroConsumo'].Value,1,4);
             except
             vdata                                := FormatDateTime('DD/MM/YYYY',Date);
             end;
             FINALLY

             END;
             TRY
                TRY
                  ret.ProdutosPendentes_DataInicio     := StrTodate(vdata );
                except
                  ret.ProdutosPendentes_DataInicio     := Date;
                END;
             FINALLY

             END;
             TRY
             TRY
             vdata                                := Copy( Resumo.Values['dataUltimoConsumo'].Value,9,2) + '/' + Copy( Resumo.Values['dataUltimoConsumo'].Value,6,2) + '/' + Copy( Resumo.Values['dataUltimoConsumo'].Value,1,4);
             EXCEPT
             vdata                                := FormatDateTime('DD/MM/YYYY',Date);
             END;
             FINALLY

             END;
             TRY
                TRY
                  ret.ProdutosPendentes_DataUltConsumo := StrTodate(vdata );
                except
                  ret.ProdutosPendentes_DataUltConsumo := Date;
                END;
             FINALLY

             END;


             for I := 0 to Pred(Detalhes.Count) do
             begin
                    DetalheObj := Detalhes.Items[I] as TJsonObject;

                    ret.Requisicoes := StrToInt( DetalheObj.Values['requisicoes'].Value );
                    ret.Enviados    := StrToInt( DetalheObj.Values['enviados'].Value );
                    ret.Retornados  := StrToInt( DetalheObj.Values['retornados'].Value );
             end;

             RetornoConsulta.Add(ret);

             for I := 0 to Pred(ProdDevolvido.Count) do
             begin
                    ProdDevolvidoOBJ := ProdDevolvido.Items[I] as TJsonObject;
                    retProd := TRetornoProdDevovido.Create;

                    retProd.Dev_ID          := ProdDevolvidoOBJ.Values['id'].Value;
                    retProd.Dev_Codigo      := ProdDevolvidoOBJ.Values['codigo'].Value;
                    retProd.Dev_Descricao   := ProdDevolvidoOBJ.Values['descricao'].Value;
                    vdata                   := Copy( ProdDevolvidoOBJ.Values['dtinclusao'].Value,9,2) + '/' + Copy( ProdDevolvidoOBJ.Values['dtinclusao'].Value,6,2) + '/' + Copy( ProdDevolvidoOBJ.Values['dtinclusao'].Value,1,4);
                    retProd.Dev_dtinclusao  := StrToDate(vdata);
                    vdata                   := Copy( ProdDevolvidoOBJ.Values['dtdevolucao'].Value,9,2) + '/' + Copy( ProdDevolvidoOBJ.Values['dtdevolucao'].Value,6,2) + '/' + Copy( ProdDevolvidoOBJ.Values['dtdevolucao'].Value,1,4);
                    retProd.Dev_dtdevolucao := StrToDate(vdata);
                    retProd.Dev_motivo      := ProdDevolvidoOBJ.Values['motivodevolucao'].Value;

                    RetornoProdDevolvido.Add(retProd);
             end;
       end else
       begin
            Retorno.StatusCode :=  Request.Response.StatusCode;
            Retorno.Mensagem   :=  Request.Response.JSONText;
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;
end;

function TDTImendes.ConsultaStatusCliente: Tretorno;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
begin
    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmGET;
       Request.Client.BaseURL := Url_Stratus;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);
          AddUrlSegment('cnpj', CNPJ);
       End;
       Try
          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Request.Response.StatusCode = 200 then
       begin
          Retorno.StatusCode :=  Request.Response.StatusCode;
          Retorno.Mensagem   :=  Request.Response.JSONText;
       end else
       begin
          Retorno.StatusCode :=  Request.Response.StatusCode;
          Retorno.Mensagem   :=  Request.Response.JSONText;
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;
end;

function TDTImendes.ConsultaTributos(CodigoDescricao: Tstringlist): TRetornoTributos;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornoTributos;
  Produto,PisCofins,IPI:TJSONObject;
  Grupo,Item,Regra:TJSONArray;
  ItemObj,RegraObj:TJSONObject;
  I,X:integer;
  vConst1,vConst2,vConst3:string;
  Quebra:TStringList;
  vTipoIMendes: String;
begin
 if FAmbiente = Homologacao then
  begin
  vConst1 :=  ' { ' +
              ' "cabecalho": { ' +
              ' "cnpj": "'+ CNPJ + '", ' +
              ' "cnae": "'+ CNAE + '", ' +
              ' "crt": "'+ CRT + '", ' +
              ' "regimeEspecial": "'+ RegimeEspecial + '", ' +
              ' "codFaixa": "'+ CodFaixa +'", ' +
              ' "regimeTrib": "'+ RegimeTrib +'", ' +
              ' "contribuinte": "'+ TipoContribuinte +'", ' +
              ' "amb": 1 ' +
              ' }, ' +
              ' "uf": ["'+ UF +'"], ';
  end else begin
  vConst1 :=  ' { ' +
              ' "cabecalho": { ' +
              ' "cnpj": "'+ CNPJ + '", ' +
              ' "cnae": "'+ CNAE + '", ' +
              ' "crt": "'+ CRT + '", ' +
              ' "regimeEspecial": "'+ RegimeEspecial + '", ' +
              ' "codFaixa": "'+ CodFaixa +'", ' +
              ' "regimeTrib": "'+ RegimeTrib +'", ' +
              ' "contribuinte": "'+ TipoContribuinte +'", ' +
              ' "amb": 2 ' +
              ' }, ' +
              ' "uf": ["'+ UF +'"], ';
  end;
  for I := 0 to Pred(CodigoDescricao.Count) do
    begin
      Quebra := TStringList.Create;
      ExtractStrings(['|'],[ ],Pchar(CodigoDescricao[i]),Quebra);
      if i = 0 then
      begin
        try
          vTipoIMendes := Quebra[4];
          vTipoIMendes := 'S';
        except
          vTipoIMendes := 'N';
        end;

        if (vTipoIMendes = 'S') then
        begin
          vConst2 := ' "produto": [{ ' +
                     ' "codigo": "' + Quebra[0] +  '", ' +
                     ' "codIMendes": "' + Quebra[1] +  '", ' +
                     ' "descricao": "' + Quebra[2] + '", ' +
                     ' "refeicao": "' + Quebra[3] + '", ' +
                     ' "tipocodigo": "' + Quebra[4] + '" ' +
                     ' }';
        end
        else
        begin
          vConst2 := ' "produto": [{ ' +
                     ' "codigo": "' + Quebra[0] +  '", ' +
                     ' "descricao": "' + Quebra[1] + '", ' +
                     ' "refeicao": "' + Quebra[2] + '", ' +
                     ' "tipocodigo": "' + Quebra[3] + '" ' +
                     ' }';
        end;
      end
      else
      begin
        if (vTipoIMendes = 'S') then
        begin
          vConst2 := ' "produto": [{ ' +
                     ' "codigo": "' + Quebra[0] +  '", ' +
                     ' "codIMendes": "' + Quebra[1] +  '", ' +
                     ' "descricao": "' + Quebra[2] + '", ' +
                     ' "refeicao": "' + Quebra[3] + '", ' +
                     ' "tipocodigo": "' + Quebra[4] + '" ' +
                     ' }';
        end
        else
        begin
          vConst2 := ' "produto": [{ ' +
                     ' "codigo": "' + Quebra[0] +  '", ' +
                     ' "descricao": "' + Quebra[1] + '", ' +
                     ' "refeicao": "' + Quebra[2] + '", ' +
                     ' "tipocodigo": "' + Quebra[3] + '" ' +
                     ' }';
        end;
      end;
      Quebra.Free;
    end;
    vConst3 :=  '] } ';
    vBody   :=  vConst1 + vConst2 + vConst3;

    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_Consulta;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);

          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          if FGravaLog then
              JsonEnvioRecebimento(1, vBody );

          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornoTributos) then
         FreeAndNil(RetornoTributos);

       RetornoTributos := TList<TRetornoTributos>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp := Request.Response.StatusCode;
       Retorno.MensagemComp := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       Log(Retorno.MensagemComp +
           sLineBreak +
           Retorno.RetornoComp);

       if Request.Response.StatusCode = 200 then
       begin
             if FGravaLog then
              JsonEnvioRecebimento(2, Request.Response.Content );

             Produto   := TJSONObject.ParseJSONValue(Request.Response.Content) as TJSONObject;

             // Captura dados do cabe�alho
             var Cabecalho: TJSONObject;
             if Produto.TryGetValue<TJSONObject>('cabecalho', Cabecalho) then
             begin
                RetornoCabecalho.CNPJ := Cabecalho.Values['cnpj'].Value;
                RetornoCabecalho.CNAE := Cabecalho.Values['cnae'].Value;

                if not Cabecalho.Values['cnaeSecundario'].Null then
                   RetornoCabecalho.CNAESecundario := Cabecalho.Values['cnaeSecundario'].Value;

                if not Cabecalho.Values['fabricacaoPropria'].Null then
                   RetornoCabecalho.FabricacaoPropria := Cabecalho.Values['fabricacaoPropria'].Value;

                RetornoCabecalho.CRT := StrToIntDef(Cabecalho.Values['crt'].Value, 0);
                RetornoCabecalho.CodFaixa := StrToIntDef(Cabecalho.Values['codFaixa'].Value, 0);
                RetornoCabecalho.Ambiente := StrToIntDef(Cabecalho.Values['amb'].Value, 0);
                RetornoCabecalho.Dia := StrToIntDef(Cabecalho.Values['dia'].Value, 0);
                RetornoCabecalho.Mes := StrToIntDef(Cabecalho.Values['mes'].Value, 0);
                RetornoCabecalho.Ano := StrToIntDef(Cabecalho.Values['ano'].Value, 0);
                RetornoCabecalho.DataHora := Cabecalho.Values['dthr'].Value;
                RetornoCabecalho.ProdEnv := StrToIntDef(Cabecalho.Values['prodEnv'].Value, 0);
                RetornoCabecalho.ProdRet := StrToIntDef(Cabecalho.Values['prodRet'].Value, 0);
                RetornoCabecalho.ComportamentosParceiro := Cabecalho.Values['comportamentosParceiro'].Value;
                RetornoCabecalho.ComportamentosCliente := Cabecalho.Values['comportamentosCliente'].Value;
                RetornoCabecalho.Transacao := Cabecalho.Values['transacao'].Value;
                RetornoCabecalho.Mensagem := Cabecalho.Values['mensagem'].Value;
                RetornoCabecalho.AcesPrimeiro := Cabecalho.Values['aces_primeiro'].Value;
                RetornoCabecalho.AcesExpirar := Cabecalho.Values['aces_expirar'].Value;
                RetornoCabecalho.Versao := Cabecalho.Values['versao'].Value;

                if not Cabecalho.Values['municipio'].Null then
                   RetornoCabecalho.Municipio := Cabecalho.Values['municipio'].Value;

                RetornoCabecalho.Duracao := Cabecalho.Values['duracao'].Value;
             end;

             Grupo     := Produto.GetValue<TJSONArray>('grupo') as TJSONArray;
             for I := 0 to pred(Grupo.Count) do
              begin
                   Produto   := Grupo.Items[I] as TJsonObject;

                   PisCofins := Produto.GetValue<TJSONObject>('piscofins') as TJSONObject;
                   IPI       := Produto.GetValue<TJSONObject>('ipi') as TJSONObject;
                   Regra     := Produto.GetValue<TJSONArray>('regra') as TJSONArray;
//                   Item      := Produto.GetValue<TJSONArray>('produto') as TJSONArray;
                   // ALTERADO CODIGO UP
                   if (vTipoIMendes = 'S') then
                     Item      := Produto.GetValue<TJSONArray>('codIMendes') as TJSONArray
                   else
                     Item      := Produto.GetValue<TJSONArray>('produto') as TJSONArray;

                   for x := 0 to pred(Item.Count) do
                   begin
                         RegraObj         := Regra.Items[0] as TJSONObject;
                         ret              := TRetornoTributos.Create;

                         // Campos existentes - mantidos
                         ret.StatusCode      := Request.Response.StatusCode;
                         ret.Mensagem        := Request.Response.Content;
                         ret.Codigo          := Item.Items[x].Value;
                         ret.Ncm             := Produto.Values['ncm'].Value.Replace('.','');
                         ret.Cest            := Produto.Values['cest'].Value.Replace('.','');

                         if (ret.Cest = '9999999') then
                           ret.Cest := '';

                         ret.Descricao       := '';
                         ret.CodEFD          := PisCofins.Values['nri'].Value;
                         ret.CstIPI          := IPI.Values['cstSai'].Value;
                         ret.AliqIPI         := StrToFloat(IPI.Values['aliqIPI'].Value.Replace('.',','));
                         ret.Cst             := RegraObj.Values['cst'].Value;
                         ret.AliqICMS        := StrToFloat(RegraObj.Values['aliqicms'].Value.Replace('.',','));

                         //Quando tá marcado na empresa pra atualizar quando tem redução
                         if (TGlobal.GetInstance.EmpiMendesReducaoBcICMS = 'S') then
                         begin
                           ret.Cst             := '00';
                           ret.AliqICMS        := StrToFloat(RegraObj.Values['pICMSPDV'].Value.Replace('.',','));
                         end;

                         ret.Fcp             := StrToFloat(RegraObj.Values['fcp'].Value.Replace('.',','));
                         ret.CFOPVenda       := RegraObj.Values['cfopVenda'].Value;
                         ret.CFOPCompra      := RegraObj.Values['cfopCompra'].Value;
                         ret.ReducaoBcIcms := StrToFloat( RegraObj.Values['reducaobcicms'].Value.Replace('.',',') );
                         ret.AmpLegal        := RegraObj.Values['ampLegal'].Value.Replace('''','');
                         ret.NriPisCofins    := PisCofins.Values['nri'].Value;

                         //Pis/Cofins
                         if FRegime =  SimplesNacional then
                         begin
                           if PisCofins.Values['cstSai'].Value = '01' then
                             ret.CstPisCofinsSai := '49'
                           else
                           if (PisCofins.Values['cstSai'].Value = '06') then
                           begin
                             if not(ret.CodEFD = '918') then
                               ret.CstPisCofinsSai := '49'
                             else
                               ret.CstPisCofinsSai := '06';
                           end
                           else
                             ret.CstPisCofinsSai := PisCofins.Values['cstSai'].Value;
                         end
                         else
                           ret.CstPisCofinsSai := PisCofins.Values['cstSai'].Value;

                         //******************************************************************************************************

                         // Novos campos - Grupo (produto)
                         ret.Lista           := Produto.Values['lista'].Value;
                         ret.Tipo            := Produto.Values['tipo'].Value;
                         ret.CodAnp          := Produto.Values['codanp'].Value;

                         // Novos campos - PIS/COFINS
                         ret.CstPisCofinsEnt    := PisCofins.Values['cstEnt'].Value;
                         ret.AmpLegalPisCofins  := PisCofins.Values['ampLegal'].Value;
                         ret.DtVigIniPisCofins  := PisCofins.Values['dtVigIni'].Value;

                         if not PisCofins.Values['dtVigFin'].Null then
                            ret.DtVigFimPisCofins := PisCofins.Values['dtVigFin'].Value
                         else
                            ret.DtVigFimPisCofins := '';

                         // Novos campos - IPI
                         ret.CstIPIEnt := IPI.Values['cstEnt'].Value;
                         ret.CodEnqIPI := IPI.Values['codenq'].Value;
                         ret.ExIPI     := IPI.Values['ex'].Value;

                         // Novos campos - CBS (se existir)
                         var CBS: TJSONObject;
                         if Produto.TryGetValue<TJSONObject>('cbs', CBS) then
                         begin
                            ret.CBS_cClassTrib       := CBS.Values['cClassTrib'].Value;
                            ret.CBS_descrcClassTrib  := CBS.Values['descrcClassTrib'].Value;
                            ret.CBS_cst              := CBS.Values['cst'].Value;
                            ret.CBS_descrCST         := CBS.Values['descrCST'].Value;
                            ret.CBS_aliquota         := StrToFloat(CBS.Values['aliquota'].Value.Replace('.',','));
                            ret.CBS_reducao          := StrToFloat(CBS.Values['reducao'].Value.Replace('.',','));
                            ret.CBS_reducaoBcCBS     := StrToFloat(CBS.Values['reducaoBcCBS'].Value.Replace('.',','));
                            ret.CBS_ampLegal         := CBS.Values['ampLegal'].Value;
                            ret.CBS_dtVigIni         := CBS.Values['dtVigIni'].Value;
                            ret.CBS_dtVigFim         := CBS.Values['dtVigFin'].Value;
                         end;

                         // Novos campos - REGRA
                         ret.RegraUF              := RegraObj.Values['uf'].Value;
                         ret.RegraExcecao         := StrToInt(RegraObj.Values['excecao'].Value);
                         ret.PICMSPDVRegra        := StrToFloat(RegraObj.Values['pICMSPDV'].Value.Replace('.',','));
                         ret.SimbPDVRegra         := RegraObj.Values['simbPDV'].Value;
                         ret.CSOSN                := RegraObj.Values['csosn'].Value;
                         ret.ReducaoBCICMSST      := StrToFloat(RegraObj.Values['reducaobcicmsst'].Value.Replace('.',','));
                         ret.AliqICMSST           := StrToFloat(RegraObj.Values['aliqicmsst'].Value.Replace('.',','));
                         ret.IVA                  := StrToFloat(RegraObj.Values['iva'].Value.Replace('.',','));
                         ret.CodBeneficio         := RegraObj.Values['codBenef'].Value;
                         ret.PDifer               := StrToFloat(RegraObj.Values['pDifer'].Value.Replace('.',','));
                         ret.Antecipado           := RegraObj.Values['antecipado'].Value;
                         ret.Desonerado           := RegraObj.Values['desonerado'].Value;
                         ret.ICMSDeson            := StrToFloat(RegraObj.Values['icmsdeson'].Value.Replace('.',','));
                         // ALTERADO CODIGO UP
                         try
                           ret.PICMSEfet            := StrToFloatDef(RegraObj.Values['pICMSEfet'].Value.Replace('.',','), 0);
                           ret.PRedBCEfet           := StrToFloatDef(RegraObj.Values['pRedBCEfet'].Value.Replace('.',','), 0);
                           ret.PercIsencao          := StrToFloatDef(RegraObj.Values['percIsencao'].Value.Replace('.',','), 0);
                         except
                           //
                         end;
                         ret.ESTDFinalidade       := RegraObj.Values['estd_finalidade'].Value;
                         ret.DtVigIniRegra        := RegraObj.Values['dtVigIni'].Value;
                         ret.DtVigFimRegra        := RegraObj.Values['dtVigFin'].Value;
                         ret.InicioVigencia       := RegraObj.Values['dtVigIni'].Value;
                         ret.FimVigencia          := RegraObj.Values['dtVigFin'].Value;
                         ret.IndicDeduzDesonerado := RegraObj.Values['IndicDeduzDesonerado'].Value;

                         // Novos campos - IBS (dentro de regra)
                         var IBS: TJSONObject;
                          if RegraObj.TryGetValue<TJSONObject>('ibs', IBS) then
                          begin
                            ret.IBS_cClassTrib      := IBS.Values['cClassTrib'].Value;
                            ret.IBS_descrcClassTrib := IBS.Values['descrcClassTrib'].Value;
                            ret.IBS_cst             := IBS.Values['cst'].Value;
                            ret.IBS_descrCST        := IBS.Values['descrCST'].Value;
                            ret.IBS_ibsUF           := StrToFloat(IBS.Values['ibsUF'].Value.Replace('.',','));
                            ret.IBS_ibsMun          := StrToFloat(IBS.Values['ibsMun'].Value.Replace('.',','));
                            ret.IBS_reducaoaliqIBS  := StrToFloat(IBS.Values['reducaoaliqIBS'].Value.Replace('.',','));
                            ret.IBS_reducaoBcIBS    := StrToFloat(IBS.Values['reducaoBcIBS'].Value.Replace('.',','));
                            ret.IBS_ampLegal        := IBS.Values['ampLegal'].Value;
                            ret.IBS_dtVigIni        := IBS.Values['dtVigIni'].Value;
                            ret.IBS_dtVigFim        := IBS.Values['dtVigFin'].Value;
                         end;

                         if FRegime =  SimplesNacional then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                 ret.CstPisCofins := '49';
                             end
                             else
                             if PisCofins.Values['cstSai'].Value = '06' then
                             begin
                                 ret.CstPisCofins := '49';
                             end
                             else
                             begin
                                 ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                             end;
                             ret.AliqPis      := 0;
                             ret.AliqCofins   := 0;
                         end
                         else
                         if FRegime = LucroPresumido then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := 0.65;
                                   ret.AliqCofins   := 3.00;
                             end
                             else
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := StrToFloat(PisCofins.Values['aliqPIS'].Value.Replace('.',','));
                                   ret.AliqCofins   := StrToFloat(PisCofins.Values['aliqCOFINS'].Value.Replace('.',','));
                             end;
                         end
                         else
                         if FRegime = LucroReal then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := 1.65;
                                   ret.AliqCofins   := 7.60;
                             end
                             else
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := StrToFloat(PisCofins.Values['aliqPIS'].Value.Replace('.',','));
                                   ret.AliqCofins   := StrToFloat(PisCofins.Values['aliqCOFINS'].Value.Replace('.',','));
                             end;
                         end;

                         RetornoTributos.Add(ret);
                   end;
              end;
       end else
       begin

       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;
end;

function TDTImendes.ConsultaTributosEmLote(
  CodigoDescricao: Tstringlist): TRetornoTributos;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornoTributos;
  Produto,PisCofins,IPI:TJSONObject;
  Grupo,Item,Regra:TJSONArray;
  ItemObj,RegraObj:TJSONObject;
  I,X:integer;
  vConst1,vConst2,vConst3:string;
  Quebra:TStringList;
  vTipoIMendes: String;
  jsonValue: TJSONValue;
begin
  if FAmbiente = Homologacao then
  begin
  vConst1 :=  ' { ' +
              ' "cabecalho": { ' +
              ' "cnpj": "'+ CNPJ + '", ' +
              ' "cnae": "'+ CNAE + '", ' +
              ' "crt": "'+ CRT + '", ' +
              ' "regimeEspecial": "'+ FRegimeEspecial + '", ' +
              ' "codFaixa": "'+ CodFaixa +'", ' +
              ' "regimeTrib": "'+ RegimeTrib +'", ' +
              ' "contribuinte": "'+ TipoContribuinte +'", ' +
              ' "amb": 1 ' +
              ' }, ' +
              ' "uf": ["'+ UF +'"], ';
  end
  else
  begin
  vConst1 :=  ' { ' +
              ' "cabecalho": { ' +
              ' "cnpj": "'+ CNPJ + '", ' +
              ' "cnae": "'+ CNAE + '", ' +
              ' "crt": "'+ CRT + '", ' +
              ' "regimeEspecial": "'+ RegimeEspecial + '", ' +
              ' "codFaixa": "'+ CodFaixa +'", ' +
              ' "regimeTrib": "'+ RegimeTrib +'", ' +
              ' "contribuinte": "'+ TipoContribuinte +'", ' +
              ' "amb": 2 ' +
              ' }, ' +
              ' "uf": ["'+ UF +'"], ';
  end;
  for I := 0 to Pred(CodigoDescricao.Count) do
    begin
      Quebra := TStringList.Create;
      ExtractStrings(['|'],[ ],Pchar(CodigoDescricao[i]),Quebra);
      if i = 0 then
      begin
        try
          vTipoIMendes := Quebra[4];
          vTipoIMendes := 'S';
        except
          vTipoIMendes := 'N';
        end;

        if (vTipoIMendes = 'S') then
        begin
          vConst2 := ' "produto": [{ ' +
                     ' "codigo": "' + Quebra[0] +  '", ' +
                     ' "codIMendes": "' + Quebra[1] +  '", ' +
                     ' "descricao": "' + Quebra[2] + '", ' +
                     ' "refeicao": "' + Quebra[3] + '", ' +
                     ' "tipocodigo": "' + Quebra[4] + '" ' +
                     ' }';
        end
        else
        begin
          vConst2 := ' "produto": [{ ' +
                   ' "codigo": "' + Quebra[0] +  '", ' +
                   ' "descricao": "' + Quebra[1] + '", ' +
                   ' "refeicao": "' + Quebra[2] + '", ' +
                   ' "tipocodigo": "' + Quebra[3] + '" ' +
                   ' }';
        end;
      end
      else
      begin
        try
          vTipoIMendes := Quebra[4];
          vTipoIMendes := 'S';
        except
          vTipoIMendes := 'N';
        end;

        if (vTipoIMendes = 'S') then
        begin
          vConst2 := vConst2 + ' ,{ ' +
                              ' "codigo": "' + Quebra[0] +  '", ' +
                              ' "codIMendes": "' + Quebra[1] +  '", ' +
                              ' "descricao": "' + Quebra[2] + '", ' +
                              ' "refeicao": "' + Quebra[3] + '", ' +
                              ' "tipocodigo": "' + Quebra[4] + '" ' +
                              ' }';
        end
        else
        begin
          vConst2 := vConst2 + ' ,{ ' +
                              ' "codigo": "' + Quebra[0] +  '", ' +
                              ' "descricao": "' + Quebra[1] + '", ' +
                              ' "refeicao": "' + Quebra[2] + '", ' +
                              ' "tipocodigo": "' + Quebra[3] + '" ' +
                              ' }';
        end;
      end;
      Quebra.Free;
    end;
    vConst3 :=  '] } ';
    vBody   :=  vConst1 + vConst2 + vConst3;

    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_Consulta;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);

          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          if FGravaLog then
            JsonEnvioRecebimento(1, vBody );

          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornoTributos) then
          FreeAndNil(RetornoTributos);

       RetornoTributos := TList<TRetornoTributos>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp :=  Request.Response.StatusCode;
       Retorno.MensagemComp := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       if Request.Response.StatusCode = 200 then
       begin
             if FGravaLog then
              JsonEnvioRecebimento(2, Request.Response.Content );

             Produto   := TJSONObject.ParseJSONValue(Request.Response.Content) as TJSONObject;
             Grupo     := Produto.GetValue<TJSONArray>('grupo') as TJSONArray;
             for I := 0 to pred(Grupo.Count) do
              begin
                   Application.ProcessMessages;

                   Produto   := Grupo.Items[I] as TJsonObject;

                   PisCofins := Produto.GetValue<TJSONObject>('piscofins') as TJSONObject;
                   IPI       := Produto.GetValue<TJSONObject>('ipi') as TJSONObject;
                   Regra     := Produto.GetValue<TJSONArray>('regra') as TJSONArray;
//                   Item      := Produto.GetValue<TJSONArray>('produto') as TJSONArray;
                   // ALTERADO CODIGO UP
                   jsonValue := Produto.GetValue('codIMendes');
                   if (jsonValue <> nil) and (jsonValue is TJSONArray) then
                   begin
                     vTipoIMendes := 'S';
                     Item      := Produto.GetValue<TJSONArray>('codIMendes') as TJSONArray;
                   end
                   else
                   begin
                     vTipoIMendes := 'N';
                     Item      := Produto.GetValue<TJSONArray>('produto') as TJSONArray;
                   end;
                   for x := 0 to pred(Item.Count) do
                   begin
                         RegraObj            := Regra.Items[0] as TJSONObject;
                         ret                 := TRetornoTributos.Create;

                         // Campos existentes - mantidos
                         ret.StatusCode      := Request.Response.StatusCode;
                         ret.Mensagem        := Request.Response.Content;
                         ret.Codigo          := Item.Items[x].Value;
                         ret.Ncm             := Produto.Values['ncm'].Value.Replace('.','');
                         ret.Cest            := Produto.Values['cest'].Value.Replace('.','');

                         if (ret.Cest = '9999999') then
                           ret.Cest := '';

                         ret.Descricao       := '';
                         ret.CodEFD          := PisCofins.Values['nri'].Value;
                         ret.CstIPI          := IPI.Values['cstSai'].Value;
                         ret.AliqIPI         := StrToFloat(IPI.Values['aliqIPI'].Value.Replace('.',','));
                         ret.Cst             := RegraObj.Values['cst'].Value;
                         ret.AliqICMS        := StrToFloat(RegraObj.Values['aliqicms'].Value.Replace('.',','));

                         //Quando tá marcado na empresa pra atualizar quando tem redução
                         if (TGlobal.GetInstance.EmpiMendesReducaoBcICMS = 'S') then
                         begin
                           ret.Cst             := '00';
                           ret.AliqICMS        := StrToFloat(RegraObj.Values['pICMSPDV'].Value.Replace('.',','));
                         end;

                         ret.Fcp             := StrToFloat(RegraObj.Values['fcp'].Value.Replace('.',','));
                         ret.CFOPVenda       := RegraObj.Values['cfopVenda'].Value;
                         ret.CFOPCompra      := RegraObj.Values['cfopCompra'].Value;
                         ret.ReducaoBcIcms        := StrToFloat( RegraObj.Values['reducaobcicms'].Value.Replace('.',',') );
                         ret.AmpLegal        := RegraObj.Values['ampLegal'].Value.Replace('''','');
                         ret.PesqPeloIMendes := vTipoIMendes; //uso pra saber se foi pesquisado pelo código iMendes

                         // Novos campos - Grupo (produto)
                         ret.Lista           := Produto.Values['lista'].Value;
                         ret.Tipo            := Produto.Values['tipo'].Value;
                         ret.CodAnp          := Produto.Values['codanp'].Value;

                         // Novos campos - PIS/COFINS
                         ret.CstPisCofinsEnt    := PisCofins.Values['cstEnt'].Value;
                         ret.NriPisCofins       := PisCofins.Values['nri'].Value;
                         ret.AmpLegalPisCofins  := PisCofins.Values['ampLegal'].Value;
                         ret.DtVigIniPisCofins  := PisCofins.Values['dtVigIni'].Value;
                         if not PisCofins.Values['dtVigFin'].Null then
                            ret.DtVigFimPisCofins := PisCofins.Values['dtVigFin'].Value
                         else
                            ret.DtVigFimPisCofins := '';

                         //Pis/Cofins
                         if FRegime =  SimplesNacional then
                         begin
                           if PisCofins.Values['cstSai'].Value = '01' then
                             ret.CstPisCofinsSai := '49'
                           else
                           if (PisCofins.Values['cstSai'].Value = '06') then
                           begin
                             if not(ret.CodEFD = '918') then
                               ret.CstPisCofinsSai := '49'
                             else
                               ret.CstPisCofinsSai := '06';
                           end
                           else
                             ret.CstPisCofinsSai := PisCofins.Values['cstSai'].Value;
                         end
                         else
                           ret.CstPisCofinsSai := PisCofins.Values['cstSai'].Value;

                         // Novos campos - IPI
                         ret.CstIPIEnt := IPI.Values['cstEnt'].Value;
                         ret.CodEnqIPI := IPI.Values['codenq'].Value;
                         ret.ExIPI     := IPI.Values['ex'].Value;

                         // Novos campos - CBS (se existir)
                         var CBS: TJSONObject;
                         if Produto.TryGetValue<TJSONObject>('cbs', CBS) then
                         begin
                            ret.CBS_cClassTrib       := CBS.Values['cClassTrib'].Value;
                            ret.CBS_descrcClassTrib  := CBS.Values['descrcClassTrib'].Value;
                            ret.CBS_cst              := CBS.Values['cst'].Value;
                            ret.CBS_descrCST         := CBS.Values['descrCST'].Value;
                            ret.CBS_aliquota         := StrToFloat(CBS.Values['aliquota'].Value.Replace('.',','));
                            ret.CBS_reducao          := StrToFloat(CBS.Values['reducao'].Value.Replace('.',','));
                            ret.CBS_reducaoBcCBS     := StrToFloat(CBS.Values['reducaoBcCBS'].Value.Replace('.',','));
                            ret.CBS_ampLegal         := CBS.Values['ampLegal'].Value;
                            ret.CBS_dtVigIni         := CBS.Values['dtVigIni'].Value;
                            ret.CBS_dtVigFim         := CBS.Values['dtVigFin'].Value;
                         end;

                         // Novos campos - REGRA
                         ret.RegraUF              := RegraObj.Values['uf'].Value;
                         ret.RegraExcecao         := StrToIntDef(RegraObj.Values['excecao'].Value, 0);
                         ret.PICMSPDVRegra        := StrToFloatDef(RegraObj.Values['pICMSPDV'].Value.Replace('.',','), 0);
                         ret.SimbPDVRegra         := RegraObj.Values['simbPDV'].Value;
                         ret.CSOSN                := RegraObj.Values['csosn'].Value;
                         ret.ReducaoBCICMSST      := StrToFloatDef(RegraObj.Values['reducaobcicmsst'].Value.Replace('.',','), 0);
                         ret.AliqICMSST           := StrToFloatDef(RegraObj.Values['aliqicmsst'].Value.Replace('.',','), 0);
                         ret.IVA                  := StrToFloatDef(RegraObj.Values['iva'].Value.Replace('.',','), 0);
                         ret.CodBeneficio         := RegraObj.Values['codBenef'].Value;
                         ret.PDifer               := StrToFloatDef(RegraObj.Values['pDifer'].Value.Replace('.',','), 0);
                         ret.Antecipado           := RegraObj.Values['antecipado'].Value;
                         ret.Desonerado           := RegraObj.Values['desonerado'].Value;
                         ret.ICMSDeson            := StrToFloatDef(RegraObj.Values['icmsdeson'].Value.Replace('.',','), 0);
                         // ALTERADO CODIGO UP
                         try
                           ret.PICMSEfet          := StrToFloatDef(RegraObj.Values['pICMSEfet'].Value.Replace('.',','), 0);
                           ret.PRedBCEfet           := StrToFloatDef(RegraObj.Values['pRedBCEfet'].Value.Replace('.',','), 0);
                           ret.PercIsencao          := StrToFloatDef(RegraObj.Values['percIsencao'].Value.Replace('.',','), 0);
                         except
                           //
                         end;
                         ret.ESTDFinalidade       := RegraObj.Values['estd_finalidade'].Value;
                         ret.DtVigIniRegra        := RegraObj.Values['dtVigIni'].Value;
                         ret.DtVigFimRegra        := RegraObj.Values['dtVigFin'].Value;
                         ret.InicioVigencia       := RegraObj.Values['dtVigIni'].Value;
                         ret.FimVigencia          := RegraObj.Values['dtVigFin'].Value;
                         ret.IndicDeduzDesonerado := RegraObj.Values['IndicDeduzDesonerado'].Value;

                         // Novos campos - IBS (dentro de regra)
                         var IBS: TJSONObject;
                         if RegraObj.TryGetValue<TJSONObject>('ibs', IBS) then
                         begin
                            ret.IBS_cClassTrib      := IBS.Values['cClassTrib'].Value;
                            ret.IBS_descrcClassTrib := IBS.Values['descrcClassTrib'].Value;
                            ret.IBS_cst             := IBS.Values['cst'].Value;
                            ret.IBS_descrCST        := IBS.Values['descrCST'].Value;
                            ret.IBS_ibsUF           := StrToFloat(IBS.Values['ibsUF'].Value.Replace('.',','));
                            ret.IBS_ibsMun          := StrToFloat(IBS.Values['ibsMun'].Value.Replace('.',','));
                            ret.IBS_reducaoaliqIBS  := StrToFloat(IBS.Values['reducaoaliqIBS'].Value.Replace('.',','));
                            ret.IBS_reducaoBcIBS    := StrToFloat(IBS.Values['reducaoBcIBS'].Value.Replace('.',','));
                            ret.IBS_ampLegal        := IBS.Values['ampLegal'].Value;
                            ret.IBS_dtVigIni        := IBS.Values['dtVigIni'].Value;
                            ret.IBS_dtVigFim        := IBS.Values['dtVigFin'].Value;
                         end;

                         if FRegime =  SimplesNacional then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                 ret.CstPisCofins := '49';
                             end
                             else
                             if PisCofins.Values['cstSai'].Value = '06' then
                             begin
                                 ret.CstPisCofins := '49';
                             end
                             else
                             begin
                                 ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                             end;
                             ret.AliqPis      := 0;
                             ret.AliqCofins   := 0;
                         end
                         else
                         if FRegime = LucroPresumido then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := 0.65;
                                   ret.AliqCofins   := 3.00;
                             end
                             else
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := StrToFloat(PisCofins.Values['aliqPIS'].Value.Replace('.',','));
                                   ret.AliqCofins   := StrToFloat(PisCofins.Values['aliqCOFINS'].Value.Replace('.',','));
                             end;
                         end
                         else
                         if FRegime = LucroReal then
                         begin
                             if PisCofins.Values['cstSai'].Value = '01' then
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := 1.65;
                                   ret.AliqCofins   := 7.60;
                             end
                             else
                             begin
                                   ret.CstPisCofins := PisCofins.Values['cstSai'].Value;
                                   ret.AliqPis      := StrToFloat(PisCofins.Values['aliqPIS'].Value.Replace('.',','));
                                   ret.AliqCofins   := StrToFloat(PisCofins.Values['aliqCOFINS'].Value.Replace('.',','));
                             end;
                         end;

                         RetornoTributos.Add(ret);
                   end;
              end;
       end else
       begin
            raise Exception.Create(Request.Response.Content);
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;
end;

constructor TDTImendes.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  RetornoTributos := TList<TRetornoTributos>.Create;
  RetornoConsulta := TList<TRetornoConsulta>.Create;
  RetornoProdDevolvido := TList<TRetornoProdDevovido>.Create;
  RetornaAlterados := TList<TRetornoAlterados>.Create;
  RetornaProdutos := TList<TRetornaProdutos>.Create;
  RetornoCabecalho := TRetornoCabecalho.Create;
end;

destructor TDTImendes.Destroy;
begin
  RetornoTributos.Clear;
  RetornoConsulta.Clear;
  RetornoProdDevolvido.Clear;
  RetornaAlterados.Clear;
  RetornaProdutos.Clear;

  FreeAndNil(RetornoTributos);
  FreeAndNil(RetornoConsulta);
  FreeAndNil(RetornoProdDevolvido);
  FreeAndNil(RetornaProdutos);
  FreeAndNil(RetornaAlterados);
  FreeAndNil(RetornoCabecalho);
  inherited Destroy;
end;

procedure TDTImendes.JsonEnvioRecebimento(Tipo:Integer; JSON: string);
var
  NomeArquivo: string;
  Arquivo: TextFile;
begin
  try
    try
      if GravaLog then
      begin
        if CaminhoLog<>'' then
        begin
          if not DirectoryExists(FCaminhoLog) then
              ForceDirectories(FCaminhoLog);

          if Tipo = 1 then
            NomeArquivo := ChangeFileExt(FCaminhoLog, '\JsonEnviado_'  + FormatDateTime('DD_MM_YYYYhhmmss',Now)+'.json')
          else
            NomeArquivo := ChangeFileExt(FCaminhoLog, '\JsonRecebido_' + FormatDateTime('DD_MM_YYYYhhmmss',Now)+'.json');

          AssignFile(Arquivo, NomeArquivo);
          if FileExists(NomeArquivo) then
            Append(arquivo)
          else
            ReWrite(arquivo);

          try
            WriteLn(arquivo, JSON );
          finally
            CloseFile(arquivo);
          end;
        end;
      end;
    except

    end;
  finally

  end;
end;

function TDTImendes.ListaProdutos(Descricao, Tipo: string): TRetornaProdutos;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornaProdutos;
  retProd:TRetornoProdDevovido;
  Json,Resumo,DetalheObj,ProdDevolvidoOBJ:TJSONObject;
  Detalhes,ProdDevolvido:TJSONArray;
  I:Integer;
  vData:string;
begin
   vBody :=
   '{' +
   '  "nomeServico": "DESCRPRODUTOS",' +
//   '  "dados": "' + FCNPJ + '|' + Descricao + '|"' +
   '  "dados": "' + CNPJ + '|' + Descricao + '|' + Tipo + '"' +
   '}';
    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_ConsultaDados;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login',FLogin);
          AddHeader('senha',FSenha);
          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornaProdutos) then
       FreeAndNil(RetornaProdutos);

       RetornaProdutos      := TList<TRetornaProdutos>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp := Request.Response.StatusCode;
       Retorno.MensagemComp   := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       if Request.Response.StatusCode = 200 then
       begin
         Retorno.StatusCode :=  Request.Response.StatusCode;
         Retorno.Mensagem   :=  Request.Response.JSONText;

         Json          := TJSONObject.ParseJSONValue(Request.Response.Content) as TJSONObject;

         Resumo        := Json.GetValue<TJSONObject>('cabecalho') as TJSONObject;
         Detalhes      := Json.GetValue<TJSONArray>('produto') as TJSONArray;

         for I := 0 to Pred(Detalhes.Count) do
         begin
           DetalheObj := Detalhes.Items[I] as TJsonObject;

           ret := TRetornaProdutos.Create;
           ret.id                 := DetalheObj.Values['id'].Value;
           ret.descricao          := DetalheObj.Values['descricao'].Value;
           ret.Ean                := DetalheObj.Values['ean'].Value;
           ret.ProdutosRetornados := StrToInt( Resumo.Values['produtosRetornados'].Value );

           RetornaProdutos.Add(ret);
         end;
       end
       else
       begin
            Retorno.StatusCode :=  Request.Response.StatusCode;
            Retorno.Mensagem   :=  Request.Response.JSONText;
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;

end;

procedure TDTImendes.Log(Mensagem: string);
var
  NomeArquivo: string;
  Arquivo: TextFile;
begin
    try
        try
           if GravaLog then
           begin
                if CaminhoLog<>'' then
                begin
                    if not DirectoryExists(FCaminhoLog) then
                        ForceDirectories(FCaminhoLog);
                    NomeArquivo := ChangeFileExt(FCaminhoLog, '\LogImendes_' + FormatDateTime('DD_MM_YYYY',Date)+'.log');
                    AssignFile(Arquivo, NomeArquivo);
                    if FileExists(NomeArquivo) then
                      Append(arquivo)
                    else
                      ReWrite(arquivo);
                    try
                      WriteLn(arquivo, 'Data: '+ DateTimeToStr(Now));
                      WriteLn(arquivo, 'Erro: ' + Mensagem );
                      WriteLn(arquivo, '------------------------------------------- ');
                    finally
                      CloseFile(arquivo);
                    end;
                end;
           end;
        except
        end;
    finally
    end;
end;

function TDTImendes.RemoveDevolvidos(IdsDosProdutos: TStringList): Tretorno;
var
  Request: TRESTRequest;
  RestClient: TRESTClient;
  RestAdapter:TRESTResponseDataSetAdapter;
  RestResponse1:TRESTResponse;
  vBody:string;
  ret:TRetornoTributos;
  Produto,PisCofins,IPI:TJSONObject;
  Grupo,Item,Regra:TJSONArray;
  ItemObj,RegraObj:TJSONObject;
  I,X:integer;
  vConst1,vConst2,vConst3:string;
begin
  vConst1 :=
   ' { ' +
   ' "nomeServico": "REMOVEDEVOLVIDOS", ' +
   ' "dados": "{ ' +
   ' \"cnpj\": \"'+ CNPJ +'\", ' +
   ' \"produtos\": [ ';

   for I := 0 to Pred(IdsDosProdutos.Count) do
    begin
       if i=0 then
         vConst2 :=  ' { \"id\": '+ IdsDosProdutos[I] +' }'
       else
         vConst2 := vConst2 + ' ,{ \"id\": '+ IdsDosProdutos[I] +' }';
    end;

   vConst3 := '] }" ' + ' } ';

   vBody   :=  vConst1 + vConst2 + vConst3;

    try
       Request                := TRESTRequest.Create(nil);
       RestResponse1          := TRESTResponse.Create(nil);
       RestClient             := TRESTClient.Create(Request);
       Request.Client         := RestClient;
       Request.Method         := TRESTRequestMethod.rmPOST;
       Request.Client.BaseURL := Url_ConsultaDados;
       Request.Timeout        := 180000;
       RestAdapter            := TRESTResponseDataSetAdapter.Create(nil);
       Request.Response       := RestResponse1;
       RestAdapter.Response   := RestResponse1;

       With Request.Params do
       Begin
          Clear;
          AddHeader('login', Login);
          AddHeader('senha', Senha);

          AddBody(vBody, TRESTContentType.ctAPPLICATION_JSON);
       End;
       Try
          Request.Execute;
       Except
          on E: Exception do
          Begin
             Log(e.Message);
             Log('JsonContent: ' + Request.Response.Content);
             raise Exception.Create(e.Message);
             Exit;
          End;
       End;
       Request.Response.ContentType := 'application/json';

       if Assigned(RetornoTributos) then
          FreeAndNil(RetornoTributos);

       RetornoTributos := TList<TRetornoTributos>.Create;

       //Retorno dos comandos
       Retorno.StatusCodeComp :=  Request.Response.StatusCode;
       Retorno.MensagemComp := vBody;
       Retorno.RetornoComp := Request.Response.Content;

       if Request.Response.StatusCode = 200 then
       begin
            Retorno.StatusCode := Request.Response.StatusCode;
            Retorno.Mensagem   := Request.Response.Content;
       END ELSE begin
            Retorno.StatusCode := Request.Response.StatusCode;
            Retorno.Mensagem   := Request.Response.Content;
       end;
    finally
          Freeandnil(RestClient);
          Freeandnil(Request);
    End;

end;

procedure TDTImendes.setAmbiente(const Value: TAmbiente);
begin
  FAmbiente := Value;
end;

procedure TDTImendes.setCaminhoLog(const Value: string);
begin
  FCaminhoLog := Value;
end;

procedure TDTImendes.setCNAE(const Value: string);
begin
  FCNAE := Value;
end;

procedure TDTImendes.setCNPJ(const Value: string);
begin
  FCNPJ := Value;
end;

procedure TDTImendes.setCodfaixa(const Value: string);
begin
  FCodFaixa := Value;
end;

procedure TDTImendes.setContribuinte(const Value: string);
begin
  FContribuinte := Value;
end;

procedure TDTImendes.setCRT(const Value: string);
begin
 FCRT := Value;
end;

procedure TDTImendes.setGravaLog(const Value: Boolean);
begin
  FGravaLog := Value;
end;

procedure TDTImendes.setLogin(const Value: string);
begin
  FLogin := Value;
end;

procedure TDTImendes.setRegime(const Value: TRegime);
begin
  FRegime := Value;
end;

procedure TDTImendes.setRegimeEspecial(const Value: string);
begin
  FRegimeEspecial := Value;
end;

procedure TDTImendes.setSenha(const Value: string);
begin
  FSenha := Value;
end;

procedure TDTImendes.setUF(const Value: string);
begin
  FUF := Value;
end;

procedure TDTImendes.setRegimeTrib(const Value: string);
begin
  FRegimeTrib := Value;
end;


end.

