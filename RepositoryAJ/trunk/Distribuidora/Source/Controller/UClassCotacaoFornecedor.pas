unit UClassCotacaoFornecedor;

interface

uses UClassGlobal, UDMBase, SysUtils, Classes, StrUtils, db, FireDAC.Comp.Client,
    Controls, ComObj, Clipbrd, Graphics, System.Variants, Excel2000, cxGridDBTableView,
    Forms, Dialogs, Windows;

type
  TCotacaoFornecedor = Class
  Protected
  Published
   class procedure AbrirQueryLista(pAbertura: TParametro);
   class procedure FecharQueryLista();
   class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
   class procedure FinalizarCadastro(Botao, Acao: string);
   class procedure AbrirQuery(pAbertura: TParametro);
   class procedure AbrirQueryLookups(pAcao: String);
   class procedure FecharQueryLookups();
   class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
   class function VerificaExistenciaFornecedor(pCotacao, pFornecedor, pId: Integer): Integer;
   class function IncluirFornecedores(pCotacao: Integer; pRegistros: TCxGridDBTableView): Boolean;
   class procedure ExcluirCotacaoFornecedores(pCotacao: Integer; pId: Integer = 0);
   class function ExcluirFornecedoresSelecionados(pCotacao: Integer; pRegistros: TCxGridDBTableView): Boolean;
   class function GerarPlanilhaExcel(pFornecedor: integer): String;
   class function GerarPlanilhaExcelFornecedores(pRegistros: TCxGridDBTableView): Boolean;
   class procedure AtualizarPlanilha(pCotacao, pid: Integer; pTipo, pArquivo: String; pNomeResponsavel: String = ''; pDiasEntega: Integer = 0; pDiasPagto: Integer= 0); // pTipo: COTACAO, PROPOSTA
   class procedure AtualizarEnvioPlanilha(pCotacao, pid: Integer; pTipo: String); // pTipo: COTACAO, PROPOSTA
   class function EnviarPlanilhaFornecedores(pTipo: String; pRegistros: TCxGridDBTableView): Integer;
   class function ImportarPlanilhaExcel(pFile: String): Boolean;
   class function MoverPlanilhaProposta(pArquivo: String): String;
  End;


implementation

{ TCotacaoFornecedor }

uses UDMCotacao, UClassFornecedor, USplash, ULoadingNFe, ClientClassesUnit1,
  UClassCotacaoItem, UClassCotacaoProposta, Wpp.Manager, Wpp.Types;

class function TCotacaoFornecedor.AbrirManutencao(AOwner: TComponent;
  pAcao: String; pAbertura: TParametro): integer;
begin
  result := 0;
//  try
//    FrmManCotacaoProposta := TFrmManCotacaoProposta.Create(AOwner, pAcao, pAbertura);
//    if (FrmManCotacaoProposta.ShowModal = mrOk) then
//      result := FrmManCotacaoProposta.ParametroAbertura.pInteger01
//    else
//      result := 0;
//  finally
//    FreeAndNil(FrmManCotacaoProposta);
//  end;
end;

