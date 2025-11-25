unit UClassSintegra;


interface
  uses UDmSintegra, SysUtils, Forms, ACBrSintegra, UClassGlobal, System.DateUtils, db, FireDAC.Comp.Client,
  Vcl.Dialogs;

Type
  TTotalizador60A = Class
  Protected
    FRdzId                : Integer;
    FRdzICMSTotal         : Currency;
    FRdzICMSCancelamento  : Currency;
    FRdzICMSDesconto      : Currency;
    FRdzICMSAcrescimo     : Currency;

  Published
    property RdzId                : Integer  read FRdzId                 write FRdzId               ;
    property RdzICMSTotal         : Currency   read FRdzICMSTotal        write FRdzICMSTotal        ;
    property RdzICMSCancelamento  : Currency   read FRdzICMSCancelamento write FRdzICMSCancelamento ;
    property RdzICMSDesconto      : Currency   read FRdzICMSDesconto     write FRdzICMSDesconto     ;
    property RdzICMSAcrescimo     : Currency   read FRdzICMSAcrescimo    write FRdzICMSAcrescimo    ;
  End;


procedure GerarSintegra(DtInicial, DtFinal, DtInventario: TDate; pMes, pAno: Integer; pFinalidade: string);
procedure AtualizarDadosGeracaoSintegra();
procedure GerarRegistro10(pFinalidade: string);
procedure GerarRegistro11;
procedure GerarRegistro50;
procedure GerarRegistro51;
procedure GerarRegistro53;
procedure GerarRegistro54;
procedure GerarRegistro56(pNota, pProduto: Integer);
procedure GerarRegistro60M;
procedure GerarRegistro60A;
procedure GerarRegistro60D;
procedure GerarRegistro60I;
procedure GerarRegistro61;
procedure GerarRegistro61r;
procedure GerarRegistro70Recebido;
procedure GerarRegistro70Emitido;
procedure GerarRegistro71;
procedure GerarRegistro74();
procedure GerarRegistro75;
procedure GerarRegistro88EAN;
procedure AbrirQueryNotaFiscal;
procedure AbrirQueryNotaFiscalItem;
procedure AbrirQueryNotaFiscalItemVeic(pNota, pProduto: integer);
procedure AbrirQueryRegistro60M;
procedure AbrirQueryRegistro60A(pReducao: Integer);
procedure AbrirQueryRegistro60D(pDataMovimento : TDate);
procedure AbrirQueryRegistro60I(pDataMovimento : TDate);
procedure AbrirQueryRegistro61;
procedure AbrirQueryRegistro61r;
procedure AbrirQueryRegistro88EAN(DataInicial, DataFinal : TDate);
procedure AbrirQueryConhecimentoTranspRec;
procedure AbrirQueryConhecimentoTranspEmit;
procedure AbrirQueryConhecimentoTranspDocs;
procedure AbrirQueryProduto;
procedure AbrirQueryRegistro51;
procedure AbrirQueryRegistro53;
procedure AbrirQueryProdutoEstoque();
procedure FecharQueryNotaFiscal;
procedure FecharQueryNotaFiscalItem;
procedure FecharQueryNotaFiscalItemVeic;
procedure FecharQueryRegistro60M;
procedure FecharQueryRegistro60A;
procedure FecharQueryRegistro60D;
procedure FecharQueryRegistro60I;
procedure FecharQueryConhecimentoTranspRec;
procedure FecharQueryConhecimentoTranspEmit;
procedure FecharQueryConhecimentoTranspDocs;
procedure FecharQueryProduto;
procedure FecharQueryRegistro88EAN;
procedure FecharQueryRegistro51;
procedure FecharQueryRegistro53;
procedure FecharQueryProdutoEstoque;

procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
function VerificaMovimento(pDataInicial, pDataFinal: TDate): string;
procedure AbrirQueryPesquisaInventario();

//Relatório
procedure AbrirQueryRelSintegra(pFiltro, pCFOP: string; pDataInicial, pDataFinal: TDate);
procedure FecharQueryRelSintegra();

// Funções
function RetornarTotalizadores60A(pReducaoZ: Integer): TTotalizador60A;

implementation

uses UDMBase;


Var
  DataInicial, DataFinal : TDate;
  vMes, vAno : Integer;

