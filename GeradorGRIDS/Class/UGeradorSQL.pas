unit UGeradorSQL;

interface

uses UDMGeradorSQL, DB, FireDAC.Comp.Client, SysUtils,
     Forms, IniFiles, Windows, Classes, Messages, Dialogs, frxClass, UClassGlobal;

Type
  TRelatorio = Class
  Protected
    FCDArquivo: string;
    FNome: string;
    FDescricao: string;

  Published
    property CDArquivo : string read FCDArquivo write FCDArquivo;
    property Nome      : string read FNome write FNome;
    property Descricao : string read FDescricao write FDescricao;
  End;

procedure AbreSQL(vSQL: string; pId: Integer = 0; pVariosIds: String = '');
procedure AlertarTelaPersonalizada;
function NovoSQL(pPastaMae, pNome, pDescricao, pSQL: string; pTimer, pTag: Integer; pAlerta, pExportar: String): Boolean;
function NovoRelatorioApartirSQL(pPastaMae, pNome, pDescricao: string; pTag: Integer): Boolean;
function SalvarComo(pPastaMae, pNome, pDescricao: string; pTag: Integer): Boolean;
function AlterarNomeSQL(pNome, pDescricao, pSQL: string; pTimer: Integer; pAlerta, pExportar: String): Boolean;
function AlterarPastaSQL(pPastaMae: String; pTag: Integer): Boolean;
function RetornarDadosSQL(pCDArquivo: string): TRelatorio;

implementation

uses UDMBase, UPrincipal, UFrmConsultaSQL, UMsgAlerta, TDI;

var
  FileName: string;
  stRelatorio: TFileStream;

procedure AbreSQL(vSQL: string; pId: Integer = 0; pVariosIds: String = '');
begin
  try
    DMGeradorSQL.fdqry_relatorio.Close;
    DMGeradorSQL.fdqry_relatorio.ParamByName('arquivo').AsString := vSQL;
    DMGeradorSQL.fdqry_relatorio.Open;
    DMGeradorSQL.vId := pId;
    DMGeradorSQL.vVariosIds := pVariosIds;

    FTDI.MostrarFormulario(TFrmConsultaSQL, True, 93, DMGeradorSQL.fdqry_relatorioNOME.AsString);
  except
    on E : Exception do
    begin
      raise Exception.Create(e.Message);
    end;
  end;
end;

function NovoSQL(pPastaMae, pNome, pDescricao, pSQL: string; pTimer, pTag: Integer; pAlerta, pExportar: String): Boolean;
begin
  try
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction;// Inicio a transacao
    try
      DMGeradorSQL.fdqry_relatorios.insert;
      DMGeradorSQL.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorSQL.fdqry_relatoriosNOME.value := pNome;
      DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorSQL.fdqry_relatoriosARQUIVO.AsString := pSQL;
      DMGeradorSQL.fdqry_relatoriosTIMER.AsInteger := pTimer;
      DMGeradorSQL.fdqry_relatoriosALERTA.AsString := pAlerta;
      DMGeradorSQL.fdqry_relatoriosEXPORTAR.AsString := pExportar;

      DMGeradorSQL.fdqry_relatorios.Post;
      DMGeradorSQL.fdtrnsSQL.Commit;
      Result := True;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function NovoRelatorioApartirSQL(pPastaMae, pNome, pDescricao: string; pTag: Integer): Boolean;
var
  OpenDialog: TOpenDialog;
begin
  REsult := False;
  FileName := ExtractFilePath(Application.ExeName) + 'SQL.sql';
  OpenDialog := TOpenDialog.Create(nil);
  try
    OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
    If OpenDialog.Execute then
      Filename := opendialog.FileName
    else
      Exit;
  finally
    FreeAndNil(OpenDialog);
  end;

  try
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction;// Inicio a transacao
    try
      DMGeradorSQL.fdqry_relatorios.insert;
      DMGeradorSQL.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorSQL.fdqry_relatoriosNOME.value := pNome;
      DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorSQL.fdqry_relatoriosARQUIVO.LoadFromFile( Filename );
      DMGeradorSQL.fdqry_relatorios.Post;
      DMGeradorSQL.fdtrnsSQL.Commit;
      Result := True;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function SalvarComo(pPastaMae, pNome, pDescricao: string; pTag: Integer): Boolean;
var
  OpenDialog: TOpenDialog;
