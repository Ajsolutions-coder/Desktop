unit UClassCargaBalanca;

interface

uses UClassGlobal, UDMCargaBalanca, DB, ACBrCargaBal, System.StrUtils, System.IniFiles, System.SysUtils, Forms;

procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);

procedure GerarArquivoBalanca();
procedure GravarConfigBalanca(pModelo, pCaminho: string);
procedure LerConfigBalanca();

implementation

procedure AbrirQueryLista;
begin
  DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.ParamByName('cbal_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.Open();
end;

procedure FecharQueryLista;
begin
  DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.Close;
  if (DMCargaBalanca.fdtrnsCargaBalanca.Active) then
    DMCargaBalanca.fdtrnsCargaBalanca.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Close;
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.ParamByName('cbal_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.ParamByName('cbal_id').AsInteger := pAbertura.pInteger01;
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCargaBalanca.fdtrnsCargaBalanca.StartTransaction;
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_CARGA_BALANCA');
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_DT_EMISSAO.AsDateTime := getDate;
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_DT_LANCAMENTO.AsDateTime := getNow;
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    UClassCargaBalanca.LerConfigBalanca();

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.State in [dsEdit, dsInsert]) then
        DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Delete;
    end;
    if (DMCargaBalanca.fdtrnsCargaBalanca.Active) then
      DMCargaBalanca.fdtrnsCargaBalanca.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.State in [dsEdit]) then
      DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Cancel;
    if (DMCargaBalanca.fdtrnsCargaBalanca.Active) then
      DMCargaBalanca.fdtrnsCargaBalanca.Rollback;
  end;
  DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA.Close;
end;

procedure GerarArquivoBalanca();
  procedure AbrirQueryProdBalanca();
  begin
    DMCargaBalanca.fdqryPRODUTO_BALANCA.Close;
    DMCargaBalanca.fdqryPRODUTO_BALANCA.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCargaBalanca.fdqryPRODUTO_BALANCA.Open;
  end;
begin

  // definição do modelo do arquivo, utilizado para padronizar o layout
  // conforme a balança para a qual se vai gerar o arquivo
  case AnsiIndexStr(DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA.AsString, ['T', 'F', 'U', 'G']) of
    0: DMCargaBalanca.ACBrCargaBal.Modelo := modToledo;
    1: DMCargaBalanca.ACBrCargaBal.Modelo := modFilizola;
    2: DMCargaBalanca.ACBrCargaBal.Modelo := modUrano;
    3: DMCargaBalanca.ACBrCargaBal.Modelo := modToledoMGV5;
  end;

  // adição dos itens que serão gerados no arquivo
  AbrirQueryProdBalanca;
  DMCargaBalanca.ACBrCargaBal.Produtos.Clear;
  DMCargaBalanca.fdqryPRODUTO_BALANCA.First;
  while not(DMCargaBalanca.fdqryPRODUTO_BALANCA.Eof) do
  begin
    with DMCargaBalanca.ACBrCargaBal.Produtos.New do
    begin
      ModeloEtiqueta  := 1;
      Tipo            := TACBrCargaBalTipoVenda(DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_BALANCA_TIPO.AsInteger);
      Codigo          := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_BALANCA_CODIGO.AsInteger;
      Descricao       := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_DESCRICAO.AsString;

      if (DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_DT_INI_PROM.AsDateTime <= getDate) and (getDate <= DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_DT_FIM_PROM.AsDateTime) then
      begin
        ValorVenda      := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_VALOR_PROM.AsCurrency;
      end
      else
      begin
        ValorVenda      := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_PRECO_VENDA.AsCurrency;
      end;

      Validade        := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_BALANCA_VALIDADE.AsInteger;
      Tecla           := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_BALANCA_TECLA.AsInteger;
      InformacaoExtra.Receita         := 'Receita do item : ' + DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_ID.AsString + ' - ' + DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_DESCRICAO.AsString;


      Nutricional.Codigo          := DMCargaBalanca.fdqryPRODUTO_BALANCAPRD_BALANCA_CODIGO.AsInteger;
      Nutricional.Descricao       := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_DESCRICAO.AsString;
      Nutricional.Sodio           := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_SODIO.AsCurrency;
      Nutricional.Qtd             := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_PORCAO_QTDE.AsInteger;
      Nutricional.UndPorcao       := TACBrCargaBalNutriUndPorcao(DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_PORCAO_UN.AsInteger);
      Nutricional.PartInteira     := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_PART_INT.AsInteger;
      Nutricional.PartDecimal     := TACBrCargaBalNutriPartdecimal(DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_PART_DECIMAL.AsInteger);
      Nutricional.MedCaseira      := TACBrCargaBalNutriMedCaseira(DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_MED_CASERIA.AsInteger);
      Nutricional.ValorEnergetico := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_VALOR_ENERGETICO.AsInteger;
      Nutricional.Carboidrato     := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_CARBOIDRATO.AsCurrency;
      Nutricional.Proteina        := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_PROTEINA.AsCurrency;
      Nutricional.GorduraTotal    := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_GORDURA_TOTAL.AsCurrency;
      Nutricional.GorduraSaturada := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_GORDURA_SATURADA.AsCurrency;
      Nutricional.GorduraTrans    := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_GORDURA_TRANS.AsCurrency;
      Nutricional.Fibra           := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_FIBRA.AsCurrency;
      Nutricional.Sodio           := DMCargaBalanca.fdqryPRODUTO_BALANCAPRDN_SODIO.AsCurrency;


      Setor.Codigo    := 1;
      Setor.Descricao := 'GERAL';
    end;
    DMCargaBalanca.fdqryPRODUTO_BALANCA.Next;
  end;
  DMCargaBalanca.fdqryPRODUTO_BALANCA.Close;
  // gerar os arquivos para o diretório, informe somente o caminho do diretório
  DMCargaBalanca.ACBrCargaBal.GerarArquivos(DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO.Text);
  // Gravar Conf
  GravarConfigBalanca(DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA.AsString, DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO.AsString);
end;

procedure GravarConfigBalanca(pModelo, pCaminho: string);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('CARGA BALANCA', 'Modelo', pModelo);
      ArquivoINI.WriteString('CARGA BALANCA', 'Caminho', pCaminho);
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

procedure LerConfigBalanca();
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA.AsString := ArquivoINI.ReadString('CARGA BALANCA', 'Modelo', 'T');
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO.AsString := ArquivoINI.ReadString('CARGA BALANCA', 'Caminho', '');
  finally
    ArquivoINI.Free;
  end;
end;

end.