procedure GerarSintegra(DtInicial, DtFinal, DtInventario: TDate; pMes, pAno: Integer; pFinalidade: string);
begin
  DataInicial := DtInicial;
  DataFinal := DtFinal;
  vMes := pMes;
  vAno := pAno;

  if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\'))) then
    CreateDir(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\');

  DMSintegra.ACBrSintegra.FileName := TGlobal.GetInstance.EmpCaminhoDocFiscais +
                                      'Sintegra\Sintegra' +
                                      '-' +
                                      TGlobal.GetInstance.EmpCnpj +
                                      '-' +
                                      FormatFloat('00', vMes) +
                                      '-' +
                                      FormatFloat('0000', vAno) +
                                      '.txt';

  DMSintegra.ACBrSintegra.VersaoValidador := TVersaoValidador(1);
  DMSintegra.ACBrSintegra.Informa88EAN := True;

  // REGISTRO 10 - Mestre do estabelecimento
  UClassSintegra.GerarRegistro10(pFinalidade);

  // Registro 11 - Dados complementares do informante
  UClassSintegra.GerarRegistro11;

  if ((DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = EmptyStr)) then
  begin
    // REGISTRO 50 – Notas fiscais de compras e vendas
    UClassSintegra.GerarRegistro50;

    // REGISTRO 51 – Total de Nota Fiscal quanto ao IPI
    UClassSintegra.GerarRegistro51;

    // REGISTRO 53 – Total de Nota Fiscal quanto ao ST
    UClassSintegra.GerarRegistro53;

    // REGISTRO 54 – Itens das notas fiscais
    UClassSintegra.GerarRegistro54;
  end;

  if ((DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = EmptyStr)) then
  begin
    // REGISTRO 60 - Registro Mestre (60M) - Identificador do equipamento ECF.
    UClassSintegra.GerarRegistro60M;

    // REGISTRO 60 - Analítico (60A) - Identificador de cada Situação Tributária no final do movimento diário.
    UClassSintegra.GerarRegistro60A;

    // REGISTRO 60 - Resumo Diário (60D) - Registro de mercadoria/produto ou serviço constante em documento fiscal emitido por Terminal Ponto de Venda (PDV) ou equipamento Emissor de Cupom Fiscal (ECF).
    UClassSintegra.GerarRegistro60D;

    // REGISTRO 60 - Analítico (60I) - Item do documento fiscal emitido por Terminal Ponto de Venda (PDV) ou equipamento Emissor de Cupom Fiscal (ECF).
    UClassSintegra.GerarRegistro60I;
  end;

  if ((DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = EmptyStr)) then
  begin
    // REGISTRO 61 - Registro Série D.
    UClassSintegra.GerarRegistro61;

    // REGISTRO 70 - Nota fiscal de serviço de transporte
    UClassSintegra.GerarRegistro70Recebido;
    UClassSintegra.GerarRegistro70Emitido;

    UClassSintegra.GerarRegistro71;
  end;

  // REGISTRO 74 - Registro de inventário
  if (DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger > 0) then
    UClassSintegra.GerarRegistro74();

  //REGISTRO 75 - Código de produtos ou serviços
  UClassSintegra.GerarRegistro75;

  //REGISTRO 88EAN - Código de barras de produtos vendidos no período.
  UClassSintegra.GerarRegistro88EAN;

  DMSintegra.ACBrSintegra.GeraArquivo;
end;

procedure GerarRegistro10(pFinalidade: string);
begin
  DMSintegra.ACBrSintegra.Registro10.CNPJ                := Trim(TGlobal.GetInstance.EmpCnpj);
  DMSintegra.ACBrSintegra.Registro10.Inscricao           := Trim(TGlobal.GetInstance.EmpIe);
  DMSintegra.ACBrSintegra.Registro10.RazaoSocial         := Trim(TGlobal.GetInstance.EmpRazao_social);
  DMSintegra.ACBrSintegra.Registro10.Cidade              := Trim(TGlobal.GetInstance.CidNome);
  DMSintegra.ACBrSintegra.Registro10.Estado              := TGlobal.GetInstance.EstSigla;
  DMSintegra.ACBrSintegra.Registro10.Telefone            := TGlobal.GetInstance.EmpTelefone;
  DMSintegra.ACBrSintegra.Registro10.DataInicial         := StartOfTheMonth(StrToDate('01/'+FormatFloat('00', vMes)+'/'+IntToStr(vAno)));
  DMSintegra.ACBrSintegra.Registro10.DataFinal           := EndOfTheMonth(StrToDate('01/'+FormatFloat('00', vMes)+'/'+IntToStr(vAno)));
  DMSintegra.ACBrSintegra.Registro10.CodigoConvenio      := '3';
  DMSintegra.ACBrSintegra.Registro10.NaturezaInformacoes := '3';
  DMSintegra.ACBrSintegra.Registro10.FinalidadeArquivo   := pFinalidade;
end;

procedure GerarRegistro11;
begin
  DMSintegra.ACBrSintegra.Registro11.Endereco    := Trim(TGlobal.GetInstance.EmpEndereco);
  DMSintegra.ACBrSintegra.Registro11.Numero      := Trim(TGlobal.GetInstance.EmpNumero);
  DMSintegra.ACBrSintegra.Registro11.Complemento := Trim(TGlobal.GetInstance.EmpComplemento);
  DMSintegra.ACBrSintegra.Registro11.Bairro      := Trim(TGlobal.GetInstance.EmpBairro);
  DMSintegra.ACBrSintegra.Registro11.Cep         := Trim(TGlobal.GetInstance.EmpCep);
  DMSintegra.ACBrSintegra.Registro11.Responsavel := Trim(TGlobal.GetInstance.EmpRazao_social);
  DMSintegra.ACBrSintegra.Registro11.Telefone    := Trim(TGlobal.GetInstance.EmpTelefone);
end;

procedure GerarRegistro50;
var
  wregistro50: TRegistro50;
begin
  UClassSintegra.AbrirQueryNotaFiscal;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.First;
  while (not (DMSintegra.fdqryLISTA_NOTA_FISCAL.Eof))do
  begin
    // Cria Registro 50
    wregistro50 := TRegistro50.Create;

    if DMSintegra.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString = '2683' then
      Sleep(10);

    // Nota Fiscal foi emitida de/para Cliente
    if (DMSintegra.fdqryLISTA_NOTA_FISCALNOP_DESTINATARIO_REMETENTE.AsString = 'C') then
    begin
      // CNPJ/CPF
      wregistro50.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALCLI_CNPJ_CPF.AsString);
      // UF
      wregistro50.UF := DMSintegra.fdqryLISTA_NOTA_FISCALEST_SIGLA_CLI.AsString;

      // Se for Pessoa Fisica ou IE estiver Vazio IE recebe 'Isento'
      if ((DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'F') or
          (DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'C'))
      then
      begin
        if DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'C' then
        begin
          wregistro50.Inscricao := 'ISENTO';
        end
        else
        begin
          if (DMSintegra.fdqryLISTA_NOTA_FISCALCLI_IE_RG.AsString = EmptyStr) then
            wregistro50.Inscricao := 'ISENTO'
          else
            wregistro50.Inscricao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALCLI_IE_RG.AsString);
        end;
      end
      else
      if DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'J' then
        wregistro50.Inscricao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALCLI_IE_RG.AsString);
    end
    else
     // Nota Fiscal foi emitida de/para Fornecedor
    if (DMSintegra.fdqryLISTA_NOTA_FISCALNOP_DESTINATARIO_REMETENTE.AsString = 'F') then
    begin
      // CNPJ/CPF
      wregistro50.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALFOR_CNPJ_CPF.AsString);
      // UF
      wregistro50.UF := DMSintegra.fdqryLISTA_NOTA_FISCALEST_SIGLA_FOR.AsString;

      // Se for Pessoa Fisica ou IE estiver Vazio IE recebe 'Isento'
      if ((DMSintegra.fdqryLISTA_NOTA_FISCALFOR_TIPO_PESSOA.AsString = 'F') or
         (DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'C'))
      then
      begin
        if (DMSintegra.fdqryLISTA_NOTA_FISCALCLI_TIPO_PESSOA.AsString = 'C') then
        begin
          wregistro50.Inscricao := 'ISENTO';
        end
        else
        begin
          if (DMSintegra.fdqryLISTA_NOTA_FISCALFOR_IE_RG.AsString = EmptyStr) then
            wregistro50.Inscricao := 'ISENTO'
          else
            wregistro50.Inscricao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALFOR_IE_RG.AsString);
        end;
      end
      else
        wregistro50.Inscricao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALFOR_IE_RG.AsString);
    end;

    // Data Emissão
    wregistro50.DataDocumento := DMSintegra.fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
    // Modelo
    wregistro50.Modelo := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString);
    // Serie
    wregistro50.Serie := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALNF_SERIE.AsString);
    // Numero nota
    wregistro50.Numero := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString);
    // CFOP
    wregistro50.Cfop := Trim(DMSintegra.fdqryLISTA_NOTA_FISCALNFI_CFOP.AsString);

    // Se Natureza de Operação 'E' = EMITIR Emissor é 'P' - Proprio
    if (DMSintegra.fdqryLISTA_NOTA_FISCALNOP_EMITIR_RECEBER.AsString = 'E') then
      wregistro50.EmissorDocumento := 'P'
    else
    // Se Natureza de Operação 'R' = RECEBER Emissor é 'T' - Terceiro
    if (DMSintegra.fdqryLISTA_NOTA_FISCALNOP_EMITIR_RECEBER.AsString = 'R') then
      wregistro50.EmissorDocumento := 'T';

    // Valor Total da Nota
    wregistro50.ValorContabil := DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_TOTAL.AsFloat;

   // Aliquota ICMS
   if (DMSintegra.fdqryLISTA_NOTA_FISCALNFI_ICMS_ALIQ.AsFloat > 100) then
     wregistro50.Aliquota := StrToFloatDef(Copy(DMSintegra.fdqryLISTA_NOTA_FISCALNFI_ICMS_ALIQ.AsString, 1, 2), 0)
   else
     wregistro50.Aliquota := DMSintegra.fdqryLISTA_NOTA_FISCALNFI_ICMS_ALIQ.AsFloat;

   //wregistro50.Aliquota      := StrToFloatDef(DMSintegra.fdqryLISTA_NOTA_FISCALNFI_ICMS_ALIQ.AsString, 0);     // Aliquota ICMS

    if (DMSintegra.fdqryTB_SINTEGRASIN_VALOR_OUTRAS.AsString = 'N') then
    begin
      wregistro50.BasedeCalculo := DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_BC_ICMS.AsFloat;     // Valor BC ICMS
      wregistro50.Icms          := DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_ICMS.AsFloat;        // Valor ICMS
      wregistro50.Isentas       := 0;                                                          // Valor Isento - Verificar se isenta ICMS
      wregistro50.Outras        := DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_DESPESAS.AsFloat; // Valor outras Despezas
    end
    else
    begin
      wregistro50.Outras := (DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_SUB_TOTAL.AsFloat +
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_ST.AsFloat +
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_DESPESAS.AsFloat +
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_FRETE.AsFloat +
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_SEGURO.AsFloat +
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_IPI.AsFloat) -
                            DMSintegra.fdqryLISTA_NOTA_FISCALVALOR_DESCONTO.AsFloat;
    end;

    // Situação da Nota Fiscal: 'N' - Documento fiscal emitido regularmente
    //                          'S' - Documento fiscal cancelado
    //                          'E' - Lançamento extemporâneo de documento fiscal emitido regularmente
    //                          'X' - Lançamento extemporâneo de documento fiscal cancelado
    //                          'D' - Registro de desfazimento, com informação referente a operações/prestações não efetivadas
    if (DMSintegra.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C') then
      wregistro50.Situacao := 'S'
    else
      wregistro50.Situacao := 'N';

    // Adiciona Registro 50
    DMSintegra.ACBrSintegra.Registros50.Add(wregistro50);

    DMSintegra.fdqryLISTA_NOTA_FISCAL.Next;
  end;
  FecharQueryNotaFiscal;
end;

procedure GerarRegistro51;
var
  wregistro51: TRegistro51;
begin
  AbrirQueryRegistro51;
  DMSintegra.fdqryLISTA_REGISTRO_51.First;
  while (not (DMSintegra.fdqryLISTA_REGISTRO_51.Eof))do
  begin
    if DMSintegra.fdqryLISTA_REGISTRO_51NF_NUMERO.AsString = '2683' then
      Sleep(10);


    // Cria Registro 51

    if (DMSintegra.fdqryLISTA_REGISTRO_51NOP_EMITIR_RECEBER.AsString = 'R') then
    begin
      if not(DMSintegra.fdqryTB_SINTEGRASIN_SOMAR_IPI.AsString = 'S') then
      begin
        wregistro51 := TRegistro51.Create;

        wregistro51.CPFCNPJ       := DMSintegra.fdqryLISTA_REGISTRO_51DEST_CNPJ_CPF.AsString;
        wregistro51.Inscricao     := DMSintegra.fdqryLISTA_REGISTRO_51DEST_IE_RG.AsString;
        wregistro51.DataDocumento := DMSintegra.fdqryLISTA_REGISTRO_51NF_DT_EMISSAO.AsDateTime;
        wregistro51.Estado        := DMSintegra.fdqryLISTA_REGISTRO_51DEST_ESTADO.AsString;;
        wregistro51.Serie         := DMSintegra.fdqryLISTA_REGISTRO_51NF_SERIE.AsString;
        wregistro51.Numero        := DMSintegra.fdqryLISTA_REGISTRO_51NF_NUMERO.AsString;
        wregistro51.CFOP          := DMSintegra.fdqryLISTA_REGISTRO_51NFI_CFOP.AsString;
        wregistro51.ValorContabil := DMSintegra.fdqryLISTA_REGISTRO_51VALOR_TOTAL.AsCurrency;
        wregistro51.ValorIpi      := DMSintegra.fdqryLISTA_REGISTRO_51VALOR_IPI.AsCurrency;
        wregistro51.Situacao      := 'N';

        // Adiciona Registro 51
        DMSintegra.ACBrSintegra.Registros51.Add(wregistro51);
      end;
    end
    else
    begin
      wregistro51 := TRegistro51.Create;

      wregistro51.CPFCNPJ       := DMSintegra.fdqryLISTA_REGISTRO_51DEST_CNPJ_CPF.AsString;
      wregistro51.Inscricao     := DMSintegra.fdqryLISTA_REGISTRO_51DEST_IE_RG.AsString;
      wregistro51.DataDocumento := DMSintegra.fdqryLISTA_REGISTRO_51NF_DT_EMISSAO.AsDateTime;
      wregistro51.Estado        := DMSintegra.fdqryLISTA_REGISTRO_51DEST_ESTADO.AsString;;
      wregistro51.Serie         := DMSintegra.fdqryLISTA_REGISTRO_51NF_SERIE.AsString;
      wregistro51.Numero        := DMSintegra.fdqryLISTA_REGISTRO_51NF_NUMERO.AsString;
      wregistro51.CFOP          := DMSintegra.fdqryLISTA_REGISTRO_51NFI_CFOP.AsString;
      wregistro51.ValorContabil := DMSintegra.fdqryLISTA_REGISTRO_51VALOR_TOTAL.AsCurrency;
      wregistro51.ValorIpi      := DMSintegra.fdqryLISTA_REGISTRO_51VALOR_IPI.AsCurrency;
      wregistro51.Situacao      := 'N';

      // Adiciona Registro 51
      DMSintegra.ACBrSintegra.Registros51.Add(wregistro51);
    end;

    DMSintegra.fdqryLISTA_REGISTRO_51.Next;
  end;
  FecharQueryRegistro51;
end;

procedure GerarRegistro53;
var
  wregistro53: TRegistro53;
begin
  AbrirQueryRegistro53;
  DMSintegra.fdqryLISTA_REGISTRO_53.First;
  while (not (DMSintegra.fdqryLISTA_REGISTRO_53.Eof))do
  begin
    // Cria Registro 53
    wregistro53 := TRegistro53.Create;

    wregistro53.CPFCNPJ       := DMSintegra.fdqryLISTA_REGISTRO_53DEST_CNPJ_CPF.AsString;
    wregistro53.Inscricao     := DMSintegra.fdqryLISTA_REGISTRO_53DEST_IE_RG.AsString;
    wregistro53.DataDocumento := DMSintegra.fdqryLISTA_REGISTRO_53NF_DT_EMISSAO.AsDateTime;
    wregistro53.Estado        := DMSintegra.fdqryLISTA_REGISTRO_53DEST_ESTADO.AsString;;
    wregistro53.Serie         := DMSintegra.fdqryLISTA_REGISTRO_53NF_SERIE.AsString;
    wregistro53.Modelo        := DMSintegra.fdqryLISTA_REGISTRO_53NF_MODELO.AsString;
    wregistro53.Numero        := DMSintegra.fdqryLISTA_REGISTRO_53NF_NUMERO.AsString;
    wregistro53.CFOP          := DMSintegra.fdqryLISTA_REGISTRO_53NFI_CFOP.AsString;
    wregistro53.Emitente      := DMSintegra.fdqryLISTA_REGISTRO_53DEST_TIPO.AsString;
    wregistro53.BaseST        := DMSintegra.fdqryLISTA_REGISTRO_53VALOR_BASE_ST.AsCurrency;
    wregistro53.IcmsRetido    := DMSintegra.fdqryLISTA_REGISTRO_53VALOR_ST.AsCurrency;
    wregistro53.Situacao      := 'N';

    // Adiciona Registro 53
    DMSintegra.ACBrSintegra.Registros53.Add(wregistro53);

    DMSintegra.fdqryLISTA_REGISTRO_53.Next;
  end;
  FecharQueryRegistro53;
end;

procedure GerarRegistro54;
var
  wregistro54: TRegistro54;
begin
  UClassSintegra.AbrirQueryNotaFiscalItem;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.First;
  while (not(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.Eof)) do
  begin
    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNF_NUMERO.AsString = '26890') then
      sleep(100);

     // Cria Registro 54
    wregistro54 := TRegistro54.Create;
    // Nota Fiscal foi emitida de/para Cliente
    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNOP_DESTINATARIO_REMETENTE.AsString = 'C') then
    begin
      wregistro54.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMCLI_CNPJ_CPF.AsString);
    end
    else
    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNOP_DESTINATARIO_REMETENTE.AsString = 'F') then
    begin
      wregistro54.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMFOR_CNPJ_CPF.AsString);
    end;

    // Modelo
    wregistro54.Modelo := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNF_MODELO.AsString);

    // Serie
    wregistro54.Serie := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNF_SERIE.AsString);

    // Numero
    wregistro54.Numero := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNF_NUMERO.AsString);

    // CFOP
    wregistro54.Cfop := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP.AsString);

    //CST
    // SE CSOSN não for VAZIO informa CSOSN no LUGAR CST do Sintegra. Se CSOSN Vazio Informa Origem mais CST

    if (Trim(TGlobal.GetInstance.EmpGerarCST_CSON) = 'O') then
    begin
      if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNOP_DESTINATARIO_REMETENTE.AsString = 'C') then
        wregistro54.CST := TGlobal.GetInstance.PreencherEspacoEsquerda(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, '0', 3)
      else
      begin
        if not(DMSintegra.fdqryTB_SINTEGRASIN_CONVERTER_090.AsString = 'S') then
          wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString
        else
        begin
          if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '10') or
             (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '60') or
             (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '70')
          then
            wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + '60'
          else
            wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + '90';
        end;
      end;
    end
    else
    begin
      if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString <> EmptyStr) then
        wregistro54.CST := TGlobal.GetInstance.PreencherEspacoEsquerda(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, '0', 3)
      else
      begin
        if not(DMSintegra.fdqryTB_SINTEGRASIN_CONVERTER_090.AsString = 'S') then
          wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString
        else
        begin
          if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '10') or
             (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '60') or
             (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString = '70')
          then
            wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + '60'
          else
            wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + '90';
        end;
      end;

