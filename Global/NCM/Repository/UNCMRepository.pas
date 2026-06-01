unit UNCMRepository;

interface

uses
  FireDAC.Comp.Client, UNCMModel;

type
  TNCMRepository = class
  private
    FCon: TFDConnection;
    FTrans: TFDTransaction;
    function CreateQuery: TFDQuery;
  public
    constructor Create(pCon: TFDConnection; pTrans: TFDTransaction = nil);
    destructor Destroy; override;
    function RetornarDados(const ACodigo: string): TNCM;
    function RetornarVersaoAtual: string;
  end;

implementation

uses SysUtils, DB;

constructor TNCMRepository.Create(pCon: TFDConnection; pTrans: TFDTransaction);
begin
  inherited Create;
  FCon := pCon;
  FTrans := pTrans;
end;

destructor TNCMRepository.Destroy;
begin
  inherited;
end;

function TNCMRepository.CreateQuery: TFDQuery;
begin
  Result := TFDQuery.Create(nil);
  Result.Connection := FCon;
  if Assigned(FTrans) then
    Result.Transaction := FTrans;
end;

function TNCMRepository.RetornarDados(const ACodigo: string): TNCM;
var
  LQuery: TFDQuery;
begin
  Result := TNCM.Create;
  LQuery := CreateQuery;
  try
    LQuery.SQL.Text :=
      'SELECT tb_ncm.ncm_codigo, tb_ncm.ncm_descricao, tb_ncm.ncm_tipo, ' +
      '       tb_ncm.ncm_status, tb_ncm.ncm_versao, ' +
      '       tb_ncm.ncm_aliq_nac, tb_ncm.ncm_aliq_imp, ' +
      '       tb_ncm.ncm_aliq_est, tb_ncm.ncm_aliq_mun ' +
      'FROM tb_ncm ' +
      'WHERE (tb_ncm.ncm_codigo = :ncm_codigo)';
    LQuery.ParamByName('ncm_codigo').AsString := ACodigo;
    LQuery.Open;
    if not LQuery.IsEmpty then
    begin
      Result.NcmCodigo    := LQuery.FindField('ncm_codigo').AsString;
      Result.NcmDescricao := LQuery.FindField('ncm_descricao').AsString;
      Result.NcmTipo      := LQuery.FindField('ncm_tipo').AsString;
      Result.NcmStatus    := LQuery.FindField('ncm_status').AsString;
      Result.NcmVersao    := LQuery.FindField('ncm_versao').AsString;
      Result.NcmAliqNac   := LQuery.FindField('ncm_aliq_nac').AsCurrency;
      Result.NcmAliqImp   := LQuery.FindField('ncm_aliq_imp').AsCurrency;
      Result.NcmAliqEst   := LQuery.FindField('ncm_aliq_est').AsCurrency;
      Result.NcmAliqMun   := LQuery.FindField('ncm_aliq_mun').AsCurrency;
    end
    else
      Result.NcmCodigo := EmptyStr;
  finally
    LQuery.Free;
  end;
end;

function TNCMRepository.RetornarVersaoAtual: string;
var
  LQuery: TFDQuery;
begin
  Result := '';
  LQuery := CreateQuery;
  try
    LQuery.SQL.Text :=
      'SELECT FIRST 1 COUNT(tb_ncm.ncm_codigo) AS qtde, ' +
      '       COALESCE(tb_ncm.ncm_versao, '''') AS versao ' +
      'FROM tb_ncm ' +
      'WHERE (tb_ncm.ncm_status = ''A'') ' +
      'GROUP BY tb_ncm.ncm_versao ' +
      'ORDER BY 1 DESC';
    LQuery.Open;
    if not LQuery.IsEmpty then
      Result := LQuery.FindField('versao').AsString;
  finally
    LQuery.Free;
  end;
end;

end.