begin
  REsult := False;
  FileName := ExtractFilePath(Application.ExeName) + 'SQL.sql';
  DMGeradorSQL.fdqry_relatoriosARQUIVO.SaveToFile(FileName);
  stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
  try
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction;// Inicio a transacao
    try
      DMGeradorSQL.fdqry_relatorios.insert;
      DMGeradorSQL.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorSQL.fdqry_relatoriosNOME.value := pNome;
      DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorSQL.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
      DMGeradorSQL.fdqry_relatorios.Post;
      DMGeradorSQL.fdtrnsSQL.Commit;
      Result := True;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function AlterarNomeSQL(pNome, pDescricao, pSQL: string; pTimer: Integer; pAlerta, pExportar: String): Boolean;
begin
  try
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction;// Inicio a transacao
    try
      DMGeradorSQL.fdqry_relatorios.Edit;
      DMGeradorSQL.fdqry_relatoriosNOME.value := pNome;
      DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring := pSQL;
      DMGeradorSQL.fdqry_relatoriosTIMER.AsInteger := pTimer;
      DMGeradorSQL.fdqry_relatoriosALERTA.AsString := pAlerta;
      DMGeradorSQL.fdqry_relatoriosEXPORTAR.AsString := pExportar;

      DMGeradorSQL.fdqry_relatorios.Post;
      DMGeradorSQL.fdtrnsSQL.Commit;
      Result := True;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function AlterarPastaSQL(pPastaMae: String; pTag: Integer): Boolean;
var
  vArqAtual: String;
begin
  try
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction;// Inicio a transacao
    try
      vArqAtual := DMGeradorSQL.fdqry_relatoriosCDARQUIVO.AsString;
      DMGeradorSQL.fdqry_relatorios.Edit;
      DMGeradorSQL.fdqry_relatoriosCDARQUIVO.Value := inttostr(pTag);
      DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.Value := pPastaMae;
      DMGeradorSQL.fdqry_relatorios.Post;

      DMGeradorSQL.fdtrnsSQL.Commit;
      Result := True;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;


function RetornarDadosSQL(pCDArquivo: string): TRelatorio;
var
  Query: TFDQuery;
  vGrupo: TRelatorio;
begin
  vGrupo := TRelatorio.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection :=  DMBase.fdconBase;
    Query.Transaction := DMGeradorSQL.fdtrnsSQL;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     SQLarquivo.cdarquivo,                          ');
    Query.SQL.Add('     SQLarquivo.cdpastamae,                         ');
    Query.SQL.Add('     SQLarquivo.nome,                               ');
    Query.SQL.Add('     SQLarquivo.descricao,                          ');
    Query.SQL.Add('     SQLarquivo.arquivo                             ');
    Query.SQL.Add(' from SQLarquivo                                    ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (SQLarquivo.cdarquivo = :cdarquivo)          ');

    Query.ParamByName('cdarquivo').AsString := pCDArquivo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.CDArquivo := Query.FieldByName('cdarquivo').AsString;
      vGrupo.Nome      := Query.FieldByName('nome').AsString;
      vGrupo.Descricao := Query.FieldByName('descricao').AsString;
    end
    else
      vGrupo.CDArquivo := '';
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;


procedure AlertarTelaPersonalizada;
var
  Query: TFDQuery;
  SQL: TFDQuery;
  vSql:String;
begin
  Query := TFDQuery.Create(nil);
  SQL := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGeradorSql.fdtrnsSQL;

    SQL.Connection := DMBase.fdconBase;
    SQL.Transaction := DMGeradorSql.fdtrnsSQL;


    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select *                         ');
    Query.SQL.Add('  from SQLARQUIVO                  ');
    Query.SQL.Add('  where                            ');
    Query.SQL.Add('  (ALERTA = ''S'')                 ');
    Query.Open;

    while not Query.eof do
    begin
       try
         try
           SQL.close;
           vSql := Query.fieldbyname('ARQUIVO').AsString;
           vSql := StringReplace(vSQL, '<empresa>', Inttostr(TGlobal.GetInstance.EmpId),[rfReplaceAll]);
           vSql := StringReplace(vSQL, '<usuario>', Inttostr(TGlobal.GetInstance.UsuId),[rfReplaceAll]);
           SQL.SQL.text := vSql;
           SQL.Open;

           if Sql.RecordCount > 0 then
              begin
                  if Query.fieldbyname('DESCRICAO').AsString <> '' then
                  begin
                    FrmMsgAlerta := TFrmMsgAlerta.Create(Nil, Query.fieldbyname('DESCRICAO').AsString,'ALERTA');
                    try
                      FrmMsgAlerta.ShowModal;
                    finally
                      FreeAndNil(FrmMsgAlerta);
                    end;
                  end;
                  AbreSQL(Query.fieldbyname('CDARQUIVO').AsString);
              end;
         except

         end;
       Finally
         query.next;
       end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(SQL);
  end;
end;




end.
