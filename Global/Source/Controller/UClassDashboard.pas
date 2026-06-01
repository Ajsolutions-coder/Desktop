unit UClassDashboard;

interface

uses UClassGlobal, System.SysUtils, UClassCliente, DB, FireDAC.Comp.Client, UDMBase,
     Forms, Vcl.Controls, System.StrUtils, Vcl.Dialogs, System.Classes, system.DateUtils, CxGridDBTableView, System.Variants;

  procedure AbrirQueryConf(pUsuario: integer);
  procedure FecharQueryConf;
  function RetornarDashboardPadrao: Integer;
  procedure AlterarDashboardPadrao(pPadrao: Integer);
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);
  procedure AbrirReceber;
  procedure AbrirPagar;
  procedure AbrirPedidosFat;
  procedure AbrirOSFat;
  procedure AbrirNotasFat;
  procedure AtualizarDashBoard;
  procedure AbrirDashBoard;
  procedure FecharDashboard;

  var
    vAcaoConf : String;
implementation

uses UDMDashBoard, UClassAuditoria;

procedure AbrirQueryConf(pUsuario: integer);
begin
  DMDashBoard.fdqryTB_DASH_BOARD.Close;
  DMDashBoard.fdqryTB_DASH_BOARD.ParamByName('DSH_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMDashBoard.fdqryTB_DASH_BOARD.ParamByName('DSH_USUARIO').AsInteger := pUsuario;
  DMDashBoard.fdqryTB_DASH_BOARD.Open;
end;

procedure FecharQueryConf;
begin
  DMDashBoard.fdqryTB_DASH_BOARD.Close;
end;

function RetornarDashboardPadrao: Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDashBoard.fdtrnsDashboard;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('      coalesce(tb_dash_board.dsh_usuario, 0) as dsh_id  ');
    Query.SQL.Add('  from tb_dash_board                               ');
    Query.SQL.Add('  where                                                   ');
    Query.SQL.Add('   (tb_dash_board.dsh_empresa = :empresa) ');
    Query.SQL.Add('   and (tb_dash_board.dsh_padrao = ''S'') ');
    Query.ParamByName('empresa').AsInteger := Tglobal.GetInstance.EmpId;
    Query.Open;
    Result :=  Query.FieldByName('dsh_id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarDashboardPadrao(pPadrao: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDashBoard.fdtrnsDashboard;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_dash_board             ');
    Query.SQL.Add(' set dsh_padrao = ''N''            ');
    Query.SQL.Add(' where                                  ');
    Query.SQL.Add('   (tb_dash_board.dsh_empresa = :empresa) ');
    Query.SQL.Add('   and (dsh_usuario <> :dsh_usuario)                ');
    Query.ParamByName('empresa').AsInteger := Tglobal.GetInstance.EmpId;
    Query.ParamByName('dsh_usuario').AsInteger      := pPadrao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IniciarCadastroConf();
begin
  if (DMDashBoard.fdtrnsDashboard.Active = True) then
    DMDashBoard.fdtrnsDashboard.Commit;
  DMDashBoard.fdtrnsDashboard.StartTransaction;
  // Abrir Query Configuração
  UClassDashboard.AbrirQueryConf(TGlobal.GetInstance.UsuId);
  // Se não encontrar registro inclui um registro de configuração
  if (DMDashBoard.fdqryTB_DASH_BOARD.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMDashBoard.fdqryTB_DASH_BOARD.Insert;
    DMDashBoard.fdqryTB_DASH_BOARDDSH_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDashBoard.fdqryTB_DASH_BOARDDSH_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString := 'D';
    DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString := 'D';
    DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString := 'D';
    DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.Asinteger := 0;
    DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.Asinteger := 0;
    DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.Asinteger := 0;

    DMDashBoard.fdqryTB_DASH_BOARDDSH_PADRAO.AsString := 'N';
    DMDashBoard.fdqryTB_DASH_BOARDDSH_ABERTO.AsString := 'S';
  end
  else // Se encontrar coloca em edição
  begin
    DMDashBoard.fdqryTB_DASH_BOARD.Edit;
    vAcaoConf := 'A';
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar configuração
    if (DMDashBoard.fdqryTB_DASH_BOARD.State in [dsEdit, dsInsert]) then
      DMDashBoard.fdqryTB_DASH_BOARD.Post;
    // Comitar e fechar Transação
    if (DMDashBoard.fdtrnsDashboard.Active) then
      DMDashBoard.fdtrnsDashboard.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMDashBoard.fdqryTB_DASH_BOARD.State in [dsEdit]) then
      DMDashBoard.fdqryTB_DASH_BOARD.Cancel;
    if (DMDashBoard.fdtrnsDashboard.Active) then
      DMDashBoard.fdtrnsDashboard.Rollback;
  end;
  UClassDashboard.FecharQueryConf;
end;

procedure AbrirReceber;
begin
  DMDashBoard.fdqryRECEBER_TIPO.Close;
  DMDashBoard.fdqryRECEBER_TIPO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDashBoard.fdqryRECEBER_TIPO.ParamByName('dt_inicial').AsDate     := getdate;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'D') then
    DMDashBoard.fdqryRECEBER_TIPO.ParamByName('dt_final').AsDate       := getDate + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M') then
    DMDashBoard.fdqryRECEBER_TIPO.ParamByName('dt_final').AsDate       := EndOfTheMonth(IncMonth(getDate, DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger))
  else
    DMDashBoard.fdqryRECEBER_TIPO.ParamByName('dt_final').AsDate       := getDate;

  DMDashBoard.fdqryRECEBER_TIPO.Open;

  DMDashBoard.fdqryRECEBER_DIA.Close;
  DMDashBoard.fdqryRECEBER_DIA.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDashBoard.fdqryRECEBER_DIA.ParamByName('dt_inicial').AsDate     := getdate;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'D') then
    DMDashBoard.fdqryRECEBER_DIA.ParamByName('dt_final').AsDate       := getDate + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M') then
    DMDashBoard.fdqryRECEBER_DIA.ParamByName('dt_final').AsDate       := EndOfTheMonth(IncMonth(getDate, DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger))
  else
    DMDashBoard.fdqryRECEBER_DIA.ParamByName('dt_final').AsDate       := getDate;

  DMDashBoard.fdqryRECEBER_DIA.Open;