class procedure TCotacaoFornecedor.AbrirQuery(pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Close;
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.ParamByName('cotf_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.ParamByName('cotf_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.ParamByName('cotf_id').Asinteger := pAbertura.pInteger02;
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Open;
end;

class procedure TCotacaoFornecedor.AbrirQueryLista(pAbertura: TParametro);
begin
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Close;
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.ParamByName('cotf_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.ParamByName('cotf_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Open;
end;

class procedure TCotacaoFornecedor.AbrirQueryLookups(pAcao: String);
begin

end;

class procedure TCotacaoFornecedor.AtualizarEnvioPlanilha(pCotacao,
  pid: Integer; pTipo: String); // pTipo: EMAIL, WHATS
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;

    Query.Close;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cotacao_fornecedor set    ');
    if (pTipo = 'EMAIL') then
      Query.SQL.Add(' cotf_email_enviado = ''S'' ')
    else
    if (pTipo = 'WHATS') then
      Query.SQL.Add(' cotf_whats_app = ''S'' ');

    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (cotf_cotacao = :cotf_cotacao)  ');
    Query.SQL.Add('  and (cotf_id = :cotf_id)  ');

    Query.ParamByName('cotf_cotacao').AsInteger := pCotacao;
    Query.ParamByName('cotf_id').AsInteger := pId;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoFornecedor.AtualizarPlanilha(pCotacao, pid: Integer;
  pTipo, pArquivo: String; pNomeResponsavel: String = ''; pDiasEntega: Integer = 0; pDiasPagto: Integer= 0);  // pTipo: COTACAO, PROPOSTA
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;

    Query.Close;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cotacao_fornecedor set    ');
    if (pTipo = 'COTACAO') then
      Query.SQL.Add(' cotf_caminho_planilha = :planilha ')
    else
    if (pTipo = 'PROPOSTA') then
    begin
      Query.SQL.Add(' cotf_caminho_proposta = :planilha, ');
      Query.SQL.Add(' cotf_responsavel = :cotf_responsavel, ');
      Query.SQL.Add(' cotf_dias_entrega = :cotf_dias_entrega, ');
      Query.SQL.Add(' cotf_prazo_pagto = :cotf_prazo_pagto ');
    end;

    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (cotf_cotacao = :cotf_cotacao)  ');
    Query.SQL.Add('  and (cotf_id = :cotf_id)  ');

    Query.ParamByName('cotf_cotacao').AsInteger := pCotacao;
    Query.ParamByName('cotf_id').AsInteger := pId;
    Query.ParamByName('planilha').AsString := pArquivo;

    if (pTipo = 'PROPOSTA') then
    begin
      Query.ParamByName('cotf_responsavel').AsString   := pNomeResponsavel;
      Query.ParamByName('cotf_dias_entrega').AsInteger := pDiasEntega;
      Query.ParamByName('cotf_prazo_pagto').AsInteger  := pDiasPagto;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TCotacaoFornecedor.EnviarPlanilhaFornecedores(pTipo: String;
  pRegistros: TCxGridDBTableView): Integer;
var
  I: Integer;
  vId: Variant;
  vDestinatarios, vAnexos : TStringList;
  vRetornoEmail: Boolean;
  vRetornoWhats: String;
  Funcoes: TFuncoesClient;
  vAssunto, vMsg: String;
  vQtdeEnvio: integer;
  vRetorno, Arquivo, pDestinatario: String;
begin
  vQtdeEnvio := 0;
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.DisableControls;
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Enviando Planilhas', 'COTACAO');
  try
    vAssunto := iif((DMCotacao.fdqryTB_COTACAO_CONFCOTC_ASSUNTO.AsString = EmptyStr),
                    'Cotação empresa ' + TGlobal.GetInstance.EmpFantasia,
                    DMCotacao.fdqryTB_COTACAO_CONFCOTC_ASSUNTO.AsString);

    vMsg := iif((DMCotacao.fdqryTB_COTACAO_CONFCOTC_MESNAGEM.AsString = EmptyStr),
                    'Segue planilha de cotação de preços para empresa '  + TGlobal.GetInstance.EmpFantasia,
                    DMCotacao.fdqryTB_COTACAO_CONFCOTC_MESNAGEM.AsString);

    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      vId := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('COTF_ID').Index]);
      DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Locate('cotf_id', vId);

      // Enviar Email
      if (pTipo = 'EMAIL') then
      begin
        if (DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_EMAIL.AsString <> EmptyStr) then
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Enviando e-mail fornecedor: ' +
                                              DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_FORNECEDOR.AsString +
                                              ' - ' +
                                              DMCotacao.fdqryLISTA_COTACAO_FORNECEDORPES_RSOCIAL_NOME.AsString);
          vDestinatarios := TStringList.Create;
          vAnexos := TStringList.Create;
          try
            vDestinatarios.Clear;
            vDestinatarios.Add(DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_EMAIL.Text);
            vAnexos.Clear;
            vAnexos.Add(DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PLANILHA.AsString);

            try
              vRetornoEmail :=  TGlobal.GetInstance.EnviarEmailAJ(vAssunto,
                                                                  vMsg,
                                                                  vAnexos,
                                                                  vDestinatarios,
                                                                  TGlobal.GetInstance.UsuId);
              vQtdeEnvio := vQtdeEnvio + 1;
              Self.AtualizarEnvioPlanilha(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger, vId, 'EMAIL');
            except
              on E : Exception do
              begin
                raise Exception.Create('Erro ao enviar mensagem e-mail: ' + sLineBreak + E.Message);
              end;
            end
          finally
            FreeAndNil(vDestinatarios);
            FreeAndNil(vAnexos);
          end;
        end;
      end
      else
      if (pTipo = 'WHATS') then
      begin
        // envia mensagem whatsapp

        pDestinatario := DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_TELEFONE.AsString;
        Arquivo := DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PLANILHA.AsString; //'E:\PDF\31190412313486000105651010000000011000000019-nfe.pdf';

        if (pDestinatario <> EmptyStr) then
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Enviando whatsapp fornecedor: ' + DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_FORNECEDOR.AsString + ' - ' + DMCotacao.fdqryLISTA_COTACAO_FORNECEDORPES_RSOCIAL_NOME.AsString);
          try
            try
              TWppManager.EnviarExcel(pDestinatario, Arquivo);
              vRetornoWhats := '0';

              vMsg := iif((DMCotacao.fdqryTB_COTACAO_CONFCOTC_MESNAGEM.AsString = EmptyStr),
                           'Segue planilha de cotação de preços da empresa '  + TGlobal.GetInstance.EmpFantasia,
                           DMCotacao.fdqryTB_COTACAO_CONFCOTC_MESNAGEM.AsString);

              if (vRetornoWhats <> '0') then
              begin
                FrmLoadingNFe.mmoResposta.Lines.Add('Mensagem não enviada para número ' +
                                                    pDestinatario +
                                                    'Retorno: ' + vRetornoWhats);
              end
              else
              begin
                vQtdeEnvio := vQtdeEnvio + 1;
                Self.AtualizarEnvioPlanilha(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger, vId, 'WHATS');
                TWppManager.Request(hmPost, wrMensagem, wpEnviando, pDestinatario, vMsg, '');
              end;
            except
              on E : Exception do
              begin
                raise Exception.Create('Erro ao enviar mensagem Whatsapp. ' + sLineBreak +
                           'Verifique se WhatsUP foi iniciado.' + sLineBreak +
                           'Verifique se o celular ' + Tglobal.GetInstance.FormataTelefone(DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_TELEFONE.AsString) + ' está correto,');
              end;
            end
          finally
            FreeAndNil(Funcoes);
          end;
        end;
      end;

    end;
  finally
    FreeAndNil(FrmLoadingNFe);
    DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.EnableControls;
    Result := vQtdeEnvio;
  end;