//        wregistro54.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString + DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString;
    end;

    // Sequencia Item
    wregistro54.NumeroItem := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    // Codigo Produto
    wregistro54.Codigo := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString);

    // Descrição item Nota Fiscal
    wregistro54.Descricao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString);

    // Quantidade
    wregistro54.Quantidade := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat;

    // Valor Bruto (Quantidade * Valor unitário)

    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNOP_EMITIR_RECEBER.AsString = 'R') then
    begin
      if not(DMSintegra.fdqryTB_SINTEGRASIN_SOMAR_IPI.AsString = 'S') then
        wregistro54.Valor := (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat +
                              DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat)
      else
        wregistro54.Valor := (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat +
                             DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat);

    end;

    // Valor Desconto
    wregistro54.ValorDescontoDespesa := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat;

    if (DMSintegra.fdqryTB_SINTEGRASIN_VALOR_OUTRAS.AsString = 'N') then
    begin
      // BC ICMS
      wregistro54.BasedeCalculo := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;
    end;

    // Valor IPI
    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNOP_EMITIR_RECEBER.AsString = 'R') then
    begin
      if not(DMSintegra.fdqryTB_SINTEGRASIN_SOMAR_IPI.AsString = 'S') then
        wregistro54.ValorIpi := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat
      else
        wregistro54.ValorIpi := 0;
    end
    else
      wregistro54.ValorIpi := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;


    // BC ICMS ST
    wregistro54.BaseST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;

   // Aliquota ICMS
   if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat > 100) then
     wregistro54.Aliquota := StrToFloatDef(Copy(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsString, 1, 2), 0)
   else
     wregistro54.Aliquota := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat;

    // Adiciona Registro 54
    DMSintegra.ACBrSintegra.Registros54.Add(wregistro54);

    // REGISTRO 56 - Operações com veículos automotores novos
    UClassSintegra.GerarRegistro56(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger,
                                   DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

    DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
  end;

  FecharQueryNotaFiscalItem;
end;

procedure GerarRegistro56(pNota, pProduto: Integer);
var
  wregistro56: TRegistro56;
begin
  UClassSintegra.AbrirQueryNotaFiscalItemVeic(pNota, pProduto);
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.First;
  while (not(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.Eof)) do
  begin
    // Se Item for do tipo Veiculo inclui registro 56
    if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_TIPO_PRODUTO.AsString = 'V') then
    begin
      wregistro56 := TRegistro56.Create;
      // Nota Fiscal foi emitida de/para Cliente
      if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNOP_DESTINATARIO_REMETENTE.AsString = 'C') then
      begin
        wregistro56.Cnpj := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICCLI_CNPJ_CPF.AsString);
      end
      else
      // Nota Fiscal foi emitida de/para Fornecedor
      if (DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNOP_DESTINATARIO_REMETENTE.AsString = 'F') then
      begin
        wregistro56.Cnpj := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICFOR_CNPJ_CPF.AsString);
      end;
      // Modelo
      wregistro56.Modelo := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_MODELO.AsString);
      // Serie
      wregistro56.Serie := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_SERIE.AsString);

      // Numero
      if (Length(Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_NUMERO.AsString)) > 6) then
      begin
        wregistro56.Numero := Copy(Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_NUMERO.AsString),
                                   (Length(Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_NUMERO.AsString)) - 6) + 1,
                                   6);
      end
      else
        wregistro56.Numero := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNF_NUMERO.AsString);

      // CFOP
      wregistro56.Cfop := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_CFOP.AsString);
      //CST
      // SE CSOSN não for VAZIO informa CSOSN no LUGAR CST do Sintegra. Se CSOSN Vazio Informa Origem mais CST
      if TGlobal.GetInstance.EmpGerarCST_CSON = 'CSON' then
        wregistro56.CST := FormatFloat('000', DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_CSOSN.AsInteger)
      else
        wregistro56.CST := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_ORIGEM.AsString
                           + DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_ICMS_CST.AsString;
      // Sequencia Item
      wregistro56.NumeroItem := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA.AsInteger;
      // Codigo Produto
      wregistro56.Codigo := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_PRODUTO.AsString);
      // Descrição item Nota Fiscal
      wregistro56.TipoOperacao := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO.AsString);
      // CNPJ Concessionária
      //wregistro56.CnpjConcessionaria := ;
      // Valor Bruto (Quantidade * Valor unitário)
      wregistro56.Ipi := DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFI_IPI_ALIQ.AsCurrency;
      // Valor Desconto
      wregistro56.Chassi := Trim(DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI.AsString);

      // Adiciona Registro 56
      DMSintegra.ACBrSintegra.Registros56.Add(wregistro56);
    end;
    DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.Next;
  end;
  FecharQueryNotaFiscalItemVeic;
end;

procedure GerarRegistro60M;
var
  wregistro60M: TRegistro60M;
begin
  try
    UClassSintegra.AbrirQueryRegistro60M;
    DMSintegra.fdqryREGISTRO_60M.First;

    while (not(DMSintegra.fdqryREGISTRO_60M.Eof)) do
    begin
      wregistro60M := TRegistro60M.Create;

      wregistro60M.Emissao    := DMSintegra.fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO.AsDateTime;
      wregistro60M.NumSerie   := DMSintegra.fdqryREGISTRO_60MECF_NUMERO_SERIE.AsString;
      wregistro60M.NumOrdem   := DMSintegra.fdqryREGISTRO_60MECF_NUMERO_CX.AsInteger;
      wregistro60M.ModeloDoc  := '2D';
      wregistro60M.CooInicial := StrToIntDef(DMSintegra.fdqryREGISTRO_60MRDZ_COO_INICIAL.AsString, 0);
      wregistro60M.CooFinal   := DMSintegra.fdqryREGISTRO_60MRDZ_COO_FINAL.AsInteger;
      wregistro60M.CRZ        := DMSintegra.fdqryREGISTRO_60MRDZ_CRZ.AsInteger;
      wregistro60M.CRO        := DMSintegra.fdqryREGISTRO_60MRDZ_CRO.AsInteger;
      wregistro60M.VendaBruta := DMSintegra.fdqryREGISTRO_60MRDZ_VENDA_BRUTA.AsCurrency;
      wregistro60M.ValorGT    := DMSintegra.fdqryREGISTRO_60MRDZ_GRANDE_TOTAL.AsCurrency;

      // Adiciona Registro 60
      DMSintegra.ACBrSintegra.Registros60M.Add(wregistro60M);

      DMSintegra.fdqryREGISTRO_60M.Next;
    end;
    //FreeAndNil(wregistro60M);
    UClassSintegra.FecharQueryRegistro60M;
  except
    raise Exception.Create('Erro ao gerar registro 60M');
  end;
end;

procedure GerarRegistro60A;
var
  wregistro60A: TRegistro60A;
begin
  try
    UClassSintegra.AbrirQueryRegistro60M;
    DMSintegra.fdqryREGISTRO_60M.First;

    while (not(DMSintegra.fdqryREGISTRO_60M.Eof)) do
    begin

      UClassSintegra.AbrirQueryRegistro60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger);
      DMSintegra.fdqryREGISTRO_60A.First;

      if (DMSintegra.fdqryREGISTRO_60A.RecordCount > 0) then
      begin
        while (not(DMSintegra.fdqryREGISTRO_60A.Eof)) do
        begin

          if (DMSintegra.fdqryREGISTRO_60ARDZI_TIPO.AsString = 'T') and (DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := StringReplace(FormatFloat('00.00', DMSintegra.fdqryREGISTRO_60ARDZI_ALIQUOTA.AsCurrency), ',', '', []);
            wregistro60A.Valor      := DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end
          else
          if (DMSintegra.fdqryREGISTRO_60ARDZI_TIPO.AsString = 'Substituicao') and (DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'F';
            wregistro60A.Valor      := DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end
          else
          if (DMSintegra.fdqryREGISTRO_60ARDZI_TIPO.AsString = 'Nao Tributado') and (DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'N';
            wregistro60A.Valor      := DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end
          else
          if (DMSintegra.fdqryREGISTRO_60ARDZI_TIPO.AsString = 'Isento') and (DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'I';
            wregistro60A.Valor      := DMSintegra.fdqryREGISTRO_60ARDZI_TOTAL.AsCurrency;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end;
          DMSintegra.fdqryREGISTRO_60A.Next;
        end;

        if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60ARDZ_ID.AsInteger).FRdzId > 0) then
        begin
          if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60ARDZ_ID.AsInteger).FRdzICMSCancelamento > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'CANC';
            wregistro60A.Valor := RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60ARDZ_ID.AsInteger).FRdzICMSCancelamento;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end;

          if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60ARDZ_ID.AsInteger).FRdzICMSDesconto > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60ARDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60AECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'DESC';
            wregistro60A.Valor := RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60ARDZ_ID.AsInteger).FRdzICMSDesconto;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end;
        end;
      end
      else
      begin
        if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger).FRdzId > 0) then
        begin
          if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger).FRdzICMSCancelamento > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60MECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'CANC';
            wregistro60A.Valor := RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger).FRdzICMSCancelamento;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end;

          if (RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger).FRdzICMSDesconto > 0) then
          begin
            wregistro60A := TRegistro60A.Create;
            wregistro60A.Emissao    := DMSintegra.fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO.AsDateTime;
            wregistro60A.NumSerie   := DMSintegra.fdqryREGISTRO_60MECF_NUMERO_SERIE.AsString;
            wregistro60A.StAliquota := 'DESC';
            wregistro60A.Valor := RetornarTotalizadores60A(DMSintegra.fdqryREGISTRO_60MRDZ_ID.AsInteger).FRdzICMSDesconto;
            DMSintegra.ACBrSintegra.Registros60A.Add(wregistro60A);
          end;
        end;
      end;

      UClassSintegra.FecharQueryRegistro60A;

      DMSintegra.fdqryREGISTRO_60M.Next;
    end;
    //FreeAndNil(wregistro60M);
    UClassSintegra.FecharQueryRegistro60M;
  except
    raise Exception.Create('Erro ao gerar registro 60A');
  end;
end;

procedure GerarRegistro60D;
var
  wregistro60D: TRegistro60D;
  vValorTotal: Double;