end;

procedure AbrirPagar;
begin
  DMDashBoard.fdqryPAGAR_TIPO.Close;
  DMDashBoard.fdqryPAGAR_TIPO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDashBoard.fdqryPAGAR_TIPO.ParamByName('dt_inicial').AsDate     := getdate;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'D') then
    DMDashBoard.fdqryPAGAR_TIPO.ParamByName('dt_final').AsDate       := getDate + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M') then
    DMDashBoard.fdqryPAGAR_TIPO.ParamByName('dt_final').AsDate       := EndOfTheMonth(IncMonth(getDate, DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger))
  else
    DMDashBoard.fdqryPAGAR_TIPO.ParamByName('dt_final').AsDate       := getDate;

  DMDashBoard.fdqryPAGAR_TIPO.Open;

  DMDashBoard.fdqryPAGAR_DIA.Close;
  DMDashBoard.fdqryPAGAR_DIA.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDashBoard.fdqryPAGAR_DIA.ParamByName('dt_inicial').AsDate     := getdate;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'D') then
    DMDashBoard.fdqryPAGAR_DIA.ParamByName('dt_final').AsDate       := getDate + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M') then
    DMDashBoard.fdqryPAGAR_DIA.ParamByName('dt_final').AsDate       := EndOfTheMonth(IncMonth(getDate, DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger))
  else
    DMDashBoard.fdqryPAGAR_DIA.ParamByName('dt_final').AsDate       := getDate;

  DMDashBoard.fdqryPAGAR_DIA.Open;
end;