end;


class procedure TCotacaoFornecedor.ExcluirCotacaoFornecedores(pCotacao: integer;
  pId: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;

    Query.Close;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cotacao_fornecedor      ');
    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (cotf_cotacao = :cotf_cotacao)  ');
    if (pId > 0) then
      Query.SQL.Add('  and (cotf_id = :cotf_id)  ');

    Query.ParamByName('cotf_cotacao').AsInteger := pCotacao;
    if (pId > 0) then
      Query.ParamByName('cotf_id').AsInteger := pId;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TCotacaoFornecedor.ExcluirFornecedoresSelecionados(pCotacao: Integer;
  pRegistros: TCxGridDBTableView): Boolean;
var
  I: Integer;
  vId: Variant;
  Query: TFDQuery;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vId := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('COTF_ID').Index]);
    Self.ExcluirCotacaoFornecedores(pCotacao, vId);
  end;
end;

class procedure TCotacaoFornecedor.FecharQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Close;
end;

class procedure TCotacaoFornecedor.FecharQueryLookups;
begin

end;

class procedure TCotacaoFornecedor.FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMCotacao.fdqryTB_COTACAO_FORNECEDOR.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Delete;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_FORNECEDOR.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Cancel;
  end;
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Close;
end;

class function TCotacaoFornecedor.GerarPlanilhaExcel(pFornecedor: integer): String;
var
  objExcel,Sheet,Chart,s : Variant;
  cTitulo : string;
  i : integer;
  vFornecedor: TFornecedor;
  vNomePlanilha: String;
