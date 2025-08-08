unit UClassContrato;

interface

uses UClassGlobal, UDMContrato, ComObj, System.Variants, sysUtils, StdCtrls, windows, Messages, Vcl.Forms,
      Vcl.Dialogs, Classes, Controls, ExtCtrls, TLHelp32, PsAPI;

  //Procedimentos
  procedure AbrirQueryNOTA_FISCAL(pAbertura: TParametro);
  procedure AbrirQueryITEM_NOTA_FISCAL(pAbertura: TParametro);
  procedure AbrirQueryCHEQUE(pAbertura: TParametro);
  procedure AbrirQueryRECEBIMENTO(pAbertura: TParametro);
  procedure FecharQuerys;
  procedure PreencheContrato;
  //Funções
  function Mata_Processo_killtask(ExeFileName: string): Integer;

implementation

{Criar os métodos de abertura e fechamento das querys}

uses UDMNotaFiscalEmitida;

procedure AbrirQueryNOTA_FISCAL(pAbertura: TParametro);
begin
  DMContrato.qryNOTA_FISCAL.Close;
  DMContrato.qryNOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContrato.qryNOTA_FISCAL.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMContrato.qryNOTA_FISCAL.Open;
end;

procedure AbrirQueryITEM_NOTA_FISCAL(pAbertura: TParametro);
begin
  DMContrato.qryITEM_NF.Close;
  DMContrato.qryITEM_NF.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContrato.qryITEM_NF.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMContrato.qryITEM_NF.Open;
end;