begin
  try
    UClassSintegra.AbrirQueryRegistro60D(DMSintegra.fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO.AsDateTime);
    DMSintegra.fdqryREGISTRO_60D.First;

    while (not(DMSintegra.fdqryREGISTRO_60D.Eof)) do
    begin
      wregistro60D := TRegistro60D.Create;

      vValorTotal := ((DMSintegra.fdqryREGISTRO_60DCFII_VALOR_TOTAL.AsCurrency +
                       DMSintegra.fdqryREGISTRO_60DCFII_ACRESCIMO_RATEADO.AsCurrency) -
                       DMSintegra.fdqryREGISTRO_60DCFII_DESCONTO_RATEADO.AsCurrency);

      wregistro60D.Emissao       := DMSintegra.fdqryREGISTRO_60DCFI_DT_EMISSAO.AsDateTime;
      wregistro60D.NumSerie      := DMSintegra.fdqryREGISTRO_60DECF_NUMERO_SERIE.AsString;
      wregistro60D.Codigo        := DMSintegra.fdqryREGISTRO_60DCFII_PRODUTO.AsString;
      wregistro60D.Quantidade    := DMSintegra.fdqryREGISTRO_60DCFII_QUANTIDADE.AsCurrency;
      wregistro60D.Valor         := vValorTotal;

      if (DMSintegra.fdqryREGISTRO_60DCFII_TRIBUTACAO.AsString = 'F') or (DMSintegra.fdqryREGISTRO_60DCFII_TRIBUTACAO.AsString = 'I') or (DMSintegra.fdqryREGISTRO_60DCFII_TRIBUTACAO.AsString = 'N') then
      begin
        wregistro60D.BaseDeCalculo := 0;
        wregistro60D.StAliquota    := DMSintegra.fdqryREGISTRO_60DCFII_TRIBUTACAO.AsString;
        wregistro60D.ValorIcms     := 0;
      end
      else
      begin
        wregistro60D.BaseDeCalculo := vValorTotal;
        wregistro60D.StAliquota    := StringReplace(FormatFloat('00.00', DMSintegra.fdqryREGISTRO_60DCFII_ALIQUOTA.AsCurrency), ',', '', []);
        wregistro60D.ValorIcms     := ((vValorTotal * DMSintegra.fdqryREGISTRO_60DCFII_ALIQUOTA.AsCurrency) / 100);
      end;

      // Adiciona Registro 60D
      DMSintegra.ACBrSintegra.Registros60D.Add(wregistro60D);
      //60I
      DMSintegra.fdqryREGISTRO_60D.Next;
    end;
    //FreeAndNil(wregistro60D);
    UClassSintegra.FecharQueryRegistro60D;
  except
    raise Exception.Create('Erro ao gerar registro 60D');
  end;
end;

procedure GerarRegistro60I;
var
  wregistro60I: TRegistro60I;
  vValorTotal, vValorUnitario: Double;
  vUnitCalculado: string;
begin
  try
    UClassSintegra.AbrirQueryRegistro60I(DMSintegra.fdqryREGISTRO_60MRDZ_DATA_MOVIMENTO.AsDateTime);
    DMSintegra.fdqryREGISTRO_60I.First;

    while (not(DMSintegra.fdqryREGISTRO_60I.Eof)) do
    begin
      wregistro60I := TRegistro60I.Create;

      vValorTotal := ((DMSintegra.fdqryREGISTRO_60ICFII_VALOR_TOTAL.AsCurrency +
                       DMSintegra.fdqryREGISTRO_60ICFII_ACRESCIMO_RATEADO.AsCurrency) -
                       DMSintegra.fdqryREGISTRO_60ICFII_DESCONTO_RATEADO.AsCurrency);

      vUnitCalculado := TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('##,###,##0.0000', vValorTotal / DMSintegra.fdqryREGISTRO_60ICFII_QUANTIDADE.AsCurrency), ' ', 15);
      vValorUnitario := StrToCurrDef(TGlobal.GetInstance.RemovePalavra(Copy(vUnitCalculado,1, 14), '.'), 0);

      wregistro60I.Emissao       := DMSintegra.fdqryREGISTRO_60ICFI_DT_EMISSAO.AsDateTime;
      wregistro60I.NumSerie      := DMSintegra.fdqryREGISTRO_60IECF_NUMERO_SERIE.AsString;
      wregistro60I.ModeloDoc     := '2D';
      wregistro60I.Cupom         := DMSintegra.fdqryREGISTRO_60ICFI_COO.AsString;
      wregistro60I.Item          := DMSintegra.fdqryREGISTRO_60ICFII_SEQUENCIAL.AsInteger;
      wregistro60I.Codigo        := DMSintegra.fdqryREGISTRO_60ICFII_PRODUTO.AsString;
      wregistro60I.Quantidade    := DMSintegra.fdqryREGISTRO_60ICFII_QUANTIDADE.AsCurrency;
      wregistro60I.Valor         := vValorUnitario;

      if (DMSintegra.fdqryREGISTRO_60ICFII_TRIBUTACAO.AsString = 'F') or (DMSintegra.fdqryREGISTRO_60ICFII_TRIBUTACAO.AsString = 'I') or (DMSintegra.fdqryREGISTRO_60ICFII_TRIBUTACAO.AsString = 'N') then
      begin
        wregistro60I.StAliquota    := DMSintegra.fdqryREGISTRO_60ICFII_TRIBUTACAO.AsString;
        wregistro60I.ValorIcms     := 0;
        wregistro60I.BaseDeCalculo := 0;
      end
      else
      begin
        wregistro60I.BaseDeCalculo := vValorTotal;
        wregistro60I.StAliquota    := StringReplace(FormatFloat('00.00', DMSintegra.fdqryREGISTRO_60ICFII_ALIQUOTA.AsCurrency), ',', '', []);
        wregistro60I.ValorIcms     := TGlobal.GetInstance.Arredondar((vValorTotal * DMSintegra.fdqryREGISTRO_60ICFII_ALIQUOTA.AsCurrency) / 100, 2);
      end;

      // Adiciona Registro 60I
      DMSintegra.ACBrSintegra.Registros60I.Add(wregistro60I);

      DMSintegra.fdqryREGISTRO_60I.Next;
    end;
    //FreeAndNil(wregistro60I);
    UClassSintegra.FecharQueryRegistro60I;
  except
    raise Exception.Create('Erro ao gerar registro 60I');
  end;
end;

procedure GerarRegistro61;
var
  wregistro61: TRegistro61;
  wregistro61r: TRegistro61r;
begin
  try
    UClassSintegra.AbrirQueryRegistro61;
    DMSintegra.fdqryREGISTRO_61.First;
    while (not(DMSintegra.fdqryREGISTRO_61.Eof)) do
    begin
      wregistro61 := TRegistro61.Create;
      wregistro61.Emissao         := DMSintegra.fdqryREGISTRO_61NFC_DT_VENDA.AsDateTime;
      wregistro61.Modelo          := '02';
      wregistro61.Serie           := 'D';
      wregistro61.NumOrdemInicial := DMSintegra.fdqryREGISTRO_61NFC_ID_MIN.AsInteger;
      wregistro61.NumOrdemFinal   := DMSintegra.fdqryREGISTRO_61NFC_ID_MAX.AsInteger;
      wregistro61.Valor           := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_TOTAL.AsCurrency;
      wregistro61.BaseDeCalculo   := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61.ValorIcms       := DMSintegra.fdqryREGISTRO_61NFCI_ICMS_VALOR.AsCurrency;
      wregistro61.Isentas         := (DMSintegra.fdqryREGISTRO_61NFCI_VALOR_ISENTAS.AsCurrency + DMSintegra.fdqryREGISTRO_61NFCI_VALOR_NAO_TRIBUTADAS.AsCurrency);
      wregistro61.Outras          := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_NAO_TRIBUTADAS.AsCurrency;
      // Adiciona Registro 61
      DMSintegra.ACBrSintegra.Registros61.Add(wregistro61);
      DMSintegra.fdqryREGISTRO_61.Next;
    end;
    DMSintegra.fdqryREGISTRO_61.Close;

    //NFC-e
    if (DMSintegra.fdqryREGISTRO_61_NFCE.RecordCount > 0) then
    begin
      DMSintegra.fdqryREGISTRO_61_NFCE.First;
      while (not(DMSintegra.fdqryREGISTRO_61_NFCE.Eof)) do
      begin
        wregistro61 := TRegistro61.Create;
        wregistro61.Emissao         := DMSintegra.fdqryREGISTRO_61_NFCENF_DATA_SAIDA.AsDateTime;
        wregistro61.Modelo          := '65';
        wregistro61.Serie           := DMSintegra.fdqryREGISTRO_61_NFCENF_SERIE.AsString;
        wregistro61.NumOrdemInicial := DMSintegra.fdqryREGISTRO_61_NFCENFC_ID_MIN.AsInteger;
        wregistro61.NumOrdemFinal   := DMSintegra.fdqryREGISTRO_61_NFCENFC_ID_MAX.AsInteger;
        wregistro61.Valor           := DMSintegra.fdqryREGISTRO_61_NFCENFCI_VALOR_TOTAL.AsCurrency;

        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          wregistro61.BaseDeCalculo   := 0;
          wregistro61.ValorIcms       := 0;
        end
        else
        begin
          wregistro61.BaseDeCalculo   := DMSintegra.fdqryREGISTRO_61_NFCENFCI_VALOR_TRIBUTADO.AsCurrency;
          wregistro61.ValorIcms       := DMSintegra.fdqryREGISTRO_61_NFCENFCI_ICMS_VALOR.AsCurrency;
        end;

        wregistro61.Isentas         := (DMSintegra.fdqryREGISTRO_61_NFCENFCI_VALOR_ISENTAS.AsCurrency + DMSintegra.fdqryREGISTRO_61_NFCENFCI_VALOR_NAO_TRIBUTADAS.AsCurrency);
        wregistro61.Outras          := DMSintegra.fdqryREGISTRO_61_NFCENFCI_VALOR_NAO_TRIBUTADAS.AsCurrency;
        // Adiciona Registro 61
        DMSintegra.ACBrSintegra.Registros61.Add(wregistro61);
        DMSintegra.fdqryREGISTRO_61_NFCE.Next;
      end;
      DMSintegra.fdqryREGISTRO_61_NFCE.Close;
    end;

    // REGISTRO 61r - Registro Série D itens.
    UClassSintegra.AbrirQueryRegistro61r;
    DMSintegra.fdqryREGISTRO_61r.First;
    while (not(DMSintegra.fdqryREGISTRO_61r.Eof)) do
    begin
      wregistro61r := TRegistro61r.Create;
      wregistro61r.MesAno        := FormatDateTime('MMYYYY', DMSintegra.fdqryREGISTRO_61RNFC_DT_VENDA.AsDateTime);
      wregistro61r.Codigo        := DMSintegra.fdqryREGISTRO_61RNFCI_PRODUTO.AsString;
      wregistro61r.Qtd           := DMSintegra.fdqryREGISTRO_61RNFCI_QUANTIDADE.AsCurrency;
      wregistro61r.Valor         := DMSintegra.fdqryREGISTRO_61RNFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61r.BaseDeCalculo := DMSintegra.fdqryREGISTRO_61RNFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61r.Aliquota      := DMSintegra.fdqryREGISTRO_61RNFCI_ALIQUOTA.AsCurrency;
      // Adiciona Registro 61r
      DMSintegra.ACBrSintegra.Registros61r.Add(wregistro61r);
      DMSintegra.fdqryREGISTRO_61r.Next;
    end;
    DMSintegra.fdqryREGISTRO_61r.Close;

    // REGISTRO 61r - Registro Série D itens - NFC-e.
    if (DMSintegra.fdqryREGISTRO_61R_NFCE.RecordCount > 0) then
    begin
      DMSintegra.fdqryREGISTRO_61R_NFCE.First;
      while (not(DMSintegra.fdqryREGISTRO_61R_NFCE.Eof)) do
      begin
        wregistro61r := TRegistro61r.Create;
        wregistro61r.MesAno        := FormatDateTime('MMYYYY', DMSintegra.fdqryREGISTRO_61R_NFCENFC_DT_VENDA.AsDateTime);
        wregistro61r.Codigo        := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_PRODUTO.AsString;
        wregistro61r.Qtd           := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_QUANTIDADE.AsCurrency;
        wregistro61r.Valor         := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_VALOR_TRIBUTADO.AsCurrency;

        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          wregistro61r.BaseDeCalculo := 0;
          wregistro61r.Aliquota      := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_ALIQUOTA.AsCurrency;
        end
        else
        begin
          wregistro61r.BaseDeCalculo := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_VALOR_TRIBUTADO.AsCurrency;
          wregistro61r.Aliquota      := DMSintegra.fdqryREGISTRO_61R_NFCENFCI_ALIQUOTA.AsCurrency;
        end;

        // Adiciona Registro 61r
        DMSintegra.ACBrSintegra.Registros61r.Add(wregistro61r);
        DMSintegra.fdqryREGISTRO_61R_NFCE.Next;
      end;
      DMSintegra.fdqryREGISTRO_61R_NFCE.Close;
    end;
  except
    raise Exception.Create('Erro ao gerar registro 61');
  end;