begin
  vNomePlanilha := EmptyStr;
  //OBS: Voce deve usar a Clausula ComObj no USES para usar o EXCEL
  // Utilize também a Clausula Clipbrd pois neste exemplo faremos uso da memória

  // Cria uma instancia para utilizar o Excel
  cTitulo := 'Cotação';
  objExcel := CreateOleObject('Excel.Application');
  try
    objExcel.Visible := False;
    objExcel.Caption := cTitulo;

    // Adiciona planilha(sheet)
    objExcel.Workbooks.Add;
    objExcel.Workbooks[1].Sheets.Add;
    objExcel.Workbooks[1].WorkSheets[1].Name := cTitulo;
    objExcel.Cells.Select; // Seleciona a planilha
    objExcel.Cells.Locked := True; // Retira a proteção
    objExcel.Cells.FormulaHidden := True; // Retira a proteção

    Sheet := objExcel.Workbooks[1].WorkSheets[cTitulo];

    objExcel.Cells.Select;
    objExcel.Cells.Interior.Color := $00F4F4F4;
    objExcel.Cells.Interior.Pattern := xlSolid;
    objExcel.Cells.Interior.PatternColorIndex := xlAutomatic;

    // CABEÇALHO  ..................................................................................
    Sheet.Range['A2'] := 'Cotação:';
    Sheet.Range['B2'] := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    Sheet.Range['A3'] := 'Data Emissão:';
    Sheet.Range['B3'] := DMCotacao.fdqryTB_COTACAOCOT_DT_EMISSAO.AsDateTime;
    Sheet.Range['A4'] := 'Data Limite:';
    Sheet.Range['B4'] := DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime;

    vFornecedor := UClassFornecedor.RetornarDadosFornecedor(pFornecedor);
    try
      Sheet.Range['A5'] := 'Fornecedor:';
      Sheet.Range['B5'] := pFornecedor;
      Sheet.Range['C5'] := vFornecedor.ForRSocialNome;