procedure AbrirQueryCHEQUE(pAbertura: TParametro);
begin
  DMContrato.qryCHEQUE.Close;
  DMContrato.qryCHEQUE.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContrato.qryCHEQUE.ParamByName('nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMContrato.qryCHEQUE.Open;
end;

procedure AbrirQueryRECEBIMENTO(pAbertura: TParametro);
begin
  DMContrato.qryRECEBIMENTO.Close;
  DMContrato.qryRECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContrato.qryRECEBIMENTO.ParamByName('nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMContrato.qryRECEBIMENTO.Open;
end;

procedure FecharQuerys;
begin
  DMContrato.qryNOTA_FISCAL.Close;
  DMContrato.qryITEM_NF.Close;
  DMContrato.qryCHEQUE.Close;
  DMContrato.qryRECEBIMENTO.Close;
end;

{Método de manipulação do arquivo de contrato}

procedure PreencheContrato;
var
  WinWord, Docs, Doc : OLEVariant;
  Arquivo, Cheques, recebimento_quitado, recebimento_aberto, finaliza_frase : string;
  qtd : Integer;
  bFound, possui_rec_aberto, possui_cheque_aberto : Boolean;

begin
  //Mato o processo do word se estiver aberto.
  Mata_Processo_killtask('WINWORD.EXE');
  //Pego o caminho do arquivo
  arquivo := extractfilepath(application.exename) + 'CONTRATO PROMESSA COMPRA E VENDA.doc';
  if not FileExists(Arquivo) then
  begin
    MessageDlg('O arquivo CONTRATO não foi encontrado.',  mtError, [mbOK], 0);
    Exit;
  end;
 // Cria objeto principal de controle
  try
    WinWord := CreateOleObject('Word.Application');
  except
    on E: Exception do
    begin
      e.Message := 'Instale o Microsoft Office Word!'
    end;
  end;
  // Se vai mostrar o word ou não
  WinWord.Visible := False;
  // Pega uma interface para o objeto que manipula documentos
  Docs := WinWord.Documents;
  // Abre o Documento
  Doc := Docs.Open(arquivo);

  // Substitui os campos no texto via "name parameters", usei operador % mas pode ser qualquer outra marcação.

  {Montagem dos dados da empresa ==========================================================================================}

  Doc.Content.Find.Execute(FindText := '%razao_empresa', ReplaceWith    := UClassGlobal.TGlobal.GetInstance.EmpRazao_social);
  Doc.Content.Find.Execute(FindText := '%cnpj_empresa', ReplaceWith    := UClassGlobal.TGlobal.GetInstance.EmpCnpj);
  Doc.Content.Find.Execute(FindText := '%ie_empresa', ReplaceWith       := UClassGlobal.TGlobal.GetInstance.EmpIe);
  Doc.Content.Find.Execute(FindText := '%endereco_empresa', ReplaceWith := UClassGlobal.TGlobal.GetInstance.EmpEndereco);
  Doc.Content.Find.Execute(FindText := '%nº_empresa', ReplaceWith       := UClassGlobal.TGlobal.GetInstance.EmpNumero);
  Doc.Content.Find.Execute(FindText := '%bairro_empresa', ReplaceWith   := UClassGlobal.TGlobal.GetInstance.EmpBairro);
  Doc.Content.Find.Execute(FindText := '%cidade_empresa', ReplaceWith   := UClassGlobal.TGlobal.GetInstance.CidNome);

  {Montagem dos dados do cliente ==========================================================================================}

  Doc.Content.Find.Execute(FindText := '%nome_comprador', ReplaceWith := DMContrato.qryNOTA_FISCALCLI_RSOCIAL_NOME.Text);
  Doc.Content.Find.Execute(FindText := '%nacionalidade', ReplaceWith  := DMContrato.qryNOTA_FISCALCLI_NACIONALIDADE.AsString);
  Doc.Content.Find.Execute(FindText := '%estado_civil', ReplaceWith   := DMContrato.qryNOTA_FISCALCLI_ESTADO_CIVIL.AsString);
  Doc.Content.Find.Execute(FindText := '%profissao', ReplaceWith      := DMContrato.qryNOTA_FISCALCLI_PROFISSAO.AsString);
  Doc.Content.Find.Execute(FindText := '%cpf', ReplaceWith            := DMContrato.qryNOTA_FISCALCLI_CNPJ_CPF.AsString);
  Doc.Content.Find.Execute(FindText := '%rg', ReplaceWith             := DMContrato.qryNOTA_FISCALCLI_IE_RG.AsString);
  Doc.Content.Find.Execute(FindText := '%logradouro', ReplaceWith     := DMContrato.qryNOTA_FISCALCLI_ENDERECO.AsString);
  Doc.Content.Find.Execute(FindText := '%numero', ReplaceWith         := DMContrato.qryNOTA_FISCALCLI_NUMERO.AsString);
  Doc.Content.Find.Execute(FindText := '%bairro', ReplaceWith         := DMContrato.qryNOTA_FISCALCLI_BAIRRO.AsString);
  Doc.Content.Find.Execute(FindText := '%cidade', ReplaceWith         := DMContrato.qryNOTA_FISCALCLI_CIDADE.AsString);
  Doc.Content.Find.Execute(FindText := '%estado', ReplaceWith         := DMContrato.qryNOTA_FISCALEST_SIGLA.AsString);

  {Montagem dos produtos ==================================================================================================}

  if DMContrato.qryITEM_NF.RecordCount = 1 then
  begin
    Doc.Content.Find.Execute(FindText := '%veiculo', ReplaceWith := DMContrato.qryITEM_NFNFI_DESCRICAO.AsString);
    Doc.Content.Find.Execute(FindText := '%modelo', ReplaceWith  := DMContrato.qryITEM_NFNFIV_ANO_MODELO.AsString);
    Doc.Content.Find.Execute(FindText := '%cor', ReplaceWith     := DMContrato.qryITEM_NFNFIV_COR_DESCRICAO.AsString);
    Doc.Content.Find.Execute(FindText := '%chassi', ReplaceWith  := DMContrato.qryITEM_NFNFIV_CHASSI.AsString);
    Doc.Content.Find.Execute(FindText := '%motor', ReplaceWith   := DMContrato.qryITEM_NFNFIV_NUMERO_MOTOR.AsString);
    Doc.Content.Find.Execute(FindText := '%anofab', ReplaceWith  := dmcontrato.qryITEM_NFNFIV_ANO_FABRICACAO.AsString);
    Doc.Content.Find.Execute(FindText := '%num_nfe', ReplaceWith := dmcontrato.qryNOTA_FISCALNF_NUMERO.AsString + ' denominado bem 01.');
  end
  else
  begin
   // raise Exception.Create('É necessário gerar um contrato por veículo!');
  end;

  {Montagem dos valores ===================================================================================================}

  if DMContrato.qryITEM_NF.RecordCount = 1 then
  begin
    Doc.Content.Find.Execute(FindText := '%total', ReplaceWith                  := FormatFloat(',0.00', DMContrato.qryITEM_NFNFI_VALOR_TOTAL.AsCurrency));
    Doc.Content.Find.Execute(FindText := '%total_extenso', ReplaceWith          := UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryITEM_NFNFI_VALOR_TOTAL.AsCurrency));
    Doc.Content.Find.Execute(FindText := '%valor_entrada', ReplaceWith          := DMContrato.qryNOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsString);
    Doc.Content.Find.Execute(FindText := '%total_entrada_extenso', ReplaceWith  := UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryNOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency));
    Doc.Content.Find.Execute(FindText := '%qtd_parcelas', ReplaceWith           := DMContrato.qryNOTA_FISCALFPG_NR_PARCELAS.AsString);
    Doc.Content.Find.Execute(FindText := '%valor_parcelas', ReplaceWith         := dmcontrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsString);
    Doc.Content.Find.Execute(FindText := '%extenso_valor_parcelas', ReplaceWith := UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsCurrency));
    Doc.Content.Find.Execute(FindText := '%data_vencimento', ReplaceWith        := DMContrato.qryRECEBIMENTOREC_DT_VENCIMENTO.AsString);
  end;

   ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  {Montagem dos recebimentos quitados ====================================================================================}
  recebimento_quitado := EmptyStr;
  recebimento_aberto := EmptyStr;

  if (DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsString = EmptyStr) and (DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsString = EmptyStr) then
  begin
    recebimento_quitado := 'Não há valores correspondentes à entrada para cheques ou dinheiro.';
  end;

  if not (DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsString = EmptyStr) then
  begin
    recebimento_quitado := 'Dinheiro: R$' + FormatFloat(',0.00', DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency) + ' (' +
                            UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency) + ')' + #13;
  end;

  if not(DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsString = EmptyStr) then
  begin
    recebimento_quitado := recebimento_quitado + '           Cheque: R$' + FormatFloat(',0.00', DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency) + ' (' +
                           UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency) + ')';
  end;

  Doc.Content.Find.Execute(FindText := '%Rec_Quitados', ReplaceWith   := recebimento_quitado + '.');

  {Montagem dos recebimentos em aberto ===================================================================================}
  qtd := DMContrato.qryRECEBIMENTO.RecordCount;

  if DMContrato.qryRECEBIMENTO.RecordCount >= 1 then
  begin
    DMContrato.qryRECEBIMENTO.First;
    possui_rec_aberto := False;
    while not DMContrato.qryRECEBIMENTO.Eof do
    begin
      if DMContrato.qryRECEBIMENTOREC_ABERTO.AsString = 'S' then
      begin
      possui_rec_aberto := True;
        if DMContrato.qryRECEBIMENTO.Bof then
        begin
          recebimento_aberto := 'Doc. Nº: '         + DMContrato.qryRECEBIMENTOREC_DOCUMENTO.AsString     + ', ' +
                                'Data Vencimento: ' + DMContrato.qryRECEBIMENTOREC_DT_VENCIMENTO.AsString + ', ' +
                                'Valor: '           + FormatFloat(',0.00', DMContrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsCurrency) + ' (' +
                                UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsCurrency) + ')';

        end
        else
        begin
          recebimento_aberto := recebimento_aberto + #13 +
                                'Doc. Nº: '         + DMContrato.qryRECEBIMENTOREC_DOCUMENTO.AsString     + ', ' +
                                'Data Vencimento: ' + DMContrato.qryRECEBIMENTOREC_DT_VENCIMENTO.AsString + ', ' +
                                'Valor: '           + FormatFloat(',0.00', DMContrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsCurrency) + ' (' +
                                UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryRECEBIMENTOVALOR_DOCUMENTO.AsCurrency) + ')';
        end;
        if DMContrato.qryRECEBIMENTO.RecNo = qtd then
          finaliza_frase := '.'
        else
          finaliza_frase := ';';
      end
      else
      begin
        if possui_rec_aberto = False then
          recebimento_aberto := 'Não há duplicatas em aberto para este cliente.'
        else
          recebimento_aberto := recebimento_aberto + '';
      end;
      DMContrato.qryRECEBIMENTO.Next;
    end;
    if possui_rec_aberto = False then
    begin
      Doc.Content.Find.Execute(FindText := '%Rec_Abertos', ReplaceWith := recebimento_aberto);
    end
    else
    try
      //Doc.Content.Find.Execute(FindText := '%Rec_Abertos', ReplaceWith := recebimento_aberto + finaliza_frase);
      recebimento_aberto := recebimento_aberto + finaliza_frase;
      if (Length(recebimento_aberto) > 254) then
      begin
        bFound := WinWord.selection.find.execute(FindText := '%Rec_Abertos');
        while bFound do
        begin
          WinWord.selection.typetext(recebimento_aberto);
          bfound := WinWord.selection.Find.execute(FindText := '%Rec_Abertos');
        end;
      end;
    except
      Mata_Processo_killtask('WINWORD.EXE');
    end;
  end
  else
  begin
    recebimento_aberto := 'Não há duplicatas em aberto para este recebimento.';
    Doc.Content.Find.Execute(FindText := '%Rec_Abertos', ReplaceWith := recebimento_aberto);
  end;

     ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    {Montagem dos cheques ==================================================================================================}

  if DMContrato.qryCHEQUE.RecordCount = 1 then
  begin
    Cheques :=     'Nº: '      + DMContrato.qryCHEQUECHR_NUMERO_CHEQUE.AsString  + ', ' +
                   'Banco: '   + DMContrato.qryCHEQUECHR_BANCO.AsString          + ', ' +
                   'Agência: ' + DMContrato.qryCHEQUECHR_NUMERO_AGENCIA.AsString + ', ' +
                   'Conta: '   + DMContrato.qryCHEQUECHR_NUMERO_CONTA.AsString   + ', ' +
                   'Valor: R$' + FormatFloat(',0.00', DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency)                             + ' (' +
                                 UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency) + '), ' +
                   'Data: '    + dmcontrato.qryCHEQUECHR_DT_VENCIMENTO.AsString;
  end
  else
  if DMContrato.qryCHEQUE.RecordCount > 1 then
  begin
    qtd := DMContrato.qryCHEQUE.RecordCount;
    DMContrato.qryCHEQUE.First;

    while not DMContrato.qryCHEQUE.Eof do
    begin
      if DMContrato.qryCHEQUE.Bof then
      begin
        Cheques := 'Nº: '      + DMContrato.qryCHEQUECHR_NUMERO_CHEQUE.AsString  + ', ' +
                   'Banco: '   + DMContrato.qryCHEQUECHR_BANCO.AsString          + ', ' +
                   'Agência: ' + DMContrato.qryCHEQUECHR_NUMERO_AGENCIA.AsString + ', ' +
                   'Conta: '   + DMContrato.qryCHEQUECHR_NUMERO_CONTA.AsString   + ', ' +
                   'Valor: R$' + FormatFloat(',0.00', DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency)                             + ' (' +
                                 UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency) + '), ' +
                   'Data: '    + dmcontrato.qryCHEQUECHR_DT_VENCIMENTO.AsString;
      end
      else
      begin
        Cheques := Cheques + #13 + '          ' +
                   'Nº: '      + DMContrato.qryCHEQUECHR_NUMERO_CHEQUE.AsString  + ', ' +
                   'Banco: '   + DMContrato.qryCHEQUECHR_BANCO.AsString          + ', ' +
                   'Agência: ' + DMContrato.qryCHEQUECHR_NUMERO_AGENCIA.AsString + ', ' +
                   'Conta: '   + DMContrato.qryCHEQUECHR_NUMERO_CONTA.AsString   + ', ' +
                   'Valor: R$' + FormatFloat(',0.00', DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency)                             + ' (' +
                                 UClassGlobal.TGlobal.GetInstance.valorPorExtenso(DMContrato.qryCHEQUECHR_VALOR_CHEQUE.AsCurrency) + '), ' +
                   'Data: '    + dmcontrato.qryCHEQUECHR_DT_VENCIMENTO.AsString;
      end;
      if DMContrato.qryCHEQUE.RecNo = qtd then
        finaliza_frase := '.'
      else
        finaliza_frase := ';';

      DMContrato.qryCHEQUE.Next;
    end;
    try
      Cheques := Cheques + finaliza_frase;
      if (Length(Cheques) > 254) then
      begin
        bFound := WinWord.selection.find.execute(FindText := '%Cheques');
        while bFound do
        begin
          WinWord.selection.typetext(Cheques);
          bfound := WinWord.selection.Find.execute(FindText := '%Cheques');
        end;
      end;
    except
      Mata_Processo_killtask('WINWORD.EXE');
    end;
  end
  else
  if DMContrato.qryCHEQUE.RecordCount = 0 then
  begin
    cheques := 'Não há cheques em aberto para este cliente.';
    Doc.Content.Find.Execute(FindText := '%Cheques', ReplaceWith := Cheques);
  end;
  // Grava documento.
  Doc.SaveAs('Contrato1.Doc');
  //Impressão
  Doc.Printout(False);
  winword.Activedocument.Close(SaveChanges :=0);
  //Fecha o Word.
  WinWord.Quit;
  WinWord := Unassigned;
  Mata_Processo_killtask('WINWORD.EXE');
