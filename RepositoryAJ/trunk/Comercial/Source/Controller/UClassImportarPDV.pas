unit UClassImportarPDV;

interface

// Importação de dados PDV
  procedure AbrirQueryImportarPDV(pPDV_Id: Integer);
  procedure AbrirQueryImportarPDVItem(pPDV_Id: Integer);
  procedure FecharQueryPDV();
  procedure FecharQueryPDVItem();
  procedure CalcularValorNFImportada();
  procedure FinalizarImportacaoNF(pBotao: string);
  procedure ZerarAjustePDV();
// Itens
  procedure AlterarSelecaoItens(pSelecionar: string);

implementation


uses UDMPDV, UClassGlobal, System.SysUtils, db,
  UClassNotaFiscalEmitida, UClassNaturezaOperacao, UClassProduto;

// Importação de dados PDV
procedure AbrirQueryImportarPDV(pPDV_Id: Integer);
begin
  // Abrir query itens
  UClassImportarPDV.AbrirQueryImportarPDVItem(pPDV_Id);
  // Abrir Query para Importação do PDV
  DMPDV.fdqryIMPORTAR_PDV.Close;
  DMPDV.fdqryIMPORTAR_PDV.ParamByName('pdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPDV.fdqryIMPORTAR_PDV.ParamByName('pdv_id').AsInteger := pPDV_Id;
  DMPDV.fdqryIMPORTAR_PDV.Open;
end;

procedure AbrirQueryImportarPDVItem(pPDV_Id: Integer);
begin
  DMPDV.fdqryIMPORTAR_PDV_ITEM.Close;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.ParamByName('pdv_item_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.ParamByName('pdv_item_venda_id').AsInteger := pPDV_Id;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.Open;
end;

procedure FecharQueryPDV();
begin
  DMPDV.fdqryIMPORTAR_PDV.Close;
  if (DMPDV.fdtransPDV.Active) then
    DMPDV.fdtransPDV.Commit;
end;

procedure FecharQueryPDVItem();
begin
  DMPDV.fdqryIMPORTAR_PDV_ITEM.Close;
end;

procedure CalcularValorNFImportada();
var
  vRegistro: TBookmark;
begin
  // Percorrer Query Item PDV gravando valores que serão importados pra NF
  vRegistro := DMPDV.fdqryIMPORTAR_PDV_ITEM.GetBookmark;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.DisableControls;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.First;
  while not(DMPDV.fdqryIMPORTAR_PDV_ITEM.Eof) do
  begin
    // Coloca Query de itens em edição
    if not (DMPDV.fdqryIMPORTAR_PDV_ITEM.State in [dsEdit]) then
      DMPDV.fdqryIMPORTAR_PDV_ITEM.Edit;
    // Calcular Valor se Item estiver selecionado
    if (DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_SELECIONADO.AsString = 'S') then
    begin
      DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO_NF.AsCurrency := (DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO.AsCurrency * DMPDV.fdqryIMPORTAR_PDVPDV_AJUSTE.AsCurrency) / 100;
      DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_TOTAL_NF.AsCurrency := (DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO_NF.AsCurrency * DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PROD_QTD.AsFloat);
    end
    else
    begin
      DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_PRECO_NF.AsCurrency := 0;
      DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_TOTAL_NF.AsCurrency := 0;
    end;
    // Grava alterações
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Post;
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Next;
  end;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.EnableControls;
  if (vRegistro <> nil) and (DMPDV.fdqryIMPORTAR_PDV_ITEM.RecordCount > 0) then
  begin
    DMPDV.fdqryIMPORTAR_PDV_ITEM.GotoBookmark(vRegistro);
    DMPDV.fdqryIMPORTAR_PDV_ITEM.FreeBookmark(vRegistro);
  end;

  // Calcular Valor Cabeçalho PDV
  if not(DMPDV.fdqryIMPORTAR_PDV.State in [dsEdit]) then
    DMPDV.fdqryIMPORTAR_PDV.Edit;

  DMPDV.fdqryIMPORTAR_PDV.OnCalcFields(DMPDV.fdqryIMPORTAR_PDV);
  DMPDV.fdqryIMPORTAR_PDVPDV_TOTAL_NOTA.AsCurrency := DMPDV.fdqryIMPORTAR_PDVFC_PDV_TOTAL_NF.AsCurrency;

  if (DMPDV.fdqryIMPORTAR_PDV.State in [dsEdit]) then
    DMPDV.fdqryIMPORTAR_PDV.Post;
end;

// Itens
procedure AlterarSelecaoItens(pSelecionar: string);
var
  registro: TBookmark;
begin
  registro := DMPDV.fdqryIMPORTAR_PDV_ITEM.GetBookmark;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.DisableControls;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.First;
  while not(DMPDV.fdqryIMPORTAR_PDV_ITEM.Eof) do
  begin
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Edit;
    DMPDV.fdqryIMPORTAR_PDV_ITEMPDV_ITEM_SELECIONADO.AsString := pSelecionar;
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Post;
    DMPDV.fdqryIMPORTAR_PDV_ITEM.Next;
  end;
  DMPDV.fdqryIMPORTAR_PDV_ITEM.EnableControls;
  if (Registro <> nil) and (DMPDV.fdqryIMPORTAR_PDV_ITEM.RecordCount > 0) then
  begin
    DMPDV.fdqryIMPORTAR_PDV_ITEM.GotoBookmark(Registro);
    DMPDV.fdqryIMPORTAR_PDV_ITEM.FreeBookmark(Registro);
  end;
  if (DMPDV.fdtransPDV.Active) then
    DMPDV.fdtransPDV.CommitRetaining;
end;

procedure FinalizarImportacaoNF(pBotao: string);
begin
  if (pBotao = 'CON') then
  begin
    // Importar para NF
    UClassNotaFiscalEmitida.ImportarPDV();
  end
  else
  if (pBotao = 'CAN') then
  begin
    UClassImportarPDV.ZerarAjustePDV();
  end;
  // Desmarcar Todos
  if (DMPDV.fdqryIMPORTAR_PDV_ITEM.Active) then
    UClassImportarPDV.AlterarSelecaoItens('N');
  // Comitar
  if (DMPDV.fdtransPDV.Active) then
    DMPDV.fdtransPDV.Commit;
  // Fechar Querys
  UClassImportarPDV.FecharQueryPDVItem;
  UClassImportarPDV.FecharQueryPDV;
end;

procedure ZerarAjustePDV();
begin
  if not(DMPDV.fdqryIMPORTAR_PDV.State in [dsEdit]) then
    DMPDV.fdqryIMPORTAR_PDV.Edit;
  DMPDV.fdqryIMPORTAR_PDVPDV_AJUSTE.AsCurrency := 0;
  UClassImportarPDV.CalcularValorNFImportada;
end;

end.