//    Sheet.Range['D5'] := vFornecedor.PesRSocialNome;
    finally
      FreeAndNil(vFornecedor);
    end;

  //  Sheet.Range['A2','C5'].font.name := 'Verdana'; // Fonte
    Sheet.Range['A2','C5'].font.size := 12; // Tamanho da Fonte
    Sheet.Range['A2','A5'].font.bold := true; // Negrito
    Sheet.Range['A2','A5'].font.italic := true; // Italico
    Sheet.Range['A2','C5'].Interior.Color := $00FEFEFE; // Cor da Célula
    Sheet.Range['A2','A5'].Interior.Color := $00ffcf9c; // Cor da Célula

    // Adiciona Grade nas Colunas
    Sheet.Range['A2','C5'].Borders.LineStyle := 1;
    Sheet.Range['A2','C5'].Borders.Weight := 2;
    Sheet.Range['A2','C5'].Borders.ColorIndex := 1;


    Sheet.Range['B2'].HorizontalAlignment := 3;
    Sheet.Range['B3'].HorizontalAlignment := 3;
    Sheet.Range['B4'].HorizontalAlignment := 3;
    Sheet.Range['B5'].HorizontalAlignment := 3;

    // PRENCHIMENTO USUARIO  ..................................................................................
    Sheet.Range['A7'] := 'Responsável:';
    Sheet.Range['B7'].Select;
    Sheet.Range['B7'].Locked := False;

    Sheet.Range['A8'] := 'Dias para entrega:';
    Sheet.Range['A9'] := 'Prazo pagamento:';
    Sheet.Range['B8','B9'].Select;
    Sheet.Range['B8','B9'].Locked := False;

    Sheet.Range['B7:C7'].Mergecells := True;
    Sheet.Range['A7','C7'].Borders.LineStyle := 1;
    Sheet.Range['A7','C7'].Borders.Weight := 2;
    Sheet.Range['A7','C7'].Borders.ColorIndex := 1;

    Sheet.Range['A7','B9'].Borders.LineStyle := 1;
    Sheet.Range['A7','B9'].Borders.Weight := 2;
    Sheet.Range['A7','B9'].Borders.ColorIndex := 1;

  //  Sheet.Range['A7','C9'].font.name := 'Verdana'; // Fonte
    Sheet.Range['A7','C9'].font.size := 12; // Tamanho da Fonte
    Sheet.Range['A7','B9'].font.bold := true; // Negrito
    Sheet.Range['A7','B9'].font.italic := true; // Italico
    Sheet.Range['B7','B9'].Interior.Color := $00A4E9FF; // Cor da Célula
    Sheet.Range['A7','A9'].Interior.Color := $0000CC00; // Cor da Célula

    // CABEÇALHO ITENS ...................................................................................
    Sheet.Range['A11'] := 'Itens Desejados';
    Sheet.Range['A11:F11'].Mergecells := True;
    Sheet.Range['A11:F11'].HorizontalAlignment := 3;
    Sheet.Range['A12'] := 'ID';
    Sheet.Range['B12'] := 'Código';
    Sheet.Range['C12'] := 'Descrição';
    Sheet.Range['D12'] := 'Marca';
    Sheet.Range['E12'] := 'Código de Barras';
    Sheet.Range['F12'] := 'Unid.';
    Sheet.Range['G12'] := 'Quantidade';
    Sheet.Range['A11','G12'].Interior.Color := $00ffcf9c; // Cor da Célula

    Sheet.Range['H11'] := 'Propostas';
    Sheet.Range['H11:K11'].Mergecells := True;
    Sheet.Range['H11:K11'].HorizontalAlignment := 3;
    Sheet.Range['H12'] := 'Unid.';
    Sheet.Range['I12'] := 'Quantidade';
    Sheet.Range['J12'] := 'Preço Unitário';
    Sheet.Range['K12'] := 'Valor Total';

    Sheet.Range['L11'] := 'Conversão Unidade';
    Sheet.Range['L11:O11'].Mergecells := True;
    Sheet.Range['L11:O11'].HorizontalAlignment := 3;
    Sheet.Range['L12'] := 'Fator';
    Sheet.Range['M12'] := 'Qtde';
    Sheet.Range['N12'] := 'Qtde Final';
    Sheet.Range['O12'] := 'Preço por Unid.';
    Sheet.Range['P12'] := 'Observação do Item';
    Sheet.Range['H11','O12'].Interior.Color := $0000CC00; // Cor da Célula verde

    Sheet.Range['P11','P12'].Interior.Color := $00ffcf9c; // Cor da Célula azul

    Sheet.Range['A11','P12'].font.name := 'Verdana'; // Fonte
    Sheet.Range['A11','P12'].font.size := 12; // Tamanho da Fonte
    Sheet.Range['A11','P12'].font.bold := true; // Negrito
    Sheet.Range['A11','P12'].font.italic := true; // Italico

    // GRID COM ITENS ................................................................................

    DMCotacao.fdqryLISTA_COTACAO_ITEM.DisableControls;
    try
      i := 13;
      DMCotacao.fdqryLISTA_COTACAO_ITEM.First;
      while not(DMCotacao.fdqryLISTA_COTACAO_ITEM.Eof) do
      begin
        Sheet.Cells[i,1] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO.AsInteger;
        Sheet.Cells[i,2] := DMCotacao.fdqryLISTA_COTACAO_ITEMPRD_CODIGO.AsString;
        Sheet.Cells[i,3] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_DESCRICAO.AsString;
        Sheet.Cells[i,4] := DMCotacao.fdqryLISTA_COTACAO_ITEMPMAR_DESCRICAO.AsString;
        Sheet.Cells[i,5] := DMCotacao.fdqryLISTA_COTACAO_ITEMPRD_COD_BARRAS.AsString;
        Sheet.Cells[i,6] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_UN.AsString;
        Sheet.Cells[i,7] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat;
        Sheet.Cells[i,8] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_UN.AsString;
        Sheet.Cells[i,9] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat;
        Sheet.Cells[i,10].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
        Sheet.Cells[i,11].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
        Sheet.Cells[i,11].FormulaR1C1 := '=RC[-2]*RC[-1]';
        Sheet.Cells[i,12] := 'MULTIPLICAR';
        Sheet.Cells[i,12].HorizontalAlignment := 3;
        Sheet.Cells[i,13] := 1;
        Sheet.Cells[i,14].FormulaR1C1 := '=RC[-5]*RC[-1]';
        Sheet.Cells[i,15].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
        Sheet.Cells[i,15].FormulaR1C1 := '=RC[-4]/RC[-1]';
        Sheet.Cells[i,16] := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_OBSERVACAO.AsString;
        i := i + 1;
        DMCotacao.fdqryLISTA_COTACAO_ITEM.next;
      end;
    finally
      DMCotacao.fdqryLISTA_COTACAO_ITEM.EnableControls;
      Application.ProcessMessages;
    end;
    Sheet.Cells[i,1] := 'Itens:';
    Sheet.Cells[i,2] := i - 13;
    Sheet.Cells[i,2].HorizontalAlignment := 3;

    Sheet.Cells[i,10] := 'Total:';
    Sheet.Cells[i,11].NumberFormat := 'R$ #.##0,00_);(R$ #.##0,00)';
    Sheet.Cells[i,11].Formula := '=SUM(K13:K' + IntToStr(i-1) + ')';

    Sheet.Range['A' + IntToStr(i),'P' + IntToStr(i)].font.name := 'Verdana'; // Fonte
    Sheet.Range['A' + IntToStr(i),'P' + IntToStr(i)].font.size := 12; // Tamanho da Fonte
    Sheet.Range['A' + IntToStr(i),'P' + IntToStr(i)].font.bold := true; // Negrito
    Sheet.Range['A' + IntToStr(i),'P' + IntToStr(i)].font.italic := true; // Italico

    i := i - 1;


    Sheet.Range['A13','P' + IntToStr(i)].Interior.Color := $00FEFEFE; // Cor da Célula
    Sheet.Range['H13','J' + IntToStr(i)].Interior.Color := $00A4E9FF; // Cor da Célula
    Sheet.Range['H13','J' + IntToStr(i)].Select;
    Sheet.Range['H13','J' + IntToStr(i)].Locked := False;

    Sheet.Range['M13','M' + IntToStr(i)].Interior.Color := $00A4E9FF; // Cor da Célula
    Sheet.Range['M13','M' + IntToStr(i)].Select;
    Sheet.Range['M13','M' + IntToStr(i)].Locked := False;

    Sheet.Range['A11','P' + IntToStr(i + 1)].Borders.LineStyle := 1;
    Sheet.Range['A11','P' + IntToStr(i + 1)].Borders.Weight := 2;
    Sheet.Range['A11','P' + IntToStr(i + 1)].Borders.ColorIndex := 1;
    Sheet.Columns.Autofit;


    Sheet.Range['B7'].Select;
    Sheet.Protect('UP123456', True, True, True, True, True, True, True, True, True, True, True, True, True, True, True);

    if not(DirectoryExists(DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS.AsString)) then
      CreateDir(DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS.AsString);


    vNomePlanilha := DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS.AsString + '\cotacao-' + DMCotacao.fdqryTB_COTACAOCOT_ID.AsString + ' fornecedor-' + IntToStr(pFornecedor) + '.xlsx';

    Sheet.SaveAs(vNomePlanilha);
  finally
    objExcel.Quit;
    objExcel := Null;
    Result := vNomePlanilha;
  end;