end;

function Mata_Processo_killtask(ExeFileName: string): Integer;
const
  PROCESS_TERMINATE = $0001;
var
  ContinueLoop: BOOL;
  FSnapshotHandle: THandle;
  FProcessEntry32: TProcessEntry32;
begin
  Result := 0;
  FSnapshotHandle := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  FProcessEntry32.dwSize := SizeOf(FProcessEntry32);
  ContinueLoop := Process32First(FSnapshotHandle, FProcessEntry32);

  while Integer(ContinueLoop) <> 0 do
  begin
    if ((UpperCase(ExtractFileName(FProcessEntry32.szExeFile)) = UpperCase(ExeFileName)) or (UpperCase(FProcessEntry32.szExeFile) = UpperCase(ExeFileName))) then
      Result := Integer(TerminateProcess(OpenProcess(PROCESS_TERMINATE, BOOL(0), FProcessEntry32.th32ProcessID), 0));
    ContinueLoop := Process32Next(FSnapshotHandle, FProcessEntry32);
  end;
  CloseHandle(FSnapshotHandle);
end;


//procedure GerarTermoGarantia(pMeses: Integer);
//var
//  Local_Data, Rodape : string;
//  vMesesFab, vMesesLoja: Integer;
//begin
//{ MODELO PARA IMPRESSORA MATRICIAL / JATO DE TINTA / LASER / FORMULÁRIO CONTÍNUO
//
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
//         10        20        30        40        50        60        70        80        90
//                                   TERMO DE GARANTIA
// NOME:
// ENDEREÇO:
// VEÍCULO:
// MODELO:
// CHASSI:                           MOTOR:
// NOTA FISCAL:
//
//1 – Mais Motos Comércio Ltda, inscrita no CNPJ nº 19.284.418/0001-04, e Insc. Estadual
//002265019.00-86 assegura ao consumidor acima identificado uma garantia de 06 (seis) meses,
//sendo os primeiros 03 (três) meses sob responsabilidade do fabricante do veículo, como
//garantia legal, e os outros 03(três) meses oferecidos ao cliente como cortesia, sob
//responsabilidade da referida concessionária, sendo este último período válido para o motor
//e transmissão, sobre o objeto acima descrito, contada a partir da data de emissão deste
//certificado.
//
//2 – Esta garantia cobre somente os defeitos de fabricação e funcionamento das peças e
//componentes do veículo descrito, nas condições normais de uso – de acordo com as
//instruções do Manual de Operação que acompanha a mesma, e que é fornecido pelo fabricante,
//afirmando o consumidor seu recebimento, conhecimento e aceite de seus termos.
//
//3 – Essa garantia ficará automaticamente cancelada se a motocicleta vier a sofrer reparos
//por pessoas não autorizadas, receber maus tratos ou sofrer danos decorrentes de acidentes,
//quedas, utilização de combustível ou óleos lubrificantes não especificados e indicados
//pelo fabricante, ou de má qualidade, alteração das características originais de fábrica,
//bem como sobrecarga acima do especificado, ou qualquer ocorrência imprevisível, decorrentes
//de má utilização da mesma por parte do consumidor ou qualquer outro usuário.
//
//4 – O consumidor declara estar ciente de que é de sua inteira responsabilidade o conhecimento
//sobre a regulamentação e autorização municipal para circulação do veículo adquirido, conforme
//art. 24, XVII e art. 129, do Código de Trânsito Brasileiro.
//
//
//                          Local, dia de mês de ano.
//
//              _________________________________________________
//                          Mais Motos Comércio LTDA.
//
//
//
//    ------                               ------     _________________________________________
//   |						                               |   | Declaro, neste ato, que tomo ciência do |
//   |						                               |   | teor do referido termo, que me foi lido |
//   |                                           |   | e explicado de forma clara e objetiva,  |
//                                                   | cuja uma cópia me foi entregue,         |
//                                                   | concordando com o mesmo.                |
//                                                   |                                         |
//                                                   |        Local, dia de mês de ano.        |
//    											                         |                                         |
//   |                                           |   |   __________________________________    |
//   |                                           |   |               CONSUMIDOR                |
//   |                                           |   |_________________________________________|
//    ------                               ------
//                                                                                              }
//
//  vMesesLoja := Round(pMeses / 2);
//  vMesesFab := pMeses - vMesesLoja;
//
//  DMNotaFiscalEmitida.Print_A4.Abrir;
//
//  DMNotaFiscalEmitida.Print_A4.ImpF(4, 30, ' TERMO DE GARANTIA ', [Expandido]);
//
//  //IMPRESSÃO DOS DADOS DO CABEÇALHO.
//
//  {Dados do Cliente}
//  DMNotaFiscalEmitida.Print_A4.Imp(7, 3, 'NOME: '     + DMContrato.qryNOTA_FISCALCLI_RSOCIAL_NOME.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(8, 3, Copy('ENDEREÇO: ' + DMContrato.qryNOTA_FISCALCLI_ENDERECO.AsString, 01, 68));
//  DMNotaFiscalEmitida.Print_A4.Imp(8, 73, 'Nº: '      + DMContrato.qryNOTA_FISCALCLI_NUMERO.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(9, 3, Copy('BAIRRO: '   + DMContrato.qryNOTA_FISCALCLI_BAIRRO.AsString, 01, 23));
//  DMNotaFiscalEmitida.Print_A4.Imp(9, 30,Copy(' CIDADE: ' + DMContrato.qryNOTA_FISCALCID_NOME.AsString, 01, 33));
//  DMNotaFiscalEmitida.Print_A4.Imp(9, 64,Copy(' UF: ' + DMContrato.qryNOTA_FISCALEST_SIGLA.AsString, 01, 08));
//  DMNotaFiscalEmitida.Print_A4.Imp(9, 72, ' CEP: '     + DMContrato.qryNOTA_FISCALCLI_CEP.AsString);
//
//  {Dados do Veículo}
//  DMNotaFiscalEmitida.Print_A4.Imp(10, 3, 'VEICULO: '            + DMContrato.qryITEM_NFNFI_DESCRICAO.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(11, 3, 'MODELO: '             + DMContrato.qryITEM_NFNFIV_ANO_MODELO.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(12, 3, 'CHASSI: '             + DMContrato.qryITEM_NFNFIV_CHASSI.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(12, 30, 'MOTOR: '             + DMContrato.qryITEM_NFNFIV_NUMERO_MOTOR.AsString);
//  DMNotaFiscalEmitida.Print_A4.Imp(12, 73, 'ANO DE FABRICAÇÃO: ' + DMContrato.qryITEM_NFNFIV_ANO_FABRICACAO.AsString);
//
//  {Dados da Nota Fiscal do Veículo}
//  DMNotaFiscalEmitida.Print_A4.Imp(13, 3, 'REFERENTE À NOTA FISCAL DE NÚMERO: ' + DMContrato.qryNOTA_FISCALNF_NUMERO.AsString);
//
//  //IMPRESSÃO DO CORPO DO CONTRATO
//  {Impressão das Cláusulas do Termo de Garantia}
//  {Primeira Cláusula}
//  DMNotaFiscalEmitida.Print_A4.Imp(16, 3, '1 – ' + UClassGlobal.TGlobal.GetInstance.EmpRazao_social +', inscrita no CNPJ nº ' +
//                                   UClassGlobal.TGlobal.GetInstance.EmpCnpj + ', e Insc. Estadual');
//  DMNotaFiscalEmitida.Print_A4.Imp(17, 3, UClassGlobal.TGlobal.GetInstance.EmpIe +
//                                   ' assegura ao consumidor acima identificado uma garantia de ' + FormatFloat('00', pMeses) +' meses,');
//  DMNotaFiscalEmitida.Print_A4.Imp(18, 3, 'sendo os primeiros ' + FormatFloat('00', vMesesFab) +' meses sob responsabilidade do fabricante do veículo, como');
//  DMNotaFiscalEmitida.Print_A4.Imp(19, 3, 'garantia legal, e os outros ' + FormatFloat('00', vMesesLoja) +' meses oferecidos ao cliente como cortesia, sob');
//  DMNotaFiscalEmitida.Print_A4.Imp(20, 3, 'responsabilidade da referida concessionária, sendo este último período válido para o motor');
//  DMNotaFiscalEmitida.Print_A4.Imp(21, 3, 'e transmissão, sobre o objeto acima descrito, contada a partir da data de emissão deste');
//  DMNotaFiscalEmitida.Print_A4.Imp(22, 3, 'certificado.');
//
//  {Segunda Cláusula}
//  DMNotaFiscalEmitida.Print_A4.Imp(24, 3, '2 – Esta garantia cobre somente os defeitos de fabricação e funcionamento das peças e');
//  DMNotaFiscalEmitida.Print_A4.Imp(25, 3, 'componentes do veículo descrito, nas condições normais de uso – de acordo com as');
//  DMNotaFiscalEmitida.Print_A4.Imp(26, 3, 'instruções do Manual de Operação que acompanha a mesma, e que é fornecido pelo fabricante,');
//  DMNotaFiscalEmitida.Print_A4.Imp(27, 3, 'afirmando o consumidor seu recebimento, conhecimento e aceite de seus termos.');
//
//  {Terceira Cláusula}
//  DMNotaFiscalEmitida.Print_A4.Imp(29, 3, '3 – Essa garantia ficará automaticamente cancelada se a motocicleta vier a sofrer reparos');
//  DMNotaFiscalEmitida.Print_A4.Imp(30, 3, 'por pessoas não autorizadas, receber maus tratos ou sofrer danos decorrentes de acidentes,');
//  DMNotaFiscalEmitida.Print_A4.Imp(31, 3, 'quedas, utilização de combustível ou óleos lubrificantes não especificados e indicados');
//  DMNotaFiscalEmitida.Print_A4.Imp(32, 3, 'pelo fabricante, ou de má qualidade, alteração das características originais de fábrica,');
//  DMNotaFiscalEmitida.Print_A4.Imp(33, 3, 'bem como sobrecarga acima do especificado, ou qualquer ocorrência imprevisível, decorrentes');
//  DMNotaFiscalEmitida.Print_A4.Imp(34, 3, 'de má utilização da mesma por parte do consumidor ou qualquer outro usuário.');
//
//  {Quarta Cláusula}
//  DMNotaFiscalEmitida.Print_A4.Imp(36, 3, '4 – O consumidor declara estar ciente de que é de sua inteira responsabilidade o conhecimento');
//  DMNotaFiscalEmitida.Print_A4.Imp(37, 3, 'sobre a regulamentação e autorização municipal para circulação do veículo adquirido, conforme');
//  DMNotaFiscalEmitida.Print_A4.Imp(38, 3, 'art. 24, XVII e art. 129, do Código de Trânsito Brasileiro.');
//
//  {Local e Data}
//  Local_Data := UClassGlobal.TGlobal.GetInstance.CidNome + ', ' + UClassGlobal.tglobal.GetInstance.RetornaDataExtenso(getNow);
//  DMNotaFiscalEmitida.Print_A4.Imp(42, (48 - Trunc(Length(Local_Data) / 2)), Local_Data);
//
//  //DMNotaFiscalEmitida.Print_A4.Imp(45, 24, '_________________________________________________');
//  DMNotaFiscalEmitida.Print_A4.LinhaH(45, 24, 73, 0, False);
//  DMNotaFiscalEmitida.Print_A4.Imp(46, 38, UClassGlobal.TGlobal.GetInstance.EmpRazao_social);
//
//  //QUADROS DE CARIMBO E ASSINATURA DO CLIENTE.
//  {Desenhando quadro do carimbo}
//  DMNotaFiscalEmitida.Print_A4.impBox(50, 4, 'a---');//Esquerda superior
//  DMNotaFiscalEmitida.Print_A4.impBox(51, 4, 'i');
//  DMNotaFiscalEmitida.Print_A4.impBox(50, 46, '---b');//Direita superior
//  DMNotaFiscalEmitida.Print_A4.impBox(51, 49, 'i');
//  DMNotaFiscalEmitida.Print_A4.impBox(62, 4, 'd---');//Esquerda inferior
//  DMNotaFiscalEmitida.Print_A4.impBox(61, 4, 'i');
//  DMNotaFiscalEmitida.Print_A4.impBox(62, 46, '---c');//Direita inferior
//  DMNotaFiscalEmitida.Print_A4.impBox(61, 49, 'i');
//
//  {Desenhando quadro de parecer do cliente}
//  DMNotaFiscalEmitida.Print_A4.Box(50, 51, 62, 94, False);
//
//  {Escrevendo dentro do quadro do parecer do cliente}
//  DMNotaFiscalEmitida.Print_A4.ImpF(51, 52, 'Declaro, neste ato, que tomo ciência do teor do referido', [comp17]);
//  DMNotaFiscalEmitida.Print_A4.ImpF(52, 52, 'termo, que me foi lido e explicado de forma clara e ', [comp17]);
//  DMNotaFiscalEmitida.Print_A4.ImpF(53, 52, 'objetiva, cuja uma cópia me foi entregue, concordando', [comp17]);
//  DMNotaFiscalEmitida.Print_A4.ImpF(54, 52, 'plenamente com o mesmo.', [comp17]);
//  DMNotaFiscalEmitida.Print_A4.ImpF(56, (76 - Trunc(Length(Local_Data) / 2)), Local_Data, [comp17]);
//  DMNotaFiscalEmitida.Print_A4.LinhaH(60, 59, 88, 0, False);
//  DMNotaFiscalEmitida.Print_A4.Imp(61, 69, 'CONSUMIDOR');
//
//  {Cidade no rodapé}
//  Rodape := UClassGlobal.TGlobal.GetInstance.CidNome + ' - ' + UClassGlobal.TGlobal.GetInstance.EstSigla;
//  DMNotaFiscalEmitida.Print_A4.ImpF(66, (48 - Trunc(Length(Rodape) / 2)), Rodape, [expandido]);
//
//  {Finaliza Relatório}
//  DMNotaFiscalEmitida.Print_A4.Fechar;
//end;


end.