end;

procedure GerarRegistro61_NFCe;
var
  wregistro61: TRegistro61;
  wregistro61r: TRegistro61r;
begin
  try
    UClassSintegra.AbrirQueryRegistro61;
    DMSintegra.fdqryREGISTRO_61.First;
    while (not(DMSintegra.fdqryREGISTRO_61.Eof)) do
    begin
      wregistro61 := TRegistro61.Create;
      wregistro61.Emissao         := DMSintegra.fdqryREGISTRO_61NFC_DT_VENDA.AsDateTime;
      wregistro61.Modelo          := '02';
      wregistro61.Serie           := 'D';
      wregistro61.NumOrdemInicial := DMSintegra.fdqryREGISTRO_61NFC_ID_MIN.AsInteger;
      wregistro61.NumOrdemFinal   := DMSintegra.fdqryREGISTRO_61NFC_ID_MAX.AsInteger;
      wregistro61.Valor           := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_TOTAL.AsCurrency;
      wregistro61.BaseDeCalculo   := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61.ValorIcms       := DMSintegra.fdqryREGISTRO_61NFCI_ICMS_VALOR.AsCurrency;
      wregistro61.Isentas         := (DMSintegra.fdqryREGISTRO_61NFCI_VALOR_ISENTAS.AsCurrency + DMSintegra.fdqryREGISTRO_61NFCI_VALOR_NAO_TRIBUTADAS.AsCurrency);
      wregistro61.Outras          := DMSintegra.fdqryREGISTRO_61NFCI_VALOR_NAO_TRIBUTADAS.AsCurrency;
      // Adiciona Registro 61
      DMSintegra.ACBrSintegra.Registros61.Add(wregistro61);
      DMSintegra.fdqryREGISTRO_61.Next;
    end;
    DMSintegra.fdqryREGISTRO_61.Close;

    // REGISTRO 61r - Registro Série D itens.
    UClassSintegra.AbrirQueryRegistro61r;
    DMSintegra.fdqryREGISTRO_61r.First;
    while (not(DMSintegra.fdqryREGISTRO_61r.Eof)) do
    begin
      wregistro61r := TRegistro61r.Create;
      wregistro61r.MesAno        := FormatDateTime('MMYYYY', DMSintegra.fdqryREGISTRO_61RNFC_DT_VENDA.AsDateTime);
      wregistro61r.Codigo        := DMSintegra.fdqryREGISTRO_61RNFCI_PRODUTO.AsString;
      wregistro61r.Qtd           := DMSintegra.fdqryREGISTRO_61RNFCI_QUANTIDADE.AsCurrency;
      wregistro61r.Valor         := DMSintegra.fdqryREGISTRO_61RNFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61r.BaseDeCalculo := DMSintegra.fdqryREGISTRO_61RNFCI_VALOR_TRIBUTADO.AsCurrency;
      wregistro61r.Aliquota      := DMSintegra.fdqryREGISTRO_61RNFCI_ALIQUOTA.AsCurrency;
      // Adiciona Registro 61r
      DMSintegra.ACBrSintegra.Registros61r.Add(wregistro61r);
      DMSintegra.fdqryREGISTRO_61r.Next;
    end;
    DMSintegra.fdqryREGISTRO_61r.Close;
  except
    raise Exception.Create('Erro ao gerar registro 61');
  end;
end;

procedure GerarRegistro61r;
var
  wregistro61r: TRegistro61r;
begin
end;

procedure GerarRegistro70Recebido;
var
  wregistro70: TRegistro70;
begin
  UClassSintegra.AbrirQueryConhecimentoTranspRec;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.First;
  while (not (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.Eof))do
  begin
    // Cria Registro 50
    wregistro70 := TRegistro70.Create;
    // Nota Fiscal foi emitida de/para Cliente
    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNOP_DESTINATARIO_REMETENTE.AsString = 'C') then
    begin
      // CNPJ/CPF
      wregistro70.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_CNPJ_CPF.AsString);
      // UF
      wregistro70.UF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECEST_SIGLA_CLI.AsString;
      // Se for Pessoa Fisica ou IE estiver Vazio IE recebe 'Isento'
      if (((DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_TIPO_PESSOA.AsString = 'F') or
         (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_TIPO_PESSOA.AsString = 'C')) and
         (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_IE_RG.AsString = EmptyStr)) then
        wregistro70.Inscricao := 'ISENTO'
      else
      if DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_TIPO_PESSOA.AsString = 'J' then
        wregistro70.Inscricao := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECCLI_IE_RG.AsString);
    end
    else
     // Nota Fiscal foi emitida de/para Fornecedor
    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNOP_DESTINATARIO_REMETENTE.AsString = 'F') then
    begin
      // CNPJ/CPF
      wregistro70.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_CNPJ_CPF.AsString);
      // UF
      wregistro70.UF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECEST_SIGLA_FOR.AsString;

      // Se for Pessoa Fisica ou IE estiver Vazio IE recebe 'Isento'
      if ((DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_TIPO_PESSOA.AsString = 'F') and (DMSintegra.fdqryLISTA_NOTA_FISCALFOR_IE_RG.AsString = EmptyStr)) then
        wregistro70.Inscricao := 'ISENTO'
      else
        wregistro70.Inscricao := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECFOR_IE_RG.AsString);
    end;

    // Data Emissão
    wregistro70.DataDocumento := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_DT_EMISSAO.AsDateTime;

    // Modelo
    wregistro70.Modelo := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_MODELO.AsString);
    // Serie
    wregistro70.Serie := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_SERIE.AsString);
    // Numero nota
    wregistro70.Numero := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_NUMERO.AsString);
    // CFOP
    wregistro70.Cfop := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNFI_CFOP.AsString);

      // Valor Total da Nota
    wregistro70.ValorContabil := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_TOTAL.AsFloat;
    // Valor BC ICMS
    wregistro70.BasedeCalculo := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_BC_ICMS.AsFloat;
    // Valor ICMS
    wregistro70.Icms := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_ICMS.AsFloat;
    // Valor Isento - Verificar se isenta ICMS
    wregistro70.Isentas := 0;//DMSintegra.fdqryLISTA_NF_ENTRADANFE_VALOR_ICMS_ISENTO.AsFloat;
    // Valor outras Despezas
    wregistro70.Outras := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_OUTRAS_DESP.AsFloat;

    // CIF ou FOB
    wregistro70.CifFobOutros :=  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_TIPO_FRETE.AsString;

    // Situação da Nota Fiscal: 'N' - Documento fiscal emitido regularmente
    //                          'S' - Documento fiscal cancelado
    //                          'E' - Lançamento extemporâneo de documento fiscal emitido regularmente
    //                          'X' - Lançamento extemporâneo de documento fiscal cancelado
    //                          'D' - Registro de desfazimento, com informação referente a operações/prestações não efetivadas
    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_STATUS.AsString = 'C') then
      wregistro70.Situacao := 'S'
    else
      wregistro70.Situacao := 'N';

    // Adiciona Registro 70
    DMSintegra.ACBrSintegra.Registros70.Add(wregistro70);

    DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.Next;
  end;
  FecharQueryConhecimentoTranspRec;
end;

procedure GerarRegistro70Emitido;
var
  wregistro70: TRegistro70;
begin
  UClassSintegra.AbrirQueryConhecimentoTranspEmit;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.First;
  while (not (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.Eof))do
  begin
    // Cria Registro 50
    wregistro70 := TRegistro70.Create;
    wregistro70.CPFCNPJ := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_CNPJ_CPF.AsString);

    // UF
    wregistro70.UF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPEST_SIGLA.AsString;

    // Se for Pessoa Fisica ou IE estiver Vazio IE recebe 'Isento'
    if (((DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_TIPO_PESSOA.AsString = 'F') or
       (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_TIPO_PESSOA.AsString = 'C')) and
       (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_IE_RG.AsString = EmptyStr)) then
      wregistro70.Inscricao := 'ISENTO'
    else
    if DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_TIPO_PESSOA.AsString = 'J' then
      wregistro70.Inscricao := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCLI_IE_RG.AsString);

    // Data Emissão
    wregistro70.DataDocumento := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_DT_EMISSAO.AsDateTime;

    // Modelo
    wregistro70.Modelo := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_MODELO.AsString);
    // Serie
    wregistro70.Serie := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_SERIE.AsString);
    // Numero nota
    wregistro70.Numero := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_NUMERO.AsString);
    // CFOP
    wregistro70.Cfop := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_CFOP.AsString);

      // Valor Total da Nota
    wregistro70.ValorContabil := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsFloat;
    // Valor BC ICMS
    wregistro70.BasedeCalculo := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_BC.AsFloat;
    // Valor ICMS
    wregistro70.Icms := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR.AsFloat;
    // Valor Isento - Verificar se isenta ICMS
    wregistro70.Isentas := 0;//DMSintegra.fdqryLISTA_NF_ENTRADANFE_VALOR_ICMS_ISENTO.AsFloat;
    // Valor outras Despezas
    wregistro70.Outras := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECVALOR_OUTRAS_DESP.AsFloat;

    // CIF ou FOB
//    wregistro70.CifFobOutros :=  '1';

    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_RECNF_STATUS.AsString = 'C') then
      wregistro70.Situacao := 'S'
    else
      wregistro70.Situacao := 'N';

    // Adiciona Registro 70
    DMSintegra.ACBrSintegra.Registros70.Add(wregistro70);

    DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.Next;
  end;
  FecharQueryConhecimentoTranspEmit;
end;

procedure GerarRegistro71;
var
  wregistro71: TRegistro71;
begin
  UClassSintegra.AbrirQueryConhecimentoTranspDocs;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.First;
  while (not (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Eof))do
  begin
    // Cria Registro 50
    wregistro71 := TRegistro71.Create;
    wregistro71.CPFCNPJ       := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCLI_CNPJ_CPF.AsString);
    wregistro71.Inscricao     := Trim(DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCLI_IE_RG.AsString);
    wregistro71.DataDocumento := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_DT_EMISSAO.AsDateTime;
    wregistro71.Modelo        := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_MODELO.AsString;
    wregistro71.Serie         := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_SERIE.AsString;;
    wregistro71.Numero        := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_NUMERO.AsString;;
    wregistro71.UF            := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSEST_SIGLA.AsString;;
    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_IND_TOMADOR.AsInteger = 0) then
    begin
      wregistro71.CPFCNPJNF   := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_CNPJ_CPF.AsString;
      wregistro71.InscricaoNF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_IE.AsString;
      wregistro71.UFNF        := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_UF.AsString;
    end
    else
    if (DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_IND_TOMADOR.AsInteger = 3) then
    begin
      wregistro71.CPFCNPJNF   := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_CNPJ_CPF.AsString;
      wregistro71.InscricaoNF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_IE.AsString;
      wregistro71.UFNF        := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_UF.AsString;
    end;