procedure AbrirPedidosFat;
begin
  DMDashBoard.fdqryPEDIDO_FAT.Close;
  DMDashBoard.fdqryPEDIDO_FAT.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'D') then
    DMDashBoard.fdqryPEDIDO_FAT.ParamByName('dt_inicial').AsDate       := getDate - DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M') then
    DMDashBoard.fdqryPEDIDO_FAT.ParamByName('dt_inicial').AsDate       := EndOfTheMonth(IncMonth(getDate, (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger * -1)))
  else
    DMDashBoard.fdqryPEDIDO_FAT.ParamByName('dt_inicial').AsDate       := getDate;

  DMDashBoard.fdqryPEDIDO_FAT.ParamByName('dt_final').AsDate     := getdate;


  DMDashBoard.fdqryPEDIDO_FAT.Open;
end;

procedure AbrirOSFat;
begin
  DMDashBoard.fdqryOS_FAT.Close;
  DMDashBoard.fdqryOS_FAT.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'D') then
    DMDashBoard.fdqryOS_FAT.ParamByName('dt_inicial').AsDate       := getDate - DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M') then
    DMDashBoard.fdqryOS_FAT.ParamByName('dt_inicial').AsDate       := EndOfTheMonth(IncMonth(getDate, (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger * -1)))
  else
    DMDashBoard.fdqryOS_FAT.ParamByName('dt_inicial').AsDate       := getDate;

  DMDashBoard.fdqryOS_FAT.ParamByName('dt_final').AsDate     := getdate;


  DMDashBoard.fdqryOS_FAT.Open;
end;

procedure AbrirNotasFat;
begin
  DMDashBoard.fdqryNOTAS_FAT.Close;
  DMDashBoard.fdqryNOTAS_FAT.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'D') then
    DMDashBoard.fdqryNOTAS_FAT.ParamByName('dt_inicial').AsDate       := getDate - DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger
  else
  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M') then
    DMDashBoard.fdqryNOTAS_FAT.ParamByName('dt_inicial').AsDate       := EndOfTheMonth(IncMonth(getDate, (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger * -1)))
  else
    DMDashBoard.fdqryNOTAS_FAT.ParamByName('dt_inicial').AsDate       := getDate;

  DMDashBoard.fdqryNOTAS_FAT.ParamByName('dt_final').AsDate     := getdate;


  DMDashBoard.fdqryNOTAS_FAT.Open;
end;

procedure AtualizarDashBoard;
begin
  if (DMDashBoard.fdqryTB_DASH_BOARD.Active) and (DMDashBoard.fdqryTB_DASH_BOARD.RecordCount > 0) then
  begin
    UClassDashBoard.AbrirReceber;
    UClassDashBoard.AbrirPagar;
    UClassDashBoard.AbrirPedidosFat;
    UClassDashBoard.AbrirNotasFat;
    UClassDashBoard.AbrirOSFat;
  end;
end;

procedure AbrirDashBoard;
begin
  UclassDashBoard.AbrirQueryConf(Tglobal.GetInstance.UsuId);
  // Se não encontrou busca o padrão
  if not(DMDashBoard.fdqryTB_DASH_BOARD.RecordCount > 0) then
  begin
    UclassDashBoard.AbrirQueryConf(UClassDashBoard.RetornarDashboardPadrao);
  end;
  UClassDashBoard.AbrirReceber;
  UClassDashBoard.AbrirPagar;
  UClassDashBoard.AbrirPedidosFat;
  UClassDashBoard.AbrirNotasFat;
  UClassDashBoard.AbrirOSFat;
end;

procedure FecharDashboard;
begin
  DMDashBoard.fdqryRECEBER_TIPO.Close;
  DMDashBoard.fdqryRECEBER_DIA.Close;
  DMDashBoard.fdqryPAGAR_TIPO.Close;
  DMDashBoard.fdqryPAGAR_DIA.Close;
  DMDashBoard.fdqryPEDIDO_FAT.Close;
  DMDashBoard.fdqryOS_FAT.Close;
  DMDashBoard.fdqryTB_DASH_BOARD.Close;
end;

end.