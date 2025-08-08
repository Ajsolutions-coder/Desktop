unit UGeradorRelatorio;

interface

uses UClassGlobal, UDMGeradorRelatorios, DB, FireDAC.Comp.Client, UDMBase,
  SysUtils,
  Forms, IniFiles, Windows, Classes, Messages, Dialogs, frxClass;

Type
  TRelatorio = Class
  Protected
    FCDArquivo: string;
    FNome: string;
    FDescricao: string;

  Published
    property CDArquivo: string read FCDArquivo write FCDArquivo;
    property Nome: string read FNome write FNome;
    property Descricao: string read FDescricao write FDescricao;
  End;

procedure ExcluirArquivoRelatorio(rel: integer);
procedure PrepararRelatorio(rel: integer; id: integer = 0; id2: integer = 0;
  pBuscarArquivo: Boolean = True; pPreview: Boolean = True;
  pDialog: Boolean = True; pImprimir: Boolean = True;
  pCaminhoImpressora: string = ''; pNrVias: integer = 1);
procedure EnviarImpressaoEmail(rel, id: integer; pEmail: string);
procedure AbreRelatorio(rel: integer);
function RetornarDadosRelatorio(pCDArquivo: string): TRelatorio;

implementation

var
  FileName: string;
  stRelatorio: TFileStream;

procedure ExcluirArquivoRelatorio(rel: integer);
var
  Arquivo: String;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel Temp\Rel-' +
    intTostr(rel) + '.fr3';
  if FileExists(Arquivo) then
    DeleteFile(PChar(Arquivo));
end;

procedure PrepararRelatorio(rel: integer; id: integer = 0; id2: integer = 0;
  pBuscarArquivo: Boolean = True; pPreview: Boolean = True;
  pDialog: Boolean = True; pImprimir: Boolean = True;
  pCaminhoImpressora: string = ''; pNrVias: integer = 1);
var
  Arquivo, CaminhoImg, vDiretorio: String;
begin
  if not(rel > 0) then
    Exit;

  vDiretorio := ExtractFilePath(Application.ExeName) + 'Rel Temp';
  if (not(DirectoryExists(vDiretorio))) then
    CreateDir(vDiretorio);

  Arquivo := vDiretorio + '\' + 'Rel-' + intTostr(rel) + '.fr3';
  if not(FileExists(Arquivo)) then
    pBuscarArquivo := True;

  if (pBuscarArquivo) then
  begin
    DMGeradorRelatorios.fdqry_relatorio.close;
    DMGeradorRelatorios.fdqry_relatorio.ParamByName('arquivo').Value := intTostr(rel);
    DMGeradorRelatorios.fdqry_relatorio.Open;
    DMGeradorRelatorios.fdqry_relatorioARQUIVO.SaveToFile(Arquivo);
    DMGeradorRelatorios.fdqry_relatorio.close;
  end;
  try
    DMGeradorRelatorios.frxPreview.LoadFromFile(Arquivo);
    DMGeradorRelatorios.frxPreview.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
    DMGeradorRelatorios.frxPreview.Variables['NomeFantasia'] :=  QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMGeradorRelatorios.frxPreview.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
    DMGeradorRelatorios.frxPreview.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
    DMGeradorRelatorios.frxPreview.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMGeradorRelatorios.frxPreview.Variables['Numero'] :=  QuotedStr(TGlobal.GetInstance.EmpNumero);
    DMGeradorRelatorios.frxPreview.Variables['Bairro'] :=  QuotedStr(TGlobal.GetInstance.EmpBairro);
    DMGeradorRelatorios.frxPreview.Variables['CEP'] :=  QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
    DMGeradorRelatorios.frxPreview.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
    DMGeradorRelatorios.frxPreview.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
    DMGeradorRelatorios.frxPreview.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
    DMGeradorRelatorios.frxPreview.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
    DMGeradorRelatorios.frxPreview.Variables['Email'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
    DMGeradorRelatorios.frxPreview.Variables['CodigoEmpresa'] := QuotedStr(intTostr(TGlobal.GetInstance.EmpId));
    DMGeradorRelatorios.frxPreview.Variables['ID'] := QuotedStr(intTostr(id));
    DMGeradorRelatorios.frxPreview.Variables['ID2'] := QuotedStr(intTostr(id2));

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

    DMGeradorRelatorios.frxPreview.PrintOptions.ShowDialog := pDialog;
    if (pCaminhoImpressora = EmptyStr) then
      DMGeradorRelatorios.frxPreview.PrintOptions.Printer := TGlobal.GetInstance.RetornarNomeImpressoraPadrao
    else
      DMGeradorRelatorios.frxPreview.PrintOptions.Printer := pCaminhoImpressora;
    if (pNrVias > 1) then
      DMGeradorRelatorios.frxPreview.PrintOptions.Copies := pNrVias
    else
      DMGeradorRelatorios.frxPreview.PrintOptions.Copies := 1;

    if pPreview then
      DMGeradorRelatorios.frxPreview.ShowReport
    else
    begin
      DMGeradorRelatorios.frxPreview.PrepareReport();
      DMGeradorRelatorios.frxPreview.Print;
    end;

  except
    on E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure EnviarImpressaoEmail(rel, id: integer; pEmail: string);
var
  Arquivo: string;
  vAnexos, vDestinatario: TStringList;
begin
  UGeradorRelatorio.PrepararRelatorio(rel, id, 0, True, False, False,
    False, '', 1);
  Arquivo := 'Imp-' + intTostr(rel) + '.pdf';

  DMGeradorRelatorios.frxPDFExport1.FileName := Arquivo;
  DMGeradorRelatorios.frxPDFExport1.DefaultPath :=
    ExtractFilePath(Application.ExeName) + 'Rel Temp';
  DMGeradorRelatorios.frxPDFExport1.ShowDialog := False;
  DMGeradorRelatorios.frxPDFExport1.ShowProgress := False;
  DMGeradorRelatorios.frxPDFExport1.OverwritePrompt := False;
  DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1);

  vAnexos := TStringList.Create;
  vAnexos.Clear;
  vDestinatario := TStringList.Create;
  vDestinatario.Clear;

  try
    vAnexos.Add(ExtractFilePath(Application.ExeName) + 'Rel Temp\' + Arquivo);
    vDestinatario.Add(pEmail);

    DMGeradorRelatorios.fdqry_relatorio.close;
    DMGeradorRelatorios.fdqry_relatorio.ParamByName('arquivo').Value :=
      intTostr(rel);
    DMGeradorRelatorios.fdqry_relatorio.Open;
    // TGlobal.GetInstance.EnviarEmail(TGlobal.GetInstance.EmpnEmailHost,
    // TGlobal.GetInstance.EmpnEmailUsuario,
    // TGlobal.GetInstance.EmpnEmailSenha,
    // DMGeradorRelatorios.fdqry_relatorioNOME.AsString,
    // 'Segue em anexo ' + DMGeradorRelatorios.fdqry_relatorioNOME.AsString + ' emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social,
    // StrToIntDef(TGlobal.GetInstance.EmpnEmailPorta, 0),
    // vAnexos,
    // vDestinatario);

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
    on E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

function RetornarDadosRelatorio(pCDArquivo: string): TRelatorio;
var
  Query: TFDQuery;
  vGrupo: TRelatorio;
begin
  vGrupo := TRelatorio.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.close;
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
      vGrupo.Nome := Query.FieldByName('nome').AsString;
      vGrupo.Descricao := Query.FieldByName('descricao').AsString;
    end
    else
      vGrupo.CDArquivo := '';
    Query.close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

end.