//    wregistro71.DataNF   := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSREM_UF.AsString;
    wregistro71.ModeloNF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_MODELO.AsString;
    wregistro71.SerieNF  := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTE_SERIE.AsString;
    wregistro71.NumeroNF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO.AsString;

    wregistro71.ValorNF := DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL.AsCurrency;


    // Adiciona Registro 70
    DMSintegra.ACBrSintegra.Registros71.Add(wregistro71);

    DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Next;
  end;
  FecharQueryConhecimentoTranspDocs;
end;

procedure GerarRegistro74();
var
  wregistro74: TRegistro74;
begin
  AbrirQueryProdutoEstoque();
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Last;
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.First;
  while (not (DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Eof))do
  begin
    // Cria Registro 75
    wregistro74              := TRegistro74.Create;
    // Codigo Produto
    wregistro74.Codigo       := Trim(DMSintegra.fdqryLISTA_PRODUTO_ESTOQUEINVI_PRODUTO.AsString);
    // Data do Inventario
    wregistro74.Data := DMSintegra.fdqryLISTA_PRODUTO_ESTOQUEINV_DATA.AsDateTime;
    // Quantidade do produto em estoque
    wregistro74.Quantidade   := TGlobal.GetInstance.Arredondar(DMSintegra.fdqryLISTA_PRODUTO_ESTOQUEINVI_QTDE_CALCULADO.AsCurrency, 2);
    // Valor em estoque do Produto
    wregistro74.ValorProduto := DMSintegra.fdqryLISTA_PRODUTO_ESTOQUEINVI_VALOR_CALCULADO.AsCurrency;
    // Código de posse das mercadorias
    wregistro74.CodigoPosse  := '1';
    //Adiciona Registro 74
    DMSintegra.ACBrSintegra.Registros74.Add(wregistro74);
    DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Next;
  end;
  FecharQueryProdutoEstoque;
end;

procedure GerarRegistro75;
var
  wregistro75: TRegistro75;
begin
  try
    AbrirQueryProduto;
    DMSintegra.fdqryLISTA_PRODUTO.First;
    // Cria Registro 75
    while (not (DMSintegra.fdqryLISTA_PRODUTO.Eof))do
    begin
      wregistro75             := TRegistro75.Create;
      // Codigo Produto
      wregistro75.Codigo      := Trim(DMSintegra.fdqryLISTA_PRODUTOPRD_ID.AsString);
      // Data Inicial Sintegra
      wregistro75.DataInicial := DataInicial;
      // Data Final Sintegra
      wregistro75.DataFinal   := DataFinal;
      // Descrição Produto
      wregistro75.Descricao   := Trim(DMSintegra.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString);
      // Unidade Medida
      wregistro75.Unidade     := Trim(DMSintegra.fdqryLISTA_PRODUTOPRD_UN_VENDA.AsString);
      // NCM
      if (Trim(DMSintegra.fdqryLISTA_PRODUTONCM_CODIGO.AsString) <> EmptyStr) then      
        wregistro75.NCM := Trim(DMSintegra.fdqryLISTA_PRODUTONCM_CODIGO.AsString)
      else  
        wregistro75.NCM := '99999999';

      //Adiciona Registro 75
      DMSintegra.ACBrSintegra.Registros75.Add(wregistro75);

      DMSintegra.fdqryLISTA_PRODUTO.Next;
    end;
    FecharQueryProduto;
  except
    raise Exception.Create('Erro ao gerar registro 75');
  end;
end;

procedure GerarRegistro88EAN;
var
  wregistro88: TRegistro88Ean;
begin
  try
    AbrirQueryRegistro88EAN(DataInicial, DataFinal);
    DMSintegra.fdqryREGISTRO_88EAN.First;
    while (not (DMSintegra.fdqryREGISTRO_88EAN.Eof))do
    begin

      if (Length(Trim(DMSintegra.fdqryREGISTRO_88EANPRDC_COD_BARRAS.AsString)) >= 8) Then
      begin
        wregistro88 := TRegistro88Ean.Create;
        //EAN padrão Indefinido
        wregistro88.VersaoEan    := eanIndefinido;
        case Length(Trim(DMSintegra.fdqryREGISTRO_88EANPRDC_COD_BARRAS.AsString)) of
           8 : wregistro88.VersaoEan    := ean8;  //EAN TAMANHO 8
          12 : wregistro88.VersaoEan    := ean12; //EAN TAMANHO 12
          13 : wregistro88.VersaoEan    := ean13; //EAN TAMANHO 13
          14 : wregistro88.VersaoEan    := ean14; //EAN TAMANHO 14
        end;
        wregistro88.Codigo       := DMSintegra.fdqryREGISTRO_88EANPRD_ID.AsInteger;
        wregistro88.Descricao    := DMSintegra.fdqryREGISTRO_88EANPRD_DESCRICAO.AsString;
        wregistro88.Unidade      := Trim(DMSintegra.fdqryREGISTRO_88EANPRD_UN_VENDA.AsString);
        wregistro88.CodigoBarras := Trim(DMSintegra.fdqryREGISTRO_88EANPRDC_COD_BARRAS.AsString);
        DMSintegra.ACBrSintegra.Registros88Ean.Add(wregistro88);
      end;

      DMSintegra.fdqryREGISTRO_88EAN.Next;
    end;
    FecharQueryRegistro88EAN;
  except
    raise Exception.Create('Erro ao gerar registro 88EAN');
  end;
end;

procedure AbrirQueryNotaFiscal;
begin
  UClassSintegra.FecharQueryNotaFiscal;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.ParamByName('pTipo').AsString := DMSintegra.fdqryTB_SINTEGRASIN_VALOR_OUTRAS.AsString;
  DMSintegra.fdqryLISTA_NOTA_FISCAL.Open;
end;

procedure AbrirQueryConhecimentoTranspRec;
begin
  UClassSintegra.FecharQueryConhecimentoTranspRec;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.Open;
end;

procedure AbrirQueryConhecimentoTranspEmit;
begin
  UClassSintegra.FecharQueryConhecimentoTranspEmit;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.Open;
end;

procedure AbrirQueryConhecimentoTranspDocs;
begin
  UClassSintegra.FecharQueryConhecimentoTranspDocs;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('ctd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Open;
end;

procedure AbrirQueryNotaFiscalItem;
begin
  UClassSintegra.FecharQueryNotaFiscalItem;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('pTipo').AsString := DMSintegra.fdqryTB_SINTEGRASIN_VALOR_OUTRAS.AsString;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.Open;
end;

procedure AbrirQueryNotaFiscalItemVeic(pNota, pProduto: integer);
begin
  UClassSintegra.FecharQueryNotaFiscalItemVeic;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfi_nota').AsInteger := pNota;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfi_produto').AsInteger := pProduto;
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.Open;
end;

procedure AbrirQueryRegistro61;
begin
  DMSintegra.fdqryREGISTRO_61.Close;
  DMSintegra.fdqryREGISTRO_61.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_61.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_61.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_61.Open;

  //NFC-e
  DMSintegra.fdqryREGISTRO_61_NFCE.Close;
  DMSintegra.fdqryREGISTRO_61_NFCE.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_61_NFCE.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_61_NFCE.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_61_NFCE.Open;
end;

procedure AbrirQueryRegistro61r;
var
  SqlPadrao, SqlPadraoItem : string;
