unit UClassRegistroUtilizado;

interface

uses UDMRegistroUtilizado, UDMBase, FireDAC.Comp.Client, System.SysUtils, db, UClassGlobal, Dialogs;

procedure IncluirRegistroUtilizado(pTabela, pRegistro, pAcao: string);
procedure ExcluirRegistroUtilizado(pTabela, pRegistro: string);
function VerificarRegistroUtilizado(var mensagem: string; pTabela, pRegistro: string): Boolean;
procedure AbrirQueryRegistroUtilizado();
procedure FecharRegistroUtilizado();
function VerificarRegistro(pTabela, pRegistro, pAcao: string): Boolean;

procedure ExcluirTodosRegistrosUtilizados;

implementation

uses UClassUsuario;

procedure IncluirRegistroUtilizado(pTabela, pRegistro, pAcao: string);
var
  Query: TFDQuery;
begin
  if (pAcao = 'V') and (pRegistro <> '0') and (pRegistro <> '') then
    exit;

  if (pAcao <> 'I') and (pAcao <> 'A') and (pAcao <> 'E') and (pAcao <> 'C') then
    pAcao := 'A';

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegistroUtilizado.fdtrnsRegistroUtilizado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  insert into TB_REGISTRO_UTILIZADO (REG_EMPRESA,         ');
    Query.SQL.Add('                                     REG_TABELA,          ');
    Query.SQL.Add('                                     REG_ID_REGISTRO,     ');
    Query.SQL.Add('                                     REG_USUARIO,         ');
    Query.SQL.Add('                                     REG_ACAO,            ');
    Query.SQL.Add('                                     REG_DT_LANCAMENTO)   ');
    Query.SQL.Add('                            values (:REG_EMPRESA,         ');
    Query.SQL.Add('                                    :REG_TABELA,          ');
    Query.SQL.Add('                                    :REG_ID_REGISTRO,     ');
    Query.SQL.Add('                                    :REG_USUARIO,         ');
    Query.SQL.Add('                                    :REG_ACAO,            ');
    Query.SQL.Add('                                    :REG_DT_LANCAMENTO)   ');

    Query.ParamByName('REG_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REG_TABELA').AsString         := pTabela;
    Query.ParamByName('REG_ID_REGISTRO').AsString    := pRegistro;
    Query.ParamByName('REG_USUARIO').AsInteger       := TGlobal.GetInstance.UsuId;
    Query.ParamByName('REG_ACAO').AsString           := pAcao;
    Query.ParamByName('REG_DT_LANCAMENTO').AsDateTime  := getNow;
    Query.ExecSQL;

    if (DMRegistroUtilizado.fdtrnsRegistroUtilizado.Active) then
      DMRegistroUtilizado.fdtrnsRegistroUtilizado.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirRegistroUtilizado(pTabela, pRegistro: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegistroUtilizado.fdtrnsRegistroUtilizado;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_REGISTRO_UTILIZADO           ');
    Query.SQL.Add(' where (REG_EMPRESA = :REG_EMPRESA) and      ');
    Query.SQL.Add('       (REG_TABELA = :REG_TABELA) and        ');
    Query.SQL.Add('       (REG_ID_REGISTRO = :REG_ID_REGISTRO)  ');

    Query.ParamByName('REG_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REG_TABELA').AsString         := pTabela;
    Query.ParamByName('REG_ID_REGISTRO').AsString    := pRegistro;
    Query.ExecSQL;

    if (DMRegistroUtilizado.fdtrnsRegistroUtilizado.Active) then
      DMRegistroUtilizado.fdtrnsRegistroUtilizado.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarRegistroUtilizado(var mensagem: string; pTabela, pRegistro: string): Boolean;
// Verifica se o Registro da tabela informada está sendo utilizado por outro usuário;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegistroUtilizado.fdtrnsRegistroUtilizado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_registro_utilizado.reg_empresa,                      ');
    Query.SQL.Add('    tb_registro_utilizado.reg_tabela,                       ');
    Query.SQL.Add('    tb_registro_utilizado.reg_id_registro,                  ');
    Query.SQL.Add('    tb_registro_utilizado.reg_usuario,                      ');
    Query.SQL.Add('    tb_registro_utilizado.reg_acao,                         ');
    Query.SQL.Add('    tb_registro_utilizado.reg_dt_lancamento                 ');
    Query.SQL.Add('from tb_registro_utilizado                                  ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('   (                                                        ');
    Query.SQL.Add('      (tb_registro_utilizado.reg_empresa = :reg_empresa)    ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_registro_utilizado.reg_tabela = :reg_tabela)      ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_registro_utilizado.reg_id_registro = :reg_id_registro) ');
    Query.SQL.Add('   )                                                             ');

    Query.ParamByName('reg_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('reg_tabela').AsString             := pTabela;
    Query.ParamByName('reg_id_registro').AsString        := pRegistro;
    Query.Open;
    Query.FetchAll;

    if (Query.RecordCount > 0) then
    begin
      //Deu erro na gramdecor, estavam conseguindo alterar simultaneamente o mesmo registro, por isso, inibi a linha seguinte
      // Se o registro estava sendo utilizado pelo usuário que esta tentando acessa-lo exclui
//      if (Query.FieldByName('reg_usuario').AsInteger = TGlobal.GetInstance.UsuId) then
//        UClassRegistroUtilizado.ExcluirRegistroUtilizado(pTabela, pRegistro)
//      else
//      begin
        mensagem := 'Registro está sendo utilizado pelo usuário : ' + UClassUsuario.RetornarDadosUsuario(Query.FieldByName('reg_usuario').AsInteger).UsuNome
                  + sLineBreak + 'Desde: ' + Query.FieldByName('reg_dt_lancamento').AsString;
        Result := True;
        exit;
//      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
  Result := False;
end;

procedure AbrirQueryRegistroUtilizado();
begin
  DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADO.Close;
  DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADO.ParamByName('reg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADO.Open;
end;

procedure FecharRegistroUtilizado();
begin
  DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADO.Close;
  if (DMRegistroUtilizado.fdtrnsRegistroUtilizado.Active) then
    DMRegistroUtilizado.fdtrnsRegistroUtilizado.Commit;
end;

function VerificarRegistro(pTabela, pRegistro, pAcao: string): Boolean;
var
  vMensagem: String;
begin
  Result := True;
  if (pAcao <> 'I') and (pAcao <> 'V') then
  begin
    if (pAcao <> 'I') and (pAcao <> 'A') and (pAcao <> 'E') and (pAcao <> 'C') then
      pAcao := 'A';

    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, pTabela, pRegistro)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Result := False;
    end;
  end;
end;

procedure ExcluirTodosRegistrosUtilizados;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegistroUtilizado.fdtrnsRegistroUtilizado;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_REGISTRO_UTILIZADO           ');
    Query.ExecSQL;

    if (DMRegistroUtilizado.fdtrnsRegistroUtilizado.Active) then
      DMRegistroUtilizado.fdtrnsRegistroUtilizado.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

end.
