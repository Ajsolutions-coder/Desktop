unit UGeradorRelatorio;

interface

uses UClassGlobal, UDMGeradorRelatorios, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
     Forms, IniFiles, Windows, Classes, Messages, Dialogs, frxClass, ClientClassesUnit1,
     frxDBSet, Vcl.Controls, Wpp.Manager, Wpp.Types;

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

procedure ExcluirArquivoRelatorio(rel: integer);
procedure PrepararRelatorio(rel: integer; id: Integer = 0; id2: Integer = 0; pVariosID: String = '';
                            pBuscarArquivo: Boolean = True; pPreview: Boolean = True; pDialog: Boolean = True;
                            pImprimir: Boolean = True; pCaminhoImpressora: string = ''; pNrVias: Integer = 1;
                            Tela:String = ''; pVia1: String = ''; pVia2: String = ''; pMesa:String=''; pComanda: String = ''; pProduto:String = ''; pQuantidade: string = ''; pSetor: String = '');
procedure EnviarImpressaoEmail(rel, id: Integer; pVariosIds, pEmail: string; pAssunto: String = ''; pMsg: String = ''; pDestinatarios: TStringList = nil; pAnexos: TStringList = nil);
procedure AbreRelatorio(rel: integer);
function NovoRelatorio(pPastaMae, pNome, pDescricao: string; pTag: Integer; exportar, cliente, empresa, vendedor, periodo: Boolean): Boolean;
function NovoRelatorioApartirFR3(pPastaMae, pNome, pDescricao: string; pTag: Integer; exportar: Boolean): Boolean;
function SalvarComo(pPastaMae, pNome, pDescricao: string; pTag: Integer): Boolean;
function AlterarNomeRelatorio(pNome, pDescricao: string; exportar, cliente, empresa, vendedor, periodo: Boolean): Boolean;
function AlterarPastaRelatorio(pPastaMae: String; pTag: Integer): Boolean;
function RetornarDadosRelatorio(pCDArquivo: string): TRelatorio;
procedure EnviarImpressaoWhatsApp(rel, id: Integer; pTelefone: string; pAssunto: String = ''; pMsg: String = ''; VariosIds: String = ''; Tipo: String = 'PDF');
procedure CorrigirDatasetsRelatorio(Report: TfrxReport);



implementation

uses UClassFormulario;

var
  FileName: string;
  stRelatorio: TFileStream;

procedure ExcluirArquivoRelatorio(rel: integer);
var
  Arquivo: String;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel Temp\Rel-' + intTostr(Rel) + '.fr3';
  if FileExists(Arquivo) then
    DeleteFile(PChar(Arquivo));
end;

procedure PrepararRelatorio(rel: integer; id: Integer = 0; id2: Integer = 0; pVariosID: String = '';
                            pBuscarArquivo: Boolean = True; pPreview: Boolean = True; pDialog: Boolean = True;
                            pImprimir: Boolean = True; pCaminhoImpressora: string = ''; pNrVias: Integer = 1;
                            Tela: String = ''; pVia1: String = ''; pVia2: String = '';pMesa:String=''; pComanda: String = ''; pProduto:String = ''; pQuantidade: string = ''; pSetor: String = '');
var
  Arquivo, CaminhoImg, vDiretorio: String;
  vEmpresa: Integer;