begin
  DMSintegra.fdqryREGISTRO_61r.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSintegra.fdqryREGISTRO_61r);
  DMSintegra.fdqryREGISTRO_61r.SQL.Clear;
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(SqlPadrao);
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' where                                                        ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('   (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)     ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' and                                                          ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('   (tb_nota_fiscal_consumidor.nfc_situacao <> ''C'')          ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' and                                                          ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('   (tb_nota_fiscal_consumidor.nfc_dt_venda between :data_inicial and :data_final)    ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' and                                                          ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('   (tb_nota_fiscal_consumidor_item.nfci_situacao <> ''C'')    ');

  if (TGlobal.GetInstance.EmpGerar61R = 'T') then
  begin
    DMSintegra.fdqryREGISTRO_61r.SQL.Add(' and                                                          ');
    DMSintegra.fdqryREGISTRO_61r.SQL.Add('   (tb_nota_fiscal_consumidor_item.nfci_aliquota > 0)         ');
  end;

  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' Group by  tb_nota_fiscal_consumidor.nfc_dt_venda,              ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('           tb_nota_fiscal_consumidor_item.nfci_produto,         ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add('           tb_nota_fiscal_consumidor_item.nfci_aliquota         ');
  DMSintegra.fdqryREGISTRO_61r.SQL.Add(' Order by tb_nota_fiscal_consumidor.nfc_dt_venda                ');

  DMSintegra.fdqryREGISTRO_61r.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_61r.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_61r.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_61r.Open;

  //NFC-e
  DMSintegra.fdqryREGISTRO_61R_NFCE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSintegra.fdqryREGISTRO_61R_NFCE);
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Clear;
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add(SqlPadrao);
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add(' where                                                        ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('    (                                                         ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfc_empresa)        ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     and                                                      ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       ((tb_nota_fiscal.nf_status <> ''C'') and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))  ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     or                                                       ');
//  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       (tb_nota_fiscal_nfe.nfe_forma_emissao = ''9''))        ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       ((tb_nota_fiscal.nf_status <> ''C'') and (tb_nota_fiscal_nfe.nfe_forma_emissao = ''9'')))  ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     and                                                      ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final) ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     and                                                      ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''65'')                    ');

  if (TGlobal.GetInstance.EmpGerar61R = 'T') then
  begin
    DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add(' and                                                          ');
    DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('   (tb_nota_fiscal_item.nfi_icms_aliq > 0)         ');
  end;

  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('    )                                                         ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add(' Group by  tb_nota_fiscal.nf_dt_emissao,                      ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                         ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq,                       ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add('     tb_nota_fiscal.nf_serie                                  ');
  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.Add(' Order by tb_nota_fiscal.nf_dt_emissao                        ');

  DMSintegra.fdqryREGISTRO_61R_NFCE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql61rnfce.txt');

  DMSintegra.fdqryREGISTRO_61R_NFCE.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_61R_NFCE.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_61R_NFCE.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_61R_NFCE.Open;
end;

procedure AbrirQueryRegistro60M;
begin
  UClassSintegra.FecharQueryRegistro60M;
  DMSintegra.fdqryREGISTRO_60M.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_60M.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_60M.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_60M.Open;
end;

procedure AbrirQueryRegistro60A(pReducao: Integer);
begin
  UClassSintegra.FecharQueryRegistro60A;
  DMSintegra.fdqryREGISTRO_60A.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_60A.ParamByName('rdz_id').AsInteger := pReducao;
  DMSintegra.fdqryREGISTRO_60A.Open;
end;

procedure AbrirQueryRegistro60D(pDataMovimento : TDate);
begin
  UClassSintegra.FecharQueryRegistro60D;
  DMSintegra.fdqryREGISTRO_60D.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_60D.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_60D.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_60D.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMSintegra.fdqryREGISTRO_60D.Open;
end;

procedure AbrirQueryRegistro60I(pDataMovimento : TDate);
begin
  UClassSintegra.FecharQueryRegistro60I;
  DMSintegra.fdqryREGISTRO_60I.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_60I.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_60I.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryREGISTRO_60I.Open;
end;

procedure AbrirQueryRegistro88EAN(DataInicial, DataFinal : TDate);
var
  SqlPadrao : string;
begin
  DMSintegra.fdqryREGISTRO_88EAN.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSintegra.fdqryREGISTRO_88EAN);
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Clear;
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(SqlPadrao);
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa )                                           ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(' and                                                                                      ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('    not(tb_prod_codigo_barras.prdc_cod_barras is null)                                    ');

  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(' and                                                                                      ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('     (tb_produto.prd_id in (                                                              ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             select distinct (tb_nota_fiscal_item.nfi_produto)            ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             from tb_nota_fiscal_item                                     ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                   ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)     ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             where                                                                                                                                                                              ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                               tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa                                                                                                                         ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             and                                                                                                                                                                                ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                               (tb_nota_fiscal.nf_dt_emissao between :datainicial and :datafinal)                                                                                                               ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             and                                                                                                                                                                                ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                               (tb_nota_fiscal.nf_status <> ''C'')                                                                                                                                              ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             and                                                                                                                                                                                ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                               ((tb_nota_fiscal.nf_modelo = 55) or (tb_nota_fiscal.nf_modelo = 1))                                                                                                              ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             and                                                                                                                                                                                ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                               (                                                                                                                                                                                ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                                  (tb_natureza_operacao.nop_emitir_receber = ''E'') and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'') or (tb_nota_fiscal.nf_status = ''C''))                                                     ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                                or                                                                                                                                                                              ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                                  (tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                                               ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                                )                                                                                                                                                                               ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             order by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_item.nfi_sequencia                                                                      ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                         )               ');

  if ((DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = EmptyStr)) then
  begin
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('or                                       ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('    (tb_produto.prd_id in (                                                                                                                                                                            ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            select distinct (tb_cupom_fiscal_item.cfii_produto)                                                                                                                        ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            from tb_cupom_fiscal_item                                                                                                                                                  ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            where                                                                                                                                                                      ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                              (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa)                                                                                                             ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                              (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                            ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                              (tb_cupom_fiscal.cfi_dt_emissao between :datainicial and :datafinal)                                                                                                     ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                              (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                                                                  ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            order by tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal_item.cfii_cupom_fiscal, tb_cupom_fiscal_item.cfii_sequencial                                                      ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                           )                                                                                                                                                                           ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                    )                                                                                                                                                                                  ');
  end;

  if (DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger > 0) then
  begin
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('or                                                          ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('   tb_produto.prd_id in (                                   ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                           select                           ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             tb_produto.prd_id              ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                           from tb_produto                  ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                           where                            ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             (tb_produto.prd_empresa = :prd_empresa)       ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                            and                                            ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                             ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data_inventario))  > 0) ');
    DMSintegra.fdqryREGISTRO_88EAN.SQL.Add('                           )                                ');
  end;

  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(' )                                                          ');
  DMSintegra.fdqryREGISTRO_88EAN.SQL.Add(' order by tb_produto.prd_id ');

  DMSintegra.fdqryREGISTRO_88EAN.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREGISTRO_88EAN.ParamByName('datainicial').AsDate := DataInicial;
  DMSintegra.fdqryREGISTRO_88EAN.ParamByName('datafinal').AsDate := DataFinal;

  if (DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger > 0) then
    DMSintegra.fdqryREGISTRO_88EAN.ParamByName('data_inventario').AsDate := DMSintegra.fdqryTB_SINTEGRASIN_DATA_INVENTARIO.AsDateTime;

  DMSintegra.fdqryREGISTRO_88EAN.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql88EAN.txt');

  DMSintegra.fdqryREGISTRO_88EAN.Open;
end;

procedure AbrirQueryProduto;
var
  SqlPadrao: String;
begin
  DMSintegra.fdqryLISTA_PRODUTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSintegra.fdqryLISTA_PRODUTO);
  DMSintegra.fdqryLISTA_PRODUTO.SQL.Clear;
  DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(SqlPadrao);
  DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(' where ((tb_produto.prd_empresa = :prd_empresa )');

  if ((DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = EmptyStr)) then
  begin
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(' and                                                                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('     (tb_produto.prd_id in (                                                              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             select distinct (tb_nota_fiscal_item.nfi_produto)            ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             from tb_nota_fiscal_item                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                   ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)     ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)                  ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             where                                                                                                                                                                              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               tb_nota_fiscal_item.nfi_empresa = :prd_empresa                                                                                                                        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               (tb_nota_fiscal.nf_dt_emissao between :datainicial and :datafinal)                                                                                                               ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               (tb_nota_fiscal.nf_status <> ''C'')                                                                                                                                              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               ((tb_nota_fiscal.nf_modelo = ''55'') or (tb_nota_fiscal.nf_modelo = ''01'') or (tb_nota_fiscal.nf_modelo = ''04'') or (tb_nota_fiscal.nf_modelo = ''06'') or (tb_nota_fiscal.nf_modelo = ''22'') or (tb_nota_fiscal.nf_modelo = ''29'') ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               or (tb_nota_fiscal.nf_modelo = ''65'')) ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               (                                                                                                                                                                                ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                  (tb_natureza_operacao.nop_emitir_receber = ''E'') and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'') or (tb_nota_fiscal.nf_status = ''C''))        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                or                                                                                                                                                                              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                  (tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                                             ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                or                                                                                                                                                                              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                  (tb_nota_fiscal_nfe.nfe_forma_emissao = 9)                                                                                                                                    ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                )                                                                                                                                                                               ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             order by tb_nota_fiscal.nf_dt_emissao, tb_nota_fiscal_item.nfi_nota_fiscal, tb_nota_fiscal_item.nfi_sequencia                                                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                         )                                                                                                                                                                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('     )                                                                                                                                                                                                          ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(' or                                                                                                                                                                                                                                                       ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('     (tb_produto.prd_id in (                                                                                                                                                                                                                               ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             select distinct (tb_nota_fiscal_consumidor_item.nfci_produto)                                                                                                                                                                 ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             from tb_nota_fiscal_consumidor_item                                                                                                                                                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               left outer join tb_nota_fiscal_consumidor on (tb_nota_fiscal_consumidor_item.nfci_empresa = tb_nota_fiscal_consumidor.nfc_empresa) and (tb_nota_fiscal_consumidor_item.nfci_numero_nota = tb_nota_fiscal_consumidor.nfc_id) ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             where                                                                                                                                                                                                                         ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               tb_nota_fiscal_consumidor_item.nfci_empresa = :prd_empresa                                                                                                                                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               (tb_nota_fiscal_consumidor.nfc_dt_venda between :datainicial and :datafinal)                                                                                                                                                ');

    if (TGlobal.GetInstance.EmpGerar61R = 'T') then
    begin
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             and                                                                                                                                                                                                                           ');
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                               (tb_nota_fiscal_consumidor_item.nfci_aliquota > 0)                                                                                                                                                                          ');
    end;

    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                             order by tb_nota_fiscal_consumidor.nfc_dt_venda, tb_nota_fiscal_consumidor.nfc_id                                                                                                                                             ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                           )                                                                                                                                                                                                                               ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('     )                                                                                                                                                                                                                                                     ');
  end;

  if ((DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = EmptyStr)) then
  begin
    if ((DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = EmptyStr)) then
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('or                                       ')
    else
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('and                                      ');

    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('    (tb_produto.prd_id in (');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            select distinct (tb_cupom_fiscal_item.cfii_produto)');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            from tb_cupom_fiscal_item');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            where                                                                                                                                                                      ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              (tb_cupom_fiscal_item.cfii_empresa = :prd_empresa)                                                                                                             ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                            ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              (tb_cupom_fiscal.cfi_dt_emissao between :datainicial and :datafinal)                                                                                                     ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            and                                                                                                                                                                        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                                                                  ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            order by tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal_item.cfii_cupom_fiscal, tb_cupom_fiscal_item.cfii_sequencial');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                           )             ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('    )                                    ');
  end;

  if (DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger > 0) then
  begin

    if ((DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = 'S') or (DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString = EmptyStr) or (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = EmptyStr)) then
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('or                                                          ')
    else
      DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('and                                                         ');

    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('    (tb_produto.prd_id in (                                   ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            select distinct (tb_inventario_item.invi_produto)              ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            from tb_inventario_item                                        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              left outer join tb_inventario on (tb_inventario_item.invi_empresa = tb_inventario.inv_empresa) and (tb_inventario_item.invi_inventario = tb_inventario.inv_id) ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                            where                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                ((tb_inventario_item.invi_empresa = :prd_empresa) ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              and                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                (tb_inventario_item.invi_inventario = :invi_inventario)     ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              and                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                (tb_inventario_item.invi_produto = tb_produto.prd_id)        ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                              and                                                           ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                                (tb_inventario_item.invi_qtde_calculado > 0))               ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('                          )                                                                 ');
    DMSintegra.fdqryLISTA_PRODUTO.SQL.Add('    )                                                          ');
  end;

  DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(' )                                                          ');
  DMSintegra.fdqryLISTA_PRODUTO.SQL.Add(' order by tb_produto.prd_id ');

  DMSintegra.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_PRODUTO.ParamByName('datainicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_PRODUTO.ParamByName('datafinal').AsDate := DataFinal;

  if (DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger > 0) then
    DMSintegra.fdqryLISTA_PRODUTO.ParamByName('invi_inventario').AsInteger := DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger;

  DMSintegra.fdqryLISTA_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMSintegra.fdqryLISTA_PRODUTO.Open;
end;

procedure AbrirQueryRegistro51;
begin
  DMSintegra.fdqryLISTA_REGISTRO_51.Close;
  DMSintegra.fdqryLISTA_REGISTRO_51.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_REGISTRO_51.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_REGISTRO_51.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_REGISTRO_51.Open;
end;

procedure AbrirQueryRegistro53;
begin
  DMSintegra.fdqryLISTA_REGISTRO_53.Close;
  DMSintegra.fdqryLISTA_REGISTRO_53.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_REGISTRO_53.ParamByName('data_inicial').AsDate := DataInicial;
  DMSintegra.fdqryLISTA_REGISTRO_53.ParamByName('data_final').AsDate := DataFinal;
  DMSintegra.fdqryLISTA_REGISTRO_53.Open;
end;

procedure FecharQueryNotaFiscal;
begin
  DMSintegra.fdqryLISTA_NOTA_FISCAL.Close;
end;

procedure FecharQueryNotaFiscalItem;
begin
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
end;

procedure FecharQueryNotaFiscalItemVeic;
begin
  DMSintegra.fdqryLISTA_NOTA_FISCAL_ITEM_VEIC.Close;
end;

procedure FecharQueryRegistro60M;
begin
  DMSintegra.fdqryREGISTRO_60M.Close;
end;

procedure FecharQueryRegistro60A;
begin
  DMSintegra.fdqryREGISTRO_60A.Close;
end;

procedure FecharQueryRegistro60D;
begin
  DMSintegra.fdqryREGISTRO_60D.Close;
end;

procedure FecharQueryRegistro60I;
begin
  DMSintegra.fdqryREGISTRO_60I.Close;
end;

procedure FecharQueryConhecimentoTranspRec;
begin
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_REC.Close;
end;

procedure FecharQueryConhecimentoTranspEmit;
begin
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP.Close;
end;

procedure FecharQueryConhecimentoTranspDocs;
begin
  DMSintegra.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Close;
end;

procedure FecharQueryProduto;
begin
  DMSintegra.fdqryLISTA_PRODUTO.Close;
end;

procedure FecharQueryRegistro88EAN;
begin
  DMSintegra.fdqryREGISTRO_88EAN.Close;
end;

procedure FecharQueryRegistro51;
begin
  DMSintegra.fdqryLISTA_REGISTRO_51.Close;
end;

procedure FecharQueryRegistro53;
begin
  DMSintegra.fdqryLISTA_REGISTRO_53.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSintegra.fdtrnsSintegra.StartTransaction;
  DMSintegra.fdqryTB_SINTEGRA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSintegra.fdqryTB_SINTEGRA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSintegra.fdqryTB_SINTEGRASIN_EMPRESA.AsInteger      := TGlobal.GetInstance.EmpId;
    DMSintegra.fdqryTB_SINTEGRASIN_ATUALIZADO.AsString    := 'N';
    DMSintegra.fdqryTB_SINTEGRASIN_ENTRADA.AsString       := 'S';
    DMSintegra.fdqryTB_SINTEGRASIN_SAIDA.AsString         := 'S';
    DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString        := 'N';
    DMSintegra.fdqryTB_SINTEGRASIN_VALOR_OUTRAS.AsString  := 'N';
    DMSintegra.fdqryTB_SINTEGRASIN_CONVERTER_090.AsString := 'N';
    DMSintegra.fdqryTB_SINTEGRASIN_SOMAR_IPI.AsString     := 'N';
    DMSintegra.fdqryTB_SINTEGRASIN_FINALIDADE.AsString    := '1';
    DMSintegra.fdqryTB_SINTEGRASIN_USUARIO.AsInteger      := TGlobal.GetInstance.UsuId;

    // 4 - Preecher os campos chave

  end;
  if ((Acao = 'A') or (Acao = 'G')) then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSintegra.fdqryTB_SINTEGRA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryProdutoEstoque();
begin
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Close;
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.ParamByName('invi_inventario').AsInteger := DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger;
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Open;
end;

procedure FecharQueryProdutoEstoque;
begin
  DMSintegra.fdqryLISTA_PRODUTO_ESTOQUE.Close;
end;

procedure AbrirQueryLista;
begin
  DMSintegra.fdqryLISTA_SINTEGRA.ParamByName('sin_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_SINTEGRA.Open();
end;

procedure FecharQueryLista;
begin
  DMSintegra.fdqryLISTA_SINTEGRA.Close;
  DMSintegra.fdqryPESQUISA_INVENTARIO.Close;
  if (DMSintegra.fdtrnsSintegra.Active) then
    DMSintegra.fdtrnsSintegra.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //Abrir inventários gerados
  UClassSintegra.AbrirQueryPesquisaInventario();
  //Abrir Query
  DMSintegra.fdqryTB_SINTEGRA.Close;
  DMSintegra.fdqryTB_SINTEGRA.ParamByName('sin_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryTB_SINTEGRA.ParamByName('sin_mes').AsInteger := pAbertura.pInteger01;
  DMSintegra.fdqryTB_SINTEGRA.ParamByName('sin_ano').AsInteger := pAbertura.pInteger02;
  DMSintegra.fdqryTB_SINTEGRA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'G')) then
    begin
      if (DMSintegra.fdqryTB_SINTEGRA.State in [dsEdit, dsInsert]) then
        DMSintegra.fdqryTB_SINTEGRA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMSintegra.fdqryTB_SINTEGRA.Delete;
    end;
    if (DMSintegra.fdtrnsSintegra.Active) then
      DMSintegra.fdtrnsSintegra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSintegra.fdqryTB_SINTEGRA.State in [dsEdit]) then
      DMSintegra.fdqryTB_SINTEGRA.Cancel;
    if (DMSintegra.fdtrnsSintegra.Active) then
      DMSintegra.fdtrnsSintegra.Rollback;
  end;
  DMSintegra.fdqryTB_SINTEGRA.Close;
  DMSintegra.fdqryPESQUISA_INVENTARIO.Close;