end;


class function TCotacaoFornecedor.GerarPlanilhaExcelFornecedores(
  pRegistros: TCxGridDBTableView): Boolean;
var
  I: Integer;
  vId, vForn: Variant;
  vNomeFornecedor: String;
  vPlanilha: String;
begin
  FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Gerando Planilhas', 'COTACAO');
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      vId := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('COTF_ID').Index]);
      vForn := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('COTF_FORNECEDOR').Index]);
      vNomeFornecedor := VarToStr(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PES_RSOCIAL_NOME').Index]);
      FrmLoadingNFe.mmoResposta.Lines.Add('Gerando planilha fornecedor: ' + IntToStr(vForn) + ' - ' + vNomeFornecedor);
      vPlanilha := Self.GerarPlanilhaExcel(vForn);
      AtualizarPlanilha(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger, vId, 'COTACAO', vPlanilha);
    end;
  finally
    FreeAndNil(FrmLoadingNFe);
  end;
end;

class function TCotacaoFornecedor.ImportarPlanilhaExcel(pFile: String): Boolean;
var
  objExcel,AbaXLS,RangeMatrix : Variant;
  cTitulo : string;
  i, linha, coluna, vIDFornecedor : integer;
  vFornecedor: TFornecedor;
  vNomePlanilha: String;
  vNomeResponsavel: String;
  vDiasEntrega, vDiasPagto: Integer;
  vIDProduto, vItem, vIdProposta, vIdPropostaForn: integer;
  vValorProposta: Currency;
  vQtdeProposta, vQtdeConv: Double;
  vUnProposta, vAcao, vArquivo, vObsItem: String;
  vAberturaProposta: TParametro;
begin
  vNomePlanilha := pFile;
  // Cria uma instancia para utilizar o Excel
  ConstruiSplash('Importando Planilha', 'V', False);
  try
    objExcel := CreateOleObject('Excel.Application');
    try
      objExcel.Visible := False;
      objExcel.Workbooks.Open(FileName := vNomePlanilha, Password := 'UP123456', ReadOnly := False);

      {Selecione aqui a aba que você deseja abrir primeiro - 1,2,3,4....}
      objExcel.WorkSheets[1].Activate;
      objExcel.Cells.Select; // Seleciona a planilha
  //    objExcel.Cells.Locked := False; // Retira a proteção
  //    objExcel.Cells.FormulaHidden := False; // Retira a proteção

      {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
      AbaXLS := objExcel.Workbooks[ExtractFileName(vNomePlanilha)].WorkSheets[1];
      AbaXLS.Cells.Select;
  //
  //    AbaXLS.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;
      // Pegar o número da última linha
      linha := AbaXLS.UsedRange.Rows.Count;
      // Pegar o número da última coluna
      coluna := AbaXLS.UsedRange.Columns.Count;

      vIDFornecedor :=  StrToInt(VarToStrDef(AbaXLS.Range['B5'].value, '0'));
      vNomeResponsavel :=  VarToStrDef(AbaXLS.Range['B7'].value, '');
      vDiasEntrega :=  StrToIntDef(VarToStrDef(AbaXLS.Range['B8'].value, '0'), 0);
      vDiasPagto :=  StrToIntDef(VarToStrDef(AbaXLS.Range['B9'].value, '0'), 0);

      i := 13;
      while (i <= linha) do
      begin
        vIDProduto := StrToIntDef(VarToStrDef(AbaXLS.Range['A' + IntToStr(i)].value, '0'), 0);
        vUnProposta := VarToStrDef(AbaXLS.Range['H' + IntToStr(i)].value, '');
        vValorProposta := StrToCurrDef(VarToStrDef(AbaXLS.Range['J' + IntToStr(i)].value, '0'), 0);
        vQtdeProposta := StrToFloatDef(VarToStrDef(AbaXLS.Range['I' + IntToStr(i)].value, '0'), 0);
        vQtdeConv := StrToFloatDef(VarToStrDef(AbaXLS.Range['M' + IntToStr(i)].value, '0'), 0);
        vObsItem := VarToStrDef(AbaXLS.Range['P' + IntToStr(i)].value, '');

        if (vIDProduto > 0) and (vValorProposta > 0) then
        begin
          vItem := TCotacaoItem.VerificaExistenciaProduto(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                          vIDProduto, 0);
          if (vItem > 0) then
          begin
            vIdProposta := TCotacaoProposta.VerificaExistenciaFornecedor(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                         vIDFornecedor, vItem, 0);

            vAcao :=  iif((vIdProposta > 0), 'A', 'I');
            InitParametro(vAberturaProposta);
            vAberturaProposta.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
            vAberturaProposta.pInteger02 := vIdProposta;
            vAberturaProposta.pInteger03 := vItem;
            vAberturaProposta.pInteger04 := vIDProduto;
            vAberturaProposta.pCurrency01 := vQtdeProposta;
            vAberturaProposta.pString01 := vUnProposta;


            TCotacaoProposta.IniciarCadastro(vAcao, vAberturaProposta);
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsInteger := vIDFornecedor;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNITARIO.AsCurrency := vValorProposta;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsCurrency := vQtdeProposta;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO.AsFloat := vQtdeConv;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_DIAS_ENTREGAR.AsInteger := vDiasEntrega;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_PRAZO_PAGTO.AsInteger := vDiasPagto;
            DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_OBSERVACAO.AsString := vObsItem;
            TCotacaoProposta.FinalizarCadastro('CON', vAcao);
          end;
        end;

        inc(i);
      end;
      vIdPropostaForn := TCotacaoFornecedor.VerificaExistenciaFornecedor(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                         vIDFornecedor, 0);
      // Atualizar dados Cotação fornecedor
      vArquivo := Self.MoverPlanilhaProposta(pFile);
      AtualizarPlanilha(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger, vIdPropostaForn, 'PROPOSTA', vArquivo, vNomeResponsavel, vDiasEntrega, vDiasPagto);
    finally
      // Fecha o Microsoft Excel
      if not VarIsEmpty(objExcel) then
      begin
        objExcel.Quit;
        objExcel := Unassigned;
        AbaXLS := Unassigned;
        Result := True;
      end;
    end;
  finally
    DestruirSplash();
  end;
end;

class function TCotacaoFornecedor.IncluirFornecedores(pCotacao: Integer;
  pRegistros: TCxGridDBTableView): Boolean;
Var
  I: Integer;
  vIdPessoa: Variant;
  Query: TFDQuery;
  vFornecedor: TFornecedor;
begin
  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vIdPessoa := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('FOR_ID').Index]);

    if (VerificaExistenciaFornecedor(pCotacao, vIdPessoa, 0) > 0) then
      Continue;

    vFornecedor := UClassFornecedor.RetornarDadosFornecedor(vIdPessoa);
    Query := TFDQuery.Create(nil);
    try
      if not(vFornecedor.ForId > 0) then
        Continue;

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCotacao.fdtrnsCotacao;

      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_COTACAO_FORNECEDOR (COTF_ID,                      ');
      Query.SQL.Add('                                              COTF_EMPRESA,                 ');
      Query.SQL.Add('                                              COTF_COTACAO,                 ');
      Query.SQL.Add('                                              COTF_FORNECEDOR,              ');
      Query.SQL.Add('                                              COTF_EMAIL,                   ');
      Query.SQL.Add('                                              COTF_TELEFONE)                ');
      Query.SQL.Add('                                     values (:COTF_ID,                      ');
      Query.SQL.Add('                                             :COTF_EMPRESA,                 ');
      Query.SQL.Add('                                             :COTF_COTACAO,                 ');
      Query.SQL.Add('                                             :COTF_FORNECEDOR,              ');
      Query.SQL.Add('                                             :COTF_EMAIL,                   ');
      Query.SQL.Add('                                             :COTF_TELEFONE)                ');
      Query.SQL.Add('                                   matching (COTF_ID) ');


      Query.ParamByName('COTF_ID').AsInteger         := TGlobal.GetInstance.proximoID('TB_COTACAO_FORNECEDOR', False);
      Query.ParamByName('COTF_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('COTF_COTACAO').AsInteger    := pCotacao;
      Query.ParamByName('COTF_FORNECEDOR').AsInteger := vFornecedor.ForId;
      Query.ParamByName('COTF_EMAIL').AsString       := vFornecedor.ForEmail;
      Query.ParamByName('COTF_TELEFONE').AsString    := vFornecedor.ForCelular;

      Query.ExecSQL;

    finally
      FreeAndNil(Query);
      FreeAndNil(vFornecedor);
    end;
  end;
end;

class procedure TCotacaoFornecedor.IniciarCadastro(Acao: string;
  pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    Self.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Insert;

    // 3 - Buscar o ultimo sequencial
//    DMCotacao.fdqryTB_COTACAO_FORNECEDORCOTF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAO_FORNECEDORCOTF_COTACAO.AsInteger := pAbertura.pInteger01;
    DMCotacao.fdqryTB_COTACAO_FORNECEDORCOTF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO_FORNECEDOR', False);

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO_FORNECEDOR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
  end;
end;

class function TCotacaoFornecedor.MoverPlanilhaProposta(pArquivo: String): String;
var
  vCaminhoImportados, vArquivo: string;

begin

  vCaminhoImportados := DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString + '\Importados\';
  vArquivo := vCaminhoImportados + ExtractFileName(pArquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(vCaminhoImportados)) then
    CreateDir(vCaminhoImportados);  //movo o arquivo original para a pasta de retorno lidos

  MoveFile(PChar(pArquivo),PChar(vArquivo));
  //se depois de mover o arquivo ainda continuar na pasta de origem e o mesmo existir na pasta de retorno lidos deleto da pasta de origem
  if (FileExists(PChar(pArquivo)) And FileExists(PChar(vArquivo))) then
    deletefile(PChar(pArquivo));

  Result := vArquivo;
end;

class function TCotacaoFornecedor.VerificaExistenciaFornecedor(pCotacao,
  pFornecedor, pId: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('     tb_cotacao_fornecedor.cotf_id                        ');
    Query.SQL.Add(' from tb_cotacao_fornecedor                                  ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('       (tb_cotacao_fornecedor.cotf_cotacao = :cotf_cotacao)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_fornecedor.cotf_fornecedor = :cotf_fornecedor)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_fornecedor.cotf_id <> :cotf_id)           ');

    Query.ParamByName('cotf_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('cotf_fornecedor').AsInteger := pFornecedor;
    Query.ParamByName('cotf_id').AsInteger   := pId;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('cotf_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