begin
  vEmpresa := TGlobal.GetInstance.EmpId;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
  if not(Rel > 0) then
    Exit;

  vDiretorio := ExtractFilePath(Application.ExeName) + 'Rel Temp';
  if (not (DirectoryExists(vDiretorio))) then
    CreateDir(vDiretorio);

  Arquivo := vDiretorio + '\' + 'Rel-' + intTostr(Rel) + '.fr3';
  if not(FileExists(Arquivo)) then
    pBuscarArquivo := True;

  if (pBuscarArquivo) then
  begin
    DMGeradorRelatorios.fdqry_relatorio.close;
    DMGeradorRelatorios.fdqry_relatorio.ParamByName('arquivo').Value := intTostr(Rel);
    DMGeradorRelatorios.fdqry_relatorio.Open;
    DMGeradorRelatorios.fdqry_relatorioARQUIVO.SaveToFile(Arquivo);
    DMGeradorRelatorios.fdqry_relatorio.close;
  end;
  try
    DMGeradorRelatorios.frxPreview.LoadFromFile(Arquivo);
    CorrigirDatasetsRelatorio(DMGeradorRelatorios.frxPreview);

    DMGeradorRelatorios.frxPreview.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
    DMGeradorRelatorios.frxPreview.Variables['NomeFantasia'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMGeradorRelatorios.frxPreview.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
    DMGeradorRelatorios.frxPreview.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
    DMGeradorRelatorios.frxPreview.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMGeradorRelatorios.frxPreview.Variables['Numero'] := QuotedStr(TGlobal.GetInstance.EmpNumero);
    DMGeradorRelatorios.frxPreview.Variables['Bairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
    DMGeradorRelatorios.frxPreview.Variables['CEP'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
    DMGeradorRelatorios.frxPreview.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
    DMGeradorRelatorios.frxPreview.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
    DMGeradorRelatorios.frxPreview.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
    DMGeradorRelatorios.frxPreview.Variables['Celular'] := QuotedStr(TGlobal.GetInstance.EmpCelular);
    DMGeradorRelatorios.frxPreview.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
    DMGeradorRelatorios.frxPreview.Variables['Email'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
    DMGeradorRelatorios.frxPreview.Variables['CodigoEmpresa']  := QuotedStr(IntToStr(vEmpresa));
    DMGeradorRelatorios.frxPreview.Variables['ID'] := QuotedStr(IntToStr(Id));
    DMGeradorRelatorios.frxPreview.Variables['ID2'] := QuotedStr(IntToStr(Id2));
    DMGeradorRelatorios.frxPreview.Variables['VARIOSID'] := iif(pVariosID = '', QuotedStr(IntToStr(Id)), QuotedStr(pVariosID));
    DMGeradorRelatorios.frxPreview.Variables['IdUsuarioLogado'] := QuotedStr(IntTostr(TGlobal.GetInstance.UsuId));
    DMGeradorRelatorios.frxPreview.Variables['NomeUsuarioLogado'] := QuotedStr(TGlobal.GetInstance.UsuNome);
    DMGeradorRelatorios.frxPreview.Variables['IdVendedorUsuarioLogado'] := QuotedStr(IntToStr(TGlobal.GetInstance.UsuVendedor));
    DMGeradorRelatorios.frxPreview.Variables['TelaOrigem'] := QuotedStr(Tela);


    DMGeradorRelatorios.frxPreview.Variables['Mesa'] := QuotedStr(pMesa);
    DMGeradorRelatorios.frxPreview.Variables['Comanda'] := QuotedStr(pComanda);
    DMGeradorRelatorios.frxPreview.Variables['DescricaoProduto'] := QuotedStr(pProduto);
    DMGeradorRelatorios.frxPreview.Variables['Quantidade'] := QuotedStr(pQuantidade);
    DMGeradorRelatorios.frxPreview.Variables['Setor'] := QuotedStr(pSetor);

    if (pVia1 <> '') then
      DMGeradorRelatorios.frxPreview.Variables['via1'] := pVia1;

    if (pVia2 <> '') then
      DMGeradorRelatorios.frxPreview.Variables['via2'] := pVia2;


    CaminhoImg := EmptyStr;
    if (Assigned(TGlobal.GetInstance.EmpLogo)) then
    begin
      try
        CaminhoImg := ExtractFilePath(Application.ExeName) + 'LogoTemp.bmp';
        TGlobal.GetInstance.RetornarLogoEmpresa.SaveToFile(CaminhoImg);
      except
        try
          CaminhoImg := ExtractFilePath(Application.ExeName) + 'LogoTemp.png';
          TGlobal.GetInstance.RetornarLogoEmpresa.SaveToFile(CaminhoImg);
        except
          try
            CaminhoImg := ExtractFilePath(Application.ExeName) + 'LogoTemp.jpg';
            TGlobal.GetInstance.RetornarLogoEmpresa.SaveToFile(CaminhoImg);
          except

          end;
        end;
      end;
      DMGeradorRelatorios.frxPreview.Variables['Logomarca'] := QuotedStr(CaminhoImg);
    end;

    // Funções
    DMGeradorRelatorios.frxPreview.AddFunction('function valorPorExtenso(Vlr: Real): string', 'Minhas Funções', 'Retorna valor por extenso');
    DMGeradorRelatorios.frxPreview.AddFunction('procedure ExecutarSQL(var Sql: string)', 'Minhas Funções', 'Executa Comando SQL');
    DMGeradorRelatorios.frxPreview.AddFunction('procedure FrFileExists(FileName : string):boolean', 'Minhas Funções', 'Verifica se Existe Arquivo');

    DMGeradorRelatorios.frxPreview.PrintOptions.ShowDialog := pDialog;
    if (pCaminhoImpressora = EmptyStr) then
      DMGeradorRelatorios.frxPreview.PrintOptions.Printer := TGlobal.GetInstance.RetornarNomeImpressoraPadrao
    else
      DMGeradorRelatorios.frxPreview.PrintOptions.Printer := pCaminhoImpressora;
    if (pNrVias > 1) then
      DMGeradorRelatorios.frxPreview.PrintOptions.Copies := pNrVias
    else
      DMGeradorRelatorios.frxPreview.PrintOptions.Copies := 1;

    DMGeradorRelatorios.frxPreview.ShowProgress := False;

    if pPreview then
    begin
      try
        DMGeradorRelatorios.frxPreview.EngineOptions.SilentMode := false;
        DMGeradorRelatorios.frxPreview.EngineOptions.NewSilentMode := simMessageBoxes;
        DMGeradorRelatorios.frxPreview.ShowReport;
      except
        on E : Exception do
        begin
            raise Exception.Create('Erro no show report: ' + E.Message);
        end;
      end;
    end
    else
    begin
      try
        DMGeradorRelatorios.frxPreview.EngineOptions.SilentMode := true;
        DMGeradorRelatorios.frxPreview.EngineOptions.NewSilentMode := simSilent;
        DMGeradorRelatorios.frxPreview.PrepareReport();
      except
        on E : Exception do
        begin
            raise Exception.Create('Erro no prepare report: ' + E.Message);
        end;
      end;

      if pImprimir then
      begin
        try
          DMGeradorRelatorios.frxPreview.Print;
        except
          on E : Exception do
          begin
              raise Exception.Create('Erro no print: ' + E.Message);
          end;
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro na impressão: ' + E.Message);
    end;
  end;
end;

procedure EnviarImpressaoEmail(rel, id: Integer; pVariosIds, pEmail: string; pAssunto: String = ''; pMsg: String = ''; pDestinatarios: TStringList = nil; pAnexos: TStringList = nil);
var
  Arquivo, vAssunto, vMsg: string;
  vAnexos, vDestinatario: TStringList;
begin
  if rel > 0 then
  begin
    UGeradorRelatorio.PrepararRelatorio(rel, id, 0, pVariosIds, True, False, False, False, '', 1);
    Arquivo := 'Imp-' + intTostr(Rel) + '.pdf';

    DMGeradorRelatorios.frxPDFExport1.FileName := Arquivo;
    DMGeradorRelatorios.frxPDFExport1.DefaultPath := ExtractFilePath(Application.ExeName) + 'Rel Temp';
    DMGeradorRelatorios.frxPDFExport1.ShowDialog := False;
    DMGeradorRelatorios.frxPDFExport1.ShowProgress := False;
    DMGeradorRelatorios.frxPDFExport1.OverwritePrompt := False;
    DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1);
  end;
  vAnexos := TStringList.Create;
  vAnexos.Clear;
  vDestinatario := TStringList.Create;
  vDestinatario.Clear;

  try
    if Assigned(pAnexos) then
      vAnexos.AddStrings(pAnexos);
     if rel > 0 then
      vAnexos.Add(ExtractFilePath(Application.ExeName) + 'Rel Temp\' +  Arquivo);

    if Assigned(pDestinatarios) then
      vDestinatario.AddStrings(pDestinatarios)
    else
      vDestinatario.Add(pEmail);

    DMGeradorRelatorios.fdqry_relatorio.close;
    DMGeradorRelatorios.fdqry_relatorio.ParamByName('arquivo').Value := intTostr(Rel);
    DMGeradorRelatorios.fdqry_relatorio.Open;

    if (pAssunto = EmptyStr) and ( rel > 0 ) then
      vAssunto := 'Relatório - ' + DMGeradorRelatorios.fdqry_relatorioNOME.AsString
    else
      vAssunto := pAssunto;

    if (pMsg = EmptyStr) and ( rel > 0 ) then
      vMsg := 'Segue em anexo ' + DMGeradorRelatorios.fdqry_relatorioNOME.AsString + ' emitido pela empresa: ' + TGlobal.GetInstance.EmpRazao_social
    else
      vMsg := pMsg;

    TGlobal.GetInstance.EnviarEmailRelatorio(vAssunto,
                                             vMsg,
                                             vAnexos,
                                             vDestinatario);

  finally
    DMGeradorRelatorios.fdqry_relatorio.close;
    FreeAndNil(vAnexos);
    FreeAndNil(vDestinatario);
  end;

end;

procedure EnviarImpressaoWhatsApp(rel, id: Integer; pTelefone: string; pAssunto: String = ''; pMsg: String = ''; VariosIds: String = ''; Tipo: String = 'PDF');
var
  Arquivo, vAssunto, vMsg: string;
  vAnexos, vDestinatario: TStringList;
  Funcoes: TFuncoesClient;
  vRetorno: String;
  vHint: THintWindow;
begin
  if VariosIds <> '' then
  UGeradorRelatorio.PrepararRelatorio(rel, id, 0, VariosIds, True, False, False, False, '', 1)
  else
  UGeradorRelatorio.PrepararRelatorio(rel, id, 0, '', True, False, False, False, '', 1);

  if Tipo = 'PDF' then
   Arquivo := 'Imp-' + intTostr(Rel) + '-Id-' + intTostr(id) + '.pdf'
  else
   Arquivo := 'Imp-' + intTostr(Rel) + '-Id-' + intTostr(id) + '.jpg';

  DMGeradorRelatorios.frxPDFExport1.FileName := Arquivo;
  DMGeradorRelatorios.frxPDFExport1.DefaultPath := TGlobal.GetInstance.EmpcWhatsUpPasta;
  DMGeradorRelatorios.frxPDFExport1.ShowDialog := False;
  DMGeradorRelatorios.frxPDFExport1.ShowProgress := False;
  DMGeradorRelatorios.frxPDFExport1.OverwritePrompt := False;

  if not(DirectoryExists(TGlobal.GetInstance.EmpcWhatsUpPasta)) then
    CreateDir(TGlobal.GetInstance.EmpcWhatsUpPasta);

  if FileExists(TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo) then
       DeleteFile(pChar(TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo));

  if Tipo = 'PDF' then
    DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1)
  else
  begin
    DMGeradorRelatorios.frxJPEGExport1.FileName := Arquivo;
    DMGeradorRelatorios.frxJPEGExport1.DefaultPath := TGlobal.GetInstance.EmpcWhatsUpPasta;
    DMGeradorRelatorios.frxJPEGExport1.ShowDialog := False;
    DMGeradorRelatorios.frxJPEGExport1.ShowProgress := False;
    DMGeradorRelatorios.frxJPEGExport1.OpenAfterExport := False;
    DMGeradorRelatorios.frxJPEGExport1.OverwritePrompt := False;
    DMGeradorRelatorios.frxJPEGExport1.SeparateFiles := false;
    DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxJPEGExport1);
  end;

  vAnexos := TStringList.Create;
  vAnexos.Clear;
  vDestinatario := TStringList.Create;
  vDestinatario.Clear;

  try

    DMGeradorRelatorios.fdqry_relatorio.close;
    DMGeradorRelatorios.fdqry_relatorio.ParamByName('arquivo').Value := intTostr(Rel);
    DMGeradorRelatorios.fdqry_relatorio.Open;

    if (trim(pAssunto) = EmptyStr) then
      vAssunto := 'Relatório - ' + DMGeradorRelatorios.fdqry_relatorioNOME.AsString
    else
      vAssunto := pAssunto;

    if (trim(pMsg) = EmptyStr) then
      vMsg := 'Segue em anexo ' + DMGeradorRelatorios.fdqry_relatorioNOME.AsString + ' Id: ' + IntTostr(id) + ' emitido pela empresa: ' + TGlobal.GetInstance.EmpFantasia
    else
      vMsg := pMsg;

    // tratar o tipo de WhatsApp Node ou Antigo

    if (TGlobal.GetInstance.EmpcWhatsUpTipo = 'N') then
    begin
      if Tipo = 'PDF' then
        TWppManager.Request(hmPost, wrPDF, wpAceito, pTelefone, vAssunto + ' - ' + vMsg, TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo)
      else
        TWppManager.Request(hmPost, wrImagem, wpAceito, pTelefone, vAssunto + ' - ' + vMsg, TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo);
    end
    else
    begin
      // envia mensagem whatsapp
      DMBase.conWhatsUp.Host := TGlobal.GetInstance.EmpcWhatsUpIp;
      DMBase.conWhatsUp.Port := StrToIntDef(TGlobal.GetInstance.EmpcWhatsUpPorta, 0);

      Funcoes := TFuncoesClient.Create(DMBase.conWhatsUp, false);
      try
        try
          if pAssunto <> '' then
            vRetorno := Funcoes.waArquivo(pAssunto + ' - ' + pMsg, pTelefone, TGlobal.GetInstance.Empid, TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo, '')
          else
            vRetorno := Funcoes.waArquivo(pMsg, pTelefone, TGlobal.GetInstance.EmpId, TGlobal.GetInstance.EmpcWhatsUpPasta + '\' + Arquivo, '');

          if (vRetorno <> '0') then
          begin
            MessageDlg(vRetorno , mtWarning, [mbOK], 0);
          end
          else
          begin
            Funcoes.waMensagem(vMsg, pTelefone, TGlobal.GetInstance.EmpId);
            vHint := TGlobal.GetInstance.MensagemAviso('WhatsApp enviado com sucesso!', 1000);
            try
            finally
              FreeAndNil(vHint);
            end;
          end;
        except
          on E : Exception do
          begin
            MessageDlg('Erro ao enviar mensagem Whatsapp. ' + sLineBreak +
                       'Verifique se WhatsUP foi iniciado.' + sLineBreak +
                       'Verifique se o celular ' + Tglobal.GetInstance.FormataTelefone(pTelefone) + ' está correto,' , mtWarning, [mbOK], 0);
          end;
        end
      finally
        FreeAndNil(Funcoes);
      end;
    end;


  finally
    DMGeradorRelatorios.fdqry_relatorio.close;
    FreeAndNil(vAnexos);
    FreeAndNil(vDestinatario);
  end;

end;


procedure AbreRelatorio(rel: integer);
begin
  try
    UGeradorRelatorio.PrepararRelatorio(rel);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

function NovoRelatorio(pPastaMae, pNome, pDescricao: string; pTag: Integer; exportar, cliente, empresa, vendedor, periodo: Boolean): Boolean;
begin
  Result := False;
  FileName := ExtractFilePath(Application.ExeName) + 'Rel.dll';
  stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
  try
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
    try
      DMGeradorRelatorios.fdqry_relatorios.insert;
      DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorRelatorios.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorRelatorios.fdqry_relatoriosNOME.value := pNome;
      DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorRelatorios.fdqry_relatoriosEXPORTAR.AsString := iif(exportar, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosCLIENTE_APP.AsString := iif(cliente, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosVENDEDOR_APP.AsString := iif(vendedor, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosEMPRESA_APP.AsString := iif(empresa, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosPERIODO_APP.AsString := iif(periodo, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
      DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      DMGeradorRelatorios.fdqry_relatorios.Post;
      UClassFormulario.AtualizarAcaoRelatorio(DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              'Relatório - ' + DMGeradorRelatorios.fdqry_relatoriosNOME_PASTA.AsString + ' - ' + DMGeradorRelatorios.fdqry_relatoriosNOME.AsString);
      DMGeradorRelatorios.fdtrnsRel.Commit;
      Result := True;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function NovoRelatorioApartirFR3(pPastaMae, pNome, pDescricao: string; pTag: Integer; exportar: Boolean): Boolean;
var
  OpenDialog: TOpenDialog;
begin
  REsult := False;
  FileName := ExtractFilePath(Application.ExeName) + 'RelTemp.dll';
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
  stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
  try
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
    try
      DMGeradorRelatorios.fdqry_relatorios.insert;
      DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorRelatorios.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorRelatorios.fdqry_relatoriosNOME.value := pNome;
      DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorRelatorios.fdqry_relatoriosEXPORTAR.AsString := iif(exportar, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
      DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      DMGeradorRelatorios.fdqry_relatorios.Post;
      UClassFormulario.AtualizarAcaoRelatorio(DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              'Relatório - ' + DMGeradorRelatorios.fdqry_relatoriosNOME_PASTA.AsString + ' - ' + DMGeradorRelatorios.fdqry_relatoriosNOME.AsString);
      DMGeradorRelatorios.fdtrnsRel.Commit;
      Result := True;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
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
  FileName := ExtractFilePath(Application.ExeName) + 'RelTemp.dll';
  DMGeradorRelatorios.fdqry_relatoriosARQUIVO.SaveToFile(FileName);
  stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
  try
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
    try
      DMGeradorRelatorios.fdqry_relatorios.insert;
      DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.value := inttostr(pTag);
      DMGeradorRelatorios.fdqry_relatoriosCDPASTAMAE.value := pPastaMae;
      DMGeradorRelatorios.fdqry_relatoriosNOME.value := pNome;
      DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.value := pDescricao;
      DMGeradorRelatorios.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
      DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      DMGeradorRelatorios.fdqry_relatorios.Post;
      UClassFormulario.AtualizarAcaoRelatorio(DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              'Relatório - ' + DMGeradorRelatorios.fdqry_relatoriosNOME_PASTA.AsString + ' - ' + DMGeradorRelatorios.fdqry_relatoriosNOME.AsString);
      DMGeradorRelatorios.fdtrnsRel.Commit;
      Result := True;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function AlterarNomeRelatorio(pNome, pDescricao: string; exportar, cliente, empresa, vendedor, periodo: Boolean): Boolean;
begin
  try
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
    try
      DMGeradorRelatorios.fdqry_relatorios.Edit;
      DMGeradorRelatorios.fdqry_relatoriosNOME.AsString := pNome;
      DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.AsString := pDescricao;
      DMGeradorRelatorios.fdqry_relatoriosEXPORTAR.AsString := iif(exportar, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosCLIENTE_APP.AsString := iif(cliente, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosEMPRESA_APP.AsString := iif(empresa, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosVENDEDOR_APP.AsString := iif(vendedor, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosPERIODO_APP.AsString := iif(periodo, 'S', 'N');
      DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      DMGeradorRelatorios.fdqry_relatorios.Post;

      UClassFormulario.AtualizarAcaoRelatorio(DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              'Relatório - ' + DMGeradorRelatorios.fdqry_relatoriosNOME_PASTA.AsString + ' - ' + DMGeradorRelatorios.fdqry_relatoriosNOME.AsString);
      DMGeradorRelatorios.fdtrnsRel.Commit;
      Result := True;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

function AlterarPastaRelatorio(pPastaMae: String; pTag: Integer): Boolean;
var
  vArqAtual: String;
begin
  try
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
    try
      vArqAtual := DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString;
      DMGeradorRelatorios.fdqry_relatorios.Edit;
      DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.Value := inttostr(pTag);
      DMGeradorRelatorios.fdqry_relatoriosCDPASTAMAE.Value := pPastaMae;
      DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      DMGeradorRelatorios.fdqry_relatorios.Post;

      UClassFormulario.AtualizarAcaoRelatorio(vArqAtual, DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsString,
                                              'Relatório - ' + DMGeradorRelatorios.fdqry_relatoriosNOME_PASTA.AsString + ' - ' + DMGeradorRelatorios.fdqry_relatoriosNOME.AsString);
      DMGeradorRelatorios.fdtrnsRel.Commit;
      Result := True;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
    end;
  finally
    FreeAndNil(stRelatorio);
  end;
end;

//  case CodigoForm of
//    1:begin
//      FileName := ExtractFilePath(Application.ExeName) + 'Rel.dll';
//      stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
//      PastaMae := frmGeradorRelatorio.Tree_PastaRelatorio.PegaCdPasta(frmGeradorRelatorio.Tree_PastaRelatorio.selected);
//      frmGeradorRelatorio.fdqry_relatorios.insert;
//      frmGeradorRelatorio.fdqry_relatoriosCDARQUIVO.value := inttostr(TagNovoRel);
//      frmGeradorRelatorio.fdqry_relatoriosCDPASTAMAE.value := PastaMae;
//      frmGeradorRelatorio.fdqry_relatoriosNOME.value := edt_nome.text;
//      frmGeradorRelatorio.fdqry_relatoriosDESCRICAO.value := edt_descricao.Text;
//      Try
//        frmGeradorRelatorio.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
//      Finally
//        stRelatorio.Free;
//      End;
//      //frmGeradorRelatorio.cds_relatorios.post;
//
//      if not FrmPrincipalGeradorRel.fdtrnsRel.Active then
//        FrmPrincipalGeradorRel.fdtrnsRel.StartTransaction;// Inicio a transacao
//      try
//        frmGeradorRelatorio.fdqry_relatorios.Post;
//        FrmPrincipalGeradorRel.fdtrnsRel.Commit;
//      except
//        if FrmPrincipalGeradorRel.fdtrnsRel.Active then
//          FrmPrincipalGeradorRel.fdtrnsRel.Rollback;
//      end;
//      frmGeradorRelatorio.ModificouRelatorios := true;
//      frmGeradorRelatorio.MostraRelatorios(Sender);
//    end;
//    2:begin
//      frmGeradorRelatorio.fdqry_relatorios.edit;
//      frmGeradorRelatorio.fdqry_relatoriosNOME.value := edt_nome.text;
//      frmGeradorRelatorio.fdqry_relatoriosDESCRICAO.value := edt_descricao.Text;
//      //frmGeradorRelatorio.cds_relatorios.post;
//
//      if not FrmPrincipalGeradorRel.fdtrnsRel.Active then
//        FrmPrincipalGeradorRel.fdtrnsRel.StartTransaction;// Inicio a transacao
//      try
//        frmGeradorRelatorio.fdqry_relatorios.post;
//        FrmPrincipalGeradorRel.fdtrnsRel.Commit;
//      except
//        if FrmPrincipalGeradorRel.fdtrnsRel.Active then
//          FrmPrincipalGeradorRel.fdtrnsRel.Rollback;
//      end;
//      frmGeradorRelatorio.ModificouRelatorios := true;
//    end;
//    3:begin
//      if frmGeradorRelatorio.lvRelatorios.Items.Item[frmGeradorRelatorio.lvRelatorios.ItemIndex].Caption = edt_nome.text then
//      begin
//        MessageDlg('Já existe um relatório com esse nome! Altere o nome e tente novamente!', mtError, [mbOK], 0);
//        abort;
//      end;
//      FileName := ExtractFilePath(Application.ExeName) + 'Rel.dll';
//      frmGeradorRelatorio.fdqry_relatoriosARQUIVO.SaveToFile(FileName);
//      stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
//      PastaMae := frmGeradorRelatorio.fdqry_relatoriosCDPASTAMAE.Value;
//      frmGeradorRelatorio.fdqry_relatorios.Append;
//      frmGeradorRelatorio.fdqry_relatoriosCDARQUIVO.Value := inttostr(TagNovoRel);
//      frmGeradorRelatorio.fdqry_relatoriosCDPASTAMAE.value := PastaMae;
//      frmGeradorRelatorio.fdqry_relatoriosNOME.value := edt_nome.text;
//      frmGeradorRelatorio.fdqry_relatoriosDESCRICAO.value := edt_descricao.Text;
//      Try
//        frmGeradorRelatorio.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
//      Finally
//        stRelatorio.Free;
//      End;
//      //frmGeradorRelatorio.cds_relatorios.Post;
//
//      if not FrmPrincipalGeradorRel.fdtrnsRel.Active then
//        FrmPrincipalGeradorRel.fdtrnsRel.StartTransaction;// Inicio a transacao
//      try
//        frmGeradorRelatorio.fdqry_relatorios.post;
//        FrmPrincipalGeradorRel.fdtrnsRel.Commit;
//      except
//        if FrmPrincipalGeradorRel.fdtrnsRel.Active then
//          FrmPrincipalGeradorRel.fdtrnsRel.Rollback;
//      end;
//      frmGeradorRelatorio.ModificouRelatorios := true;
//    end;
//     5:begin
//      FileName := ExtractFilePath(Application.ExeName) + 'Rel.dll';
//
//      OpenDialog1.InitialDir := ExtractFilePath(Application.ExeName);
//      If OpenDialog1.Execute then
//      filename := opendialog1.FileName;
//
//      stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
//      PastaMae := frmGeradorRelatorio.Tree_PastaRelatorio.PegaCdPasta(frmGeradorRelatorio.Tree_PastaRelatorio.selected);
//      frmGeradorRelatorio.fdqry_relatorios.insert;
//      frmGeradorRelatorio.fdqry_relatoriosCDARQUIVO.value := inttostr(TagNovoRel);
//      frmGeradorRelatorio.fdqry_relatoriosCDPASTAMAE.value := PastaMae;
//      frmGeradorRelatorio.fdqry_relatoriosNOME.value := edt_nome.text;
//      frmGeradorRelatorio.fdqry_relatoriosDESCRICAO.value := edt_descricao.Text;
//      Try
//        frmGeradorRelatorio.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
//      Finally
//        stRelatorio.Free;
//      End;
//      //frmGeradorRelatorio.cds_relatorios.post;
//
//      if not FrmPrincipalGeradorRel.fdtrnsRel.Active then
//        FrmPrincipalGeradorRel.fdtrnsRel.StartTransaction;// Inicio a transacao
//      try
//        frmGeradorRelatorio.fdqry_relatorios.Post;
//        FrmPrincipalGeradorRel.fdtrnsRel.Commit;
//      except
//        if FrmPrincipalGeradorRel.fdtrnsRel.Active then
//          FrmPrincipalGeradorRel.fdtrnsRel.Rollback;
//      end;
//      frmGeradorRelatorio.ModificouRelatorios := true;
//      frmGeradorRelatorio.MostraRelatorios(Sender);
//    end;
//
//  end;

function RetornarDadosRelatorio(pCDArquivo: string): TRelatorio;
var
  Query: TFDQuery;
  vGrupo: TRelatorio;
begin
  vGrupo := TRelatorio.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGeradorRelatorios.fdtrnsRel;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     relatorioarquivo.cdarquivo,                          ');
    Query.SQL.Add('     relatorioarquivo.cdpastamae,                         ');
    Query.SQL.Add('     relatorioarquivo.nome,                               ');
    Query.SQL.Add('     relatorioarquivo.descricao,                          ');
    Query.SQL.Add('     relatorioarquivo.arquivo                             ');
    Query.SQL.Add(' from relatorioarquivo                                    ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (relatorioarquivo.cdarquivo = :cdarquivo)          ');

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

procedure CorrigirDatasetsRelatorio(Report: TfrxReport);
var
  i: Integer;
  DataSet: TObject;
begin
  if not Assigned(Report) or not Assigned(DMBase.fdconBase) then
    Exit;

  for i := 0 to Report.DataSets.Count - 1 do
  begin
    DataSet := Report.DataSets[i];
    if DataSet is TfrxDBDataset then
    begin
      if (TfrxDBDataset(DataSet).DataSet is TFDQuery) then
        TFDQuery(TfrxDBDataset(DataSet).DataSet).Connection := DMBase.fdconBase;
    end;
  end;
end;


end.