end;

function RetornarTotalizadores60A(pReducaoZ: Integer): TTotalizador60A;
var
  Query: TFDQuery;
  r60A: TTotalizador60A;
begin
  r60A := TTotalizador60A.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSintegra.fdtrnsSintegra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                 ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_id,                           ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_icms_total,                   ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_icms_cancelamento,            ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_icms_desconto,                ');
    Query.SQL.Add('    tb_ecf_reducao_z.rdz_icms_acrescimo                ');
    Query.SQL.Add('from tb_ecf_reducao_z                                  ');
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('   (                                                   ');
    Query.SQL.Add('         (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa) ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('         (tb_ecf_reducao_z.rdz_id = :rdz_id)           ');
    Query.SQL.Add('   )                                                   ');
    Query.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rdz_id').AsInteger := pReducaoZ;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      r60A.FRdzId               :=   Query.FieldByName('rdz_id').AsInteger;
      r60A.FRdzICMSTotal        :=   Query.FieldByName('rdz_icms_total').AsCurrency;
      r60A.FRdzICMSCancelamento :=   Query.FieldByName('rdz_icms_cancelamento').AsCurrency;
      r60A.FRdzICMSDesconto     :=   Query.FieldByName('rdz_icms_desconto').AsCurrency;
      r60A.FRdzICMSAcrescimo    :=   Query.FieldByName('rdz_icms_acrescimo').AsCurrency;
    end
    else
      r60A.FRdzId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := r60A;
end;

procedure AtualizarDadosGeracaoSintegra();
begin
  // Preencher Campos para gravar no BD
  if not(DMSintegra.fdqryTB_SINTEGRA.State in [dsEdit, dsInsert]) then
    DMSintegra.fdqryTB_SINTEGRA.Edit;
  DMSintegra.fdqryTB_SINTEGRASIN_DT_GERACAO.AsDateTime    := getDate;
  DMSintegra.fdqryTB_SINTEGRASIN_DT_LANCAMENTO.AsDateTime := getNow;
  DMSintegra.fdqryTB_SINTEGRASIN_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;
  DMSintegra.fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO.AsString := 'Sintegra\Sintegra' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('00', vMes) + '-' + FormatFloat('0000', vAno) + '.txt';
  DMSintegra.fdqryTB_SINTEGRASIN_ATUALIZADO.AsString      := 'S';
end;

function VerificaMovimento(pDataInicial, pDataFinal: TDate): string;
var
  vMsg: string;
begin
  Result := EmptyStr;
  vMsg := EmptyStr;
  DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.Close;
  DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.ParamByName('data_inicial').AsDate := pDataInicial;
  DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.ParamByName('data_final').AsDate := pDataFinal;
  DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.Open;
  if (DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.RecordCount > 0) then
  begin
    DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.First;
    while (not (DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.Eof))do
    begin
      vMsg := vMsg
              + 'MOVIMENTO: '
              + DMSintegra.fdqryLISTA_SEM_MOVIMENTO_ZCFI_DT_EMISSAO.AsString
              + ' ECF: '
              + DMSintegra.fdqryLISTA_SEM_MOVIMENTO_ZECF_NUMERO_SERIE.AsString
              + sLineBreak;
      DMSintegra.fdqryLISTA_SEM_MOVIMENTO_Z.Next;
    end;
    Result := vMsg;
  end;
end;

procedure AbrirQueryPesquisaInventario();
begin
  DMSintegra.fdqryPESQUISA_INVENTARIO.Close;
  DMSintegra.fdqryPESQUISA_INVENTARIO.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryPESQUISA_INVENTARIO.Open;
end;

procedure AbrirQueryRelSintegra(pFiltro, pCFOP: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao, SqlPadraoSai, SqlPadraoCup: String;
begin
  DMSintegra.fdqryREL_SINTEGRA_NF.Close;
  DMSintegra.fdqryREL_REDUCAO_Z.Close;
  DMSintegra.fdqryREL_SINTEGRA_CFOP.Close;

  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSintegra.fdqryREL_SINTEGRA_NF);
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Clear;
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add(SqlPadrao);
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add(' where                                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   (                                                                                                                                                                                          ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   and                                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                                                    ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   and                                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      ((tb_nota_fiscal.nf_modelo = ''55'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''65'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''57'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''01'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''06'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''22'') or                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''29''))                                                                                                                                                   ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   and                                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      (                                                                                                                                                                                       ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('         (                                                                                                                                                                                    ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            (tb_natureza_operacao.nop_emitir_receber = ''E'')                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('         and                                                                                                                                                                                  ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            (                                                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('               (tb_nota_fiscal.nf_status = ''T'')                                                                                                                                             ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            or                                                                                                                                                                                ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('               (tb_nota_fiscal.nf_status = ''E'')                                                                                                                                             ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            )                                                                                                                                                                                 ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('         )                                                                                                                                                                                    ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      or                                                                                                                                                                                      ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                                                    ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      )                                                                                                                                                                                       ');

  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   and                                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      (tb_natureza_operacao.nop_emitir_receber = :Tipo_NF)                                                                                                                                    ');

  if (pCFOP <> EmptyStr) then
  begin
    DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   and                                                                                                                                                                                      ');
    DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('      (tb_nota_fiscal_item.nfi_cfop = ' + pCFOP + ')                                                                                                                                        ');
  end;

  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   )                                                                                                                                                                                          ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   group by nf_dt_emissao,                                                                                                                                                                    ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal_item.nfi_nota_fiscal,                                                                                                                                              ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal_item.nfi_cfop,                                                                                                                                                     ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal.nf_numero,                                                                                                                                                         ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal.nf_modelo,                                                                                                                                                         ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal.nf_serie,                                                                                                                                                          ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            tb_nota_fiscal.nf_status,                                                                                                                                                         ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            Dest_Nome,                                                                                                                                                                        ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            Dest_Estado,                                                                                                                                                                      ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('            Agrupar                                                                                                                                                                           ');
  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.Add('   order by nf_dt_emissao, tb_nota_fiscal.nf_numero, Agrupar                                                                                                                                                 ');

  DMSintegra.fdqryREL_SINTEGRA_NF.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREL_SINTEGRA_NF.ParamByName('data_inicial').AsDate := pDataInicial;
  DMSintegra.fdqryREL_SINTEGRA_NF.ParamByName('data_final').AsDate := pDataFinal;

  if (pFiltro = 'V') then
    DMSintegra.fdqryREL_SINTEGRA_NF.ParamByName('Tipo_NF').AsString := 'E'
  else
    DMSintegra.fdqryREL_SINTEGRA_NF.ParamByName('Tipo_NF').AsString := pFiltro;

  DMSintegra.fdqryREL_SINTEGRA_NF.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlsintegra.txt');

  DMSintegra.fdqryREL_SINTEGRA_NF.Open;

  if (pFiltro = 'C') or (pFiltro = 'V') then
  begin
    //Query REDUÇÃO
    DMSintegra.fdqryREL_REDUCAO_Z.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMSintegra.fdqryREL_REDUCAO_Z.ParamByName('data_inicial').AsDate := pDataInicial;
    DMSintegra.fdqryREL_REDUCAO_Z.ParamByName('data_final').AsDate := pDataFinal;
    DMSintegra.fdqryREL_REDUCAO_Z.Open;
  end;

  //Query CFOP
  DMSintegra.fdqryREL_SINTEGRA_CFOP.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSintegra.fdqryREL_SINTEGRA_CFOP.ParamByName('data_inicial').AsDate := pDataInicial;
  DMSintegra.fdqryREL_SINTEGRA_CFOP.ParamByName('data_final').AsDate := pDataFinal;
  DMSintegra.fdqryREL_SINTEGRA_CFOP.ParamByName('Tipo_NF').AsString := pFiltro;
  DMSintegra.fdqryREL_SINTEGRA_CFOP.Open;
end;

procedure FecharQueryRelSintegra();
begin

end;

end.
