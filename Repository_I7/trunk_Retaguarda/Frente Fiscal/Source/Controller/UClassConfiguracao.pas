unit UClassConfiguracao;

interface

uses db, FireDAC.Comp.Client, System.SysUtils, System.IniFiles
     ,System.Classes, Forms;

Type
  TConfiguracaoECF = Class
  Protected

  FECF_ID                          : integer;
  FECFModelo                       : integer;
  FECFPorta                        : string;
  FECFTimeOut                      : integer;
  FECFIntervaloAposComando         : integer;
  FECFTentarNovamente              : string;
  FECFBloqueiaMouseTeclado         : string;
  FECFExibeMsgAguarde              : string;
  FECFArredondaPorQtd              : string;
  FECFGavetaSinalInvertido         : string;
  FECFDescricaoGrande              : string;
  FECFMensagemAguarde              : string;
  FECFSerialParams                 : integer;
  FECFOperador                     : string;
  FECFConsumidorFinal              : Integer;

  FECFMensagemRodape               : string;
  FECFQtdeMax                      : Integer;
  FECFQtdeMaxFracao                : Currency;
  FECFVenderEstoqueNegativo        : string;
  FECFImprimirDebitoCliente        : string;
  FECFPedirVendedor                : string;
  FECFPedirLiberacao               : string;
  FECFPermitirLancarCheque         : string;
  FECFPedirLibercaoParcelasPrazo   : string;
  FECFComprovanteUmParaMuitos      : string;
  FECFQtdeViasComprovante          : Integer;
  FECFAbrirConsultaComDados        : string;
  FECFQualEstoqueBaixar            : string;
  FECFDescricao2Linhas             : string;
  FECFArredendarQtdeBalanca        : string;
  FECFControlaCartaoCredito        : string;
  FECFTempo_Comanda_Consumindo     : Integer;
  FECFTempo_Comanda_Perdida        : Integer;
  FECFCaminho_Imagem               : string;

  FECFTemTEF                       :string;
  FECFTEF_Codigo_Loja              :string;
  FECFTEF_Endereco_IP              :string;
  FECFTEF_Numero_Terminal          :string;
  FECFTEF_Maximo_Cartoes           :Integer;
  FECFTEF_Porta_PinPad             :Integer;
  FECFTEF_Visor_Linha_1            :string;
  FECFTEF_Visor_Linha_2            :string;

  FRFDGerarRFD                     : string;
  FRFDSH_COO                       : string;
  FRFDSH_RazaoSocial               : string;
  FRFDSH_CNPJ                      : string;
  FRFDSH_IE                        : string;
  FRFDSH_IM                        : string;
  FRFDSH_Aplicativo                : string;
  FRFDSH_NumeroAplicativo          : string;
  FRFDSH_VersaoAplicativo          : string;
  FRFDSH_Linha1                    : string;
  FRFDSH_Linha2                    : string;

  FACBRAACRazao_social             : string;
  FACBRAACCNPJ                     : string;
  FACBRAACIE                       : string;
  FACBRAACIM                       : string;
  FACBRAACEndereco                 : string;
  FACBRAACCidade                   : string;
  FACBRAACCep                      : string;
  FACBRAACTelefone                 : string;
  FACBRAACEmail                    : string;
  FACBRAACUF                       : string;
  FACBRAACContato                  : string;
  FACBRAACNumeroLaudo              : string;
  FACBRAACVersaoER                 : string;
  FACBRAACNomeAplicacao            : string;
  FACBRAACVersao                   : string;
  FACBRAACNomeEXE                  : string;
  FACBRAACMD5EXE                   : string;
  FACBRAACLinguagem                : string;
  FACBRAACBanco_Dados              : string;
  FACBRAACSistema                  : string;
  FACBRAACNomeArqAuxiliar          : string;
  FACBRAACRealizaPreVenda          : string;
  FACBRAACRealizaDAVECF            : string;
  FACBRAACRealizaDAVNaoFiscal      : string;
  FACBRAACRealizaDAVOS             : string;
  FACBRAACDAVConfAnexoII           : string;
  FACBRAACRealizaLancamentoMesa    : string;
  FACBRAACIndiceTecnicoProd        : string;
  FACBRAACBarSimilarECFRestaurante : string;
  FACBRAACBarSimilarECFComum       : string;
  FACBRAACBarSimilarBalanca        : string;
  FACBRAACUsaImpressoraNaoFiscal   : string;
  FACBRAACDAVDiscrFormula          : string;
  FACBRAACRecompoeGT               : string;
  FACBRAACCupomMania               : string;
  FACBRAACMinasLegal               : string;

  FBALMonitorar                    : string;
  FBALModelo                       : Integer;
  FBALPorta                        : string;
  FBALVelocidade                   : integer;
  FBALData                         : integer;
  FBALParity                       : Integer;
  FBALStop                         : Integer;
  FBALHandshake                    : Integer;
  FBALTimeOut                      : Integer;
  FBALVerificador                  : Integer;
  FBALInicioCodigo                 : Integer;
  FBALTamanhoCodigo                : Integer;
  FBALBuscaPeso                    : string;

  FECFRestaurante                  : string;
  FECFTempo_Atualizacao_Mesa       : Integer;
  FECFIndice_Conf_Mesas            : Integer;
  FECFIndice_Mesas_Abertas         : Integer;

  FECFNomeAplicacao                : string;
  FECFPrecoPadrao                  : string;

  FECFHotel                        : string;
  FECFHotelGrupo                   : Integer;

  FECFPermitirDescontoPromocao     : string;

  Published
    property ECF_ID                          : integer  read FECF_ID                          write FECF_ID;
    property ECFModelo                       : integer  read FECFModelo                       write FECFModelo;
    property ECFPorta                        : string   read FECFPorta                        write FECFPorta;
    property ECFTimeOut                      : integer  read FECFTimeOut                      write FECFTimeOut;
    property ECFIntervaloAposComando         : integer  read FECFIntervaloAposComando         write FECFIntervaloAposComando;
    property ECFTentarNovamente              : string   read FECFTentarNovamente              write FECFTentarNovamente;
    property ECFBloqueiaMouseTeclado         : string   read FECFBloqueiaMouseTeclado         write FECFBloqueiaMouseTeclado;
    property ECFExibeMsgAguarde              : string   read FECFExibeMsgAguarde              write FECFExibeMsgAguarde;
    property ECFArredondaPorQtd              : string   read FECFArredondaPorQtd              write FECFArredondaPorQtd;
    property ECFGavetaSinalInvertido         : string   read FECFGavetaSinalInvertido         write FECFGavetaSinalInvertido;
    property ECFDescricaoGrande              : string   read FECFDescricaoGrande              write FECFDescricaoGrande;
    property ECFMensagemAguarde              : string   read FECFMensagemAguarde              write FECFMensagemAguarde;
    property ECFSerialParams                 : Integer  read FECFSerialParams                 write FECFSerialParams;
    property ECFOperador                     : string   read FECFOperador                     write FECFOperador;
    property ECFConsumidorFinal              : Integer  read FECFConsumidorFinal              write FECFConsumidorFinal;

    property ECFMensagemRodape               : string   read FECFMensagemRodape               write FECFMensagemRodape;
    property ECFQtdeMax                      : Integer  read FECFQtdeMax                      write FECFQtdeMax;
    property ECFQtdeMaxFracao                : Currency read FECFQtdeMaxFracao                write FECFQtdeMaxFracao;
    property ECFVenderEstoqueNegativo        : string   read FECFVenderEstoqueNegativo        write FECFVenderEstoqueNegativo;
    property ECFImprimirDebitoCliente        : string   read FECFImprimirDebitoCliente        write FECFImprimirDebitoCliente;
    property ECFPedirVendedor                : string   read FECFPedirVendedor                write FECFPedirVendedor;
    property ECFPedirLiberacao               : string   read FECFPedirLiberacao               write FECFPedirLiberacao;
    property ECFPermitirLancarCheque         : string   read FECFPermitirLancarCheque         write FECFPermitirLancarCheque;
    property ECFPedirLibercaoParcelasPrazo   : string   read FECFPedirLibercaoParcelasPrazo   write FECFPedirLibercaoParcelasPrazo;
    property ECFComprovanteUmParaMuitos      : string   read FECFComprovanteUmParaMuitos      write FECFComprovanteUmParaMuitos;
    property ECFQtdeViasComprovante          : Integer  read FECFQtdeViasComprovante          write FECFQtdeViasComprovante;
    property ECFAbrirConsultaComDados        : string   read FECFAbrirConsultaComDados        write FECFAbrirConsultaComDados;
    property ECFQualEstoqueBaixar            : string   read FECFQualEstoqueBaixar            write FECFQualEstoqueBaixar;
    property ECFDescricao2Linhas             : string   read FECFDescricao2Linhas             write FECFDescricao2Linhas;
    property ECFArredendarQtdeBalanca        : string   read FECFArredendarQtdeBalanca        write FECFArredendarQtdeBalanca;
    property ECFControlaCartaoCredito        : string   read FECFControlaCartaoCredito        write FECFControlaCartaoCredito;
    property ECFTempo_Comanda_Consumindo     : integer  read FECFTempo_Comanda_Consumindo     write FECFTempo_Comanda_Consumindo;
    property ECFTempo_Comanda_Perdida        : integer  read FECFTempo_Comanda_Perdida        write FECFTempo_Comanda_Perdida;
    property ECFCaminho_Imagem               : string   read FECFCaminho_Imagem               write FECFCaminho_Imagem;

    property ECFTemTEF                       : string   read FECFTemTEF                       write FECFTemTEF;
    property ECFTEF_Codigo_Loja              : string   read FECFTEF_Codigo_Loja              write FECFTEF_Codigo_Loja;
    property ECFTEF_Endereco_IP              : string   read FECFTEF_Endereco_IP              write FECFTEF_Endereco_IP;
    property ECFTEF_Numero_Terminal          : string   read FECFTEF_Numero_Terminal          write FECFTEF_Numero_Terminal;
    property ECFTEF_Maximo_Cartoes           : integer  read FECFTEF_Maximo_Cartoes           write FECFTEF_Maximo_Cartoes;
    property ECFTEF_Porta_PinPad             : integer  read FECFTEF_Porta_PinPad             write FECFTEF_Porta_PinPad;
    property ECFTEF_Visor_Linha_1            : string   read FECFTEF_Visor_Linha_1            write FECFTEF_Visor_Linha_1;
    property ECFTEF_Visor_Linha_2            : string   read FECFTEF_Visor_Linha_2            write FECFTEF_Visor_Linha_2;

    property RFDGerarRFD                     : string   read FRFDGerarRFD                     write FRFDGerarRFD;
    property RFDSH_COO                       : string   read FRFDSH_COO                       write FRFDSH_COO;
    property RFDSH_RazaoSocial               : string   read FRFDSH_RazaoSocial               write FRFDSH_RazaoSocial;
    property RFDSH_CNPJ                      : string   read FRFDSH_CNPJ                      write FRFDSH_CNPJ;
    property RFDSH_IE                        : string   read FRFDSH_IE                        write FRFDSH_IE;
    property RFDSH_IM                        : string   read FRFDSH_IM                        write FRFDSH_IM;
    property RFDSH_Aplicativo                : string   read FRFDSH_Aplicativo                write FRFDSH_Aplicativo;
    property RFDSH_NumeroAplicativo          : string   read FRFDSH_NumeroAplicativo          write FRFDSH_NumeroAplicativo;
    property RFDSH_VersaoAplicativo          : string   read FRFDSH_VersaoAplicativo          write FRFDSH_VersaoAplicativo;
    property RFDSH_Linha1                    : string   read FRFDSH_Linha1                    write FRFDSH_Linha1;
    property RFDSH_Linha2                    : string   read FRFDSH_Linha2                    write FRFDSH_Linha2;

    property ACBRAACRazao_social             : string   read FACBRAACRazao_social             write FACBRAACRazao_social;
    property ACBRAACCNPJ                     : string   read FACBRAACCNPJ                     write FACBRAACCNPJ;
    property ACBRAACIE                       : string   read FACBRAACIE                       write FACBRAACIE;
    property ACBRAACIM                       : string   read FACBRAACIM                       write FACBRAACIM;
    property ACBRAACEndereco                 : string   read FACBRAACEndereco                 write FACBRAACEndereco;
    property ACBRAACCidade                   : string   read FACBRAACCidade                   write FACBRAACCidade;
    property ACBRAACCep                      : string   read FACBRAACCep                      write FACBRAACCep;
    property ACBRAACTelefone                 : string   read FACBRAACTelefone                 write FACBRAACTelefone;
    property ACBRAACEmail                    : string   read FACBRAACEmail                    write FACBRAACEmail;
    property ACBRAACUF                       : string   read FACBRAACUF                       write FACBRAACUF;
    property ACBRAACContato                  : string   read FACBRAACNumeroLaudo              write FACBRAACNumeroLaudo;
    property ACBRAACNumeroLaudo              : string   read FACBRAACNumeroLaudo              write FACBRAACNumeroLaudo;
    property ACBRAACVersaoER                 : string   read FACBRAACVersaoER                 write FACBRAACVersaoER;
    property ACBRAACNomeAplicacao            : string   read FACBRAACNomeAplicacao            write FACBRAACNomeAplicacao;
    property ACBRAACVersao                   : string   read FACBRAACVersao                   write FACBRAACVersao;
    property ACBRAACNomeEXE                  : string   read FACBRAACNomeEXE                  write FACBRAACNomeEXE;
    property ACBRAACMD5EXE                   : string   read FACBRAACMD5EXE                   write FACBRAACMD5EXE;
    property ACBRAACLinguagem                : string   read FACBRAACLinguagem                write FACBRAACLinguagem;
    property ACBRAACBanco_Dados              : string   read FACBRAACBanco_Dados              write FACBRAACBanco_Dados;
    property ACBRAACSistema                  : string   read FACBRAACSistema                  write FACBRAACSistema;
    property ACBRAACNomeArqAuxiliar          : string   read FACBRAACNomeArqAuxiliar          write FACBRAACNomeArqAuxiliar;
    property ACBRAACRealizaPreVenda          : string   read FACBRAACRealizaPreVenda          write FACBRAACRealizaPreVenda;
    property ACBRAACRealizaDAVECF            : string   read FACBRAACRealizaDAVECF            write FACBRAACRealizaDAVECF;
    property ACBRAACRealizaDAVNaoFiscal      : string   read FACBRAACRealizaDAVNaoFiscal      write FACBRAACRealizaDAVNaoFiscal;
    property ACBRAACRealizaDAVOS             : string   read FACBRAACRealizaDAVOS             write FACBRAACRealizaDAVOS;
    property ACBRAACDAVConfAnexoII           : string   read FACBRAACDAVConfAnexoII           write FACBRAACDAVConfAnexoII;
    property ACBRAACRealizaLancamentoMesa    : string   read FACBRAACRealizaLancamentoMesa    write FACBRAACRealizaLancamentoMesa;
    property ACBRAACIndiceTecnicoProd        : string   read FACBRAACIndiceTecnicoProd        write FACBRAACIndiceTecnicoProd ;
    property ACBRAACBarSimilarECFRestaurante : string   read FACBRAACBarSimilarECFRestaurante write FACBRAACBarSimilarECFRestaurante;
    property ACBRAACBarSimilarECFComum       : string   read FACBRAACBarSimilarECFComum       write FACBRAACBarSimilarECFComum;
    property ACBRAACBarSimilarBalanca        : string   read FACBRAACBarSimilarBalanca        write FACBRAACBarSimilarBalanca;
    property ACBRAACUsaImpressoraNaoFiscal   : string   read FACBRAACUsaImpressoraNaoFiscal   write FACBRAACUsaImpressoraNaoFiscal;
    property ACBRAACDAVDiscrFormula          : string   read FACBRAACDAVDiscrFormula          write FACBRAACDAVDiscrFormula;
    property ACBRAACRecompoeGT               : string   read FACBRAACRecompoeGT               write FACBRAACRecompoeGT;
    property ACBRAACCupomMania               : string   read FACBRAACCupomMania               write FACBRAACCupomMania;
    property ACBRAACMinasLegal               : string   read FACBRAACMinasLegal               write FACBRAACMinasLegal;

    property BALMonitorar                    : string   read FBALMonitorar                     write FBALMonitorar;
    property BALModelo                       : Integer  read FBALModelo                        write FBALModelo;
    property BALPorta                        : string   read FBALPorta                         write FBALPorta;
    property BALVelocidade                   : integer  read FBALVelocidade                    write FBALVelocidade;
    property BALData                         : integer  read FBALData                          write FBALData;
    property BALParity                       : Integer  read FBALParity                        write FBALParity;
    property BALStop                         : Integer  read FBALStop                          write FBALStop;
    property BALHandshake                    : Integer  read FBALHandshake                     write FBALHandshake;
    property BALTimeOut                      : Integer  read FBALTimeOut                       write FBALTimeOut;
    property BALVerificador                  : Integer  read FBALVerificador                   write FBALVerificador;
    property BALInicioCodigo                 : Integer  read FBALInicioCodigo                  write FBALInicioCodigo;
    property BALTamanhoCodigo                : Integer  read FBALTamanhoCodigo                 write FBALTamanhoCodigo;
    property BALBuscaPeso                    : string   read FBALBuscaPeso                     write FBALBuscaPeso;

    property ECFRestaurante                  : string   read FECFRestaurante                   write FECFRestaurante;
    property ECFTempo_Atualizacao_Mesa       : Integer  read FECFTempo_Atualizacao_Mesa        write FECFTempo_Atualizacao_Mesa;
    property ECFIndice_Conf_Mesas            : Integer  read FECFIndice_Conf_Mesas             write FECFIndice_Conf_Mesas;
    property ECFIndice_Mesas_Abertas         : Integer  read FECFIndice_Mesas_Abertas          write FECFIndice_Mesas_Abertas;

    property ECFNomeAplicacao                : string   read FECFNomeAplicacao                 write FECFNomeAplicacao;
    property ECFPrecoPadrao                  : string   read FECFPrecoPadrao                   write FECFPrecoPadrao;

    property ECFHotel                        : string   read FECFHotel                         write FECFHotel;
    property ECFHotelGrupo                   : integer  read FECFHotelGrupo                    write FECFHotelGrupo;

    property ECFPermitirDescontoPromocao     : string   read FECFPermitirDescontoPromocao      write FECFPermitirDescontoPromocao;

    class var FInstance: TConfiguracaoECF;
    class function GetInstance: TConfiguracaoECF;
    procedure CarregarConfiguracao(pCaminho: string);
  End;

implementation

class function TConfiguracaoECF.GetInstance: TConfiguracaoECF;
begin
  if not Assigned(FInstance) then
    Finstance := TConfiguracaoECF.Create;
  Result := Finstance;
end;

procedure TConfiguracaoECF.CarregarConfiguracao(pCaminho: string);
var
  ArquivoINI: TIniFile;
  CaminhoINI: string;
begin
  ArquivoINI := TIniFile.Create(pCaminho);
  try
    ECF_ID                          := ArquivoINI.ReadInteger ('ECF', 'Ecf_ID'                          , ECF_ID);
    ECFModelo                       := ArquivoINI.ReadInteger ('ECF', 'Modelo'                          , ECFModelo);
    ECFPorta                        := ArquivoINI.ReadString  ('ECF', 'Porta'                           , ECFPorta);
    ECFTimeOut                      := ArquivoINI.ReadInteger ('ECF', 'TimeOut'                         , ECFTimeOut);
    ECFIntervaloAposComando         := ArquivoINI.ReadInteger ('ECF', 'IntervaloAposComando'            , ECFIntervaloAposComando);
    ECFTentarNovamente              := ArquivoINI.ReadString  ('ECF', 'TentarNovamente'                 , ECFTentarNovamente);
    ECFBloqueiaMouseTeclado         := ArquivoINI.ReadString  ('ECF', 'BloqueiaMouseTeclado'            , ECFBloqueiaMouseTeclado);
    ECFExibeMsgAguarde              := ArquivoINI.ReadString  ('ECF', 'ExibeMsgAguarde'                 , ECFExibeMsgAguarde);
    ECFArredondaPorQtd              := ArquivoINI.ReadString  ('ECF', 'ArredondaPorQtd'                 , ECFArredondaPorQtd);
    ECFGavetaSinalInvertido         := ArquivoINI.ReadString  ('ECF', 'GavetaSinalInvertido'            , ECFGavetaSinalInvertido);
    ECFDescricaoGrande              := ArquivoINI.ReadString  ('ECF', 'DescricaoGrande'                 , ECFArredondaPorQtd);
    ECFMensagemAguarde              := ArquivoINI.ReadString  ('ECF', 'MensagemAguarde'                 , ECFMensagemAguarde);
    ECFSerialParams                 := ArquivoINI.ReadInteger ('ECF', 'SerialParams'                    , ECFSerialParams);
    ECFOperador                     := ArquivoINI.ReadString  ('ECF', 'Operador'                        , ECFOperador);
    ECFConsumidorFinal              := ArquivoINI.ReadInteger ('ECF', 'ConsumidorFinal'                 , ECFConsumidorFinal);

    ECFMensagemRodape               := ArquivoINI.ReadString  ('ECF', 'MensagemRodape'                  , ECFMensagemRodape);
    ECFQtdeMax                      := ArquivoINI.ReadInteger ('ECF', 'Qtde_Max_Normal'                 , ECFQtdeMax);
    ECFQtdeMaxFracao                := ArquivoINI.ReadFloat   ('ECF', 'Qtde_Max_Fracao'                 , ECFQtdeMaxFracao);
    ECFVenderEstoqueNegativo        := ArquivoINI.ReadString  ('ECF', 'Vender_Item_Negativo'            , ECFVenderEstoqueNegativo);
    ECFImprimirDebitoCliente        := ArquivoINI.ReadString  ('ECF', 'Imprimir_Debito_Cliente'         , ECFImprimirDebitoCliente);
    ECFPedirVendedor                := ArquivoINI.ReadString  ('ECF', 'Pedir_Vendedor'                  , ECFPedirVendedor);
    ECFPedirLiberacao               := ArquivoINI.ReadString  ('ECF', 'Pedir_Senha_Liberacao'           , ECFPedirLiberacao);
    ECFPermitirLancarCheque         := ArquivoINI.ReadString  ('ECF', 'Permitir_Lançar_Cheque'          , ECFPermitirLancarCheque);
    ECFPedirLibercaoParcelasPrazo   := ArquivoINI.ReadString  ('ECF', 'Pedir_Liberacao_Parcelas_Prazo'  , ECFPedirLibercaoParcelasPrazo);
    ECFComprovanteUmParaMuitos      := ArquivoINI.ReadString  ('ECF', 'Comprovante_Varias_Promissorias' , ECFComprovanteUmParaMuitos);
    ECFComprovanteUmParaMuitos      := ArquivoINI.ReadString  ('ECF', 'Comprovante_Varias_Promissorias' , ECFComprovanteUmParaMuitos);
    ECFQtdeViasComprovante          := ArquivoINI.ReadInteger ('ECF', 'Comprovante_Qtde_Vias'           , ECFQtdeViasComprovante);
    ECFAbrirConsultaComDados        := ArquivoINI.ReadString  ('ECF', 'Abrir_Consulta_Com_Dados'        , ECFAbrirConsultaComDados);
    ECFQualEstoqueBaixar            := ArquivoINI.ReadString  ('ECF', 'Qual_Estoque_Baixar'             , ECFQualEstoqueBaixar);
    ECFRestaurante                  := ArquivoINI.ReadString  ('ECF', 'Restaurante'                     , ECFRestaurante);
    ECFTempo_Atualizacao_Mesa       := ArquivoINI.ReadInteger ('ECF', 'Tempo_Atualizacao_Mesa'          , ECFTempo_Atualizacao_Mesa);
    ECFDescricao2Linhas             := ArquivoINI.ReadString  ('ECF', 'Imprimir_Descricao_2_Linhas'     , ECFDescricao2Linhas);
    ECFArredendarQtdeBalanca        := ArquivoINI.ReadString  ('ECF', 'Arredondar_Qtde_Balanca'         , ECFArredendarQtdeBalanca);
    ECFControlaCartaoCredito        := ArquivoINI.ReadString  ('ECF', 'Controlar_Cartao_Credito'        , ECFControlaCartaoCredito);
    ECFIndice_Conf_Mesas            := ArquivoINI.ReadInteger ('ECF', 'Indice_Conf_Mesas'               , ECFIndice_Conf_Mesas);
    ECFIndice_Mesas_Abertas         := ArquivoINI.ReadInteger ('ECF', 'Indice_Mesas_Abertas'            , ECFIndice_Mesas_Abertas);
    ECFTempo_Comanda_Consumindo     := ArquivoINI.ReadInteger ('ECF', 'Tempo_Comanda_Consumindo'        , ECFTempo_Comanda_Consumindo);
    ECFTempo_Comanda_Perdida        := ArquivoINI.ReadInteger ('ECF', 'Tempo_Comanda_Perdida'           , ECFTempo_Comanda_Perdida);
    ECFCaminho_Imagem               := ArquivoINI.ReadString  ('ECF', 'Caminho_Imagens'                 , ECFCaminho_Imagem);

    ECFPermitirDescontoPromocao     := ArquivoINI.ReadString  ('ECF', 'Permitir_Desconto_Promocao'      , ECFPermitirDescontoPromocao);
    ECFPrecoPadrao                  := ArquivoINI.ReadString  ('ECF', 'Preco_Padrao'                    , ECFPrecoPadrao);


    ECFTemTEF                       := ArquivoINI.ReadString  ('TEF', 'Tem_TEF' , ECFTemTEF);
    ECFTEF_Codigo_Loja              := ArquivoINI.ReadString  ('TEF', 'Codigo_Loja' , ECFTEF_Codigo_Loja);
    ECFTEF_Endereco_IP              := ArquivoINI.ReadString  ('TEF', 'Endereco_IP' , ECFTEF_Endereco_IP);
    ECFTEF_Numero_Terminal          := ArquivoINI.ReadString  ('TEF', 'Numero_Terminal' , ECFTEF_Numero_Terminal);
    ECFTEF_Maximo_Cartoes           := ArquivoINI.ReadInteger ('TEF', 'Maximo_Cartoes' , ECFTEF_Maximo_Cartoes);
    ECFTEF_Porta_PinPad             := ArquivoINI.ReadInteger ('TEF', 'Porta_PinPad' , ECFTEF_Porta_PinPad);
    ECFTEF_Visor_Linha_1            := ArquivoINI.ReadString  ('TEF', 'Visor_Linha_1' , ECFTEF_Visor_Linha_1);
    ECFTEF_Visor_Linha_2            := ArquivoINI.ReadString  ('TEF', 'Visor_Linha_2' , ECFTEF_Visor_Linha_2);

    RFDGerarRFD                     := ArquivoINI.ReadString  ('RFD', 'GerarRFD'                        , RFDGerarRFD);
    RFDSH_COO                       := ArquivoINI.ReadString  ('RFD', 'SH_COO'                          , RFDSH_COO);
    RFDSH_RazaoSocial               := ArquivoINI.ReadString  ('RFD', 'SH_RazaoSocial'                  , RFDSH_RazaoSocial);
    RFDSH_CNPJ                      := ArquivoINI.ReadString  ('RFD', 'SH_CNPJ'                         , RFDSH_CNPJ);
    RFDSH_IE                        := ArquivoINI.ReadString  ('RFD', 'SH_IE'                           , RFDSH_IE);
    RFDSH_IM                        := ArquivoINI.ReadString  ('RFD', 'SH_IM'                           , RFDSH_IM);
    RFDSH_Aplicativo                := ArquivoINI.ReadString  ('RFD', 'SH_Aplicativo'                   , RFDSH_Aplicativo);
    RFDSH_NumeroAplicativo          := ArquivoINI.ReadString  ('RFD', 'SH_NumeroAplicativo'             , RFDSH_NumeroAplicativo);
    RFDSH_VersaoAplicativo          := ArquivoINI.ReadString  ('RFD', 'SH_VersaoAplicativo'             , RFDSH_VersaoAplicativo);
    RFDSH_Linha1                    := ArquivoINI.ReadString  ('RFD', 'SH_Linha1'                       , RFDSH_Linha1);
    RFDSH_Linha2                    := ArquivoINI.ReadString  ('RFD', 'SH_Linha2'                       , RFDSH_Linha2);

    ACBRAACRazao_social             := ArquivoINI.ReadString  ('ACBRAAC', 'Razao_social'                , ACBRAACRazao_social);
    ACBRAACCNPJ                     := ArquivoINI.ReadString  ('ACBRAAC', 'CNPJ'                        , ACBRAACCNPJ);
    ACBRAACIE                       := ArquivoINI.ReadString  ('ACBRAAC', 'IE'                          , ACBRAACIE);
    ACBRAACIM                       := ArquivoINI.ReadString  ('ACBRAAC', 'IM'                          , ACBRAACIM);
    ACBRAACEndereco                 := ArquivoINI.ReadString  ('ACBRAAC', 'Endereco'                    , ACBRAACEndereco);
    ACBRAACCidade                   := ArquivoINI.ReadString  ('ACBRAAC', 'Cidade'                      , ACBRAACCidade);
    ACBRAACCep                      := ArquivoINI.ReadString  ('ACBRAAC', 'Cep'                         , ACBRAACCep);
    ACBRAACTelefone                 := ArquivoINI.ReadString  ('ACBRAAC', 'Telefone'                    , ACBRAACTelefone);
    ACBRAACEmail                    := ArquivoINI.ReadString  ('ACBRAAC', 'Email'                       , ACBRAACEmail);
    ACBRAACUF                       := ArquivoINI.ReadString  ('ACBRAAC', 'UF'                          , ACBRAACUF);
    ACBRAACContato                  := ArquivoINI.ReadString  ('ACBRAAC', 'Contato'                     , ACBRAACContato);
    ACBRAACNumeroLaudo              := ArquivoINI.ReadString  ('ACBRAAC', 'NumeroLaudo'                 , ACBRAACNumeroLaudo);
    ACBRAACVersaoER                 := ArquivoINI.ReadString  ('ACBRAAC', 'VersaoER'                    , ACBRAACVersaoER);
    ACBRAACNomeAplicacao            := ArquivoINI.ReadString  ('ACBRAAC', 'NomeAplicacao'               , ACBRAACNomeAplicacao);
    ACBRAACVersao                   := ArquivoINI.ReadString  ('ACBRAAC', 'Versao'                      , ACBRAACVersao);
    ACBRAACNomeEXE                  := ArquivoINI.ReadString  ('ACBRAAC', 'NomeEXE'                     , ACBRAACNomeEXE);
    ACBRAACMD5EXE                   := ArquivoINI.ReadString  ('ACBRAAC', 'MD5EXE'                      , ACBRAACMD5EXE);
    ACBRAACLinguagem                := ArquivoINI.ReadString  ('ACBRAAC', 'Linguagem'                   , ACBRAACLinguagem);
    ACBRAACBanco_Dados              := ArquivoINI.ReadString  ('ACBRAAC', 'Banco_Dados'                 , ACBRAACBanco_Dados);
    ACBRAACSistema                  := ArquivoINI.ReadString  ('ACBRAAC', 'Sistema'                     , ACBRAACSistema);
    ACBRAACNomeArqAuxiliar          := ArquivoINI.ReadString  ('ACBRAAC', 'NomeArqAuxiliar'             , ACBRAACNomeArqAuxiliar);
    ACBRAACRealizaPreVenda          := ArquivoINI.ReadString  ('ACBRAAC', 'RealizaPreVenda'             , ACBRAACRealizaPreVenda);
    ACBRAACRealizaDAVECF            := ArquivoINI.ReadString  ('ACBRAAC', 'RealizaDAVECF'               , ACBRAACRealizaDAVECF);
    ACBRAACRealizaDAVNaoFiscal      := ArquivoINI.ReadString  ('ACBRAAC', 'RealizaDAVNaoFiscal'         , ACBRAACRealizaDAVNaoFiscal);
    ACBRAACRealizaDAVOS             := ArquivoINI.ReadString  ('ACBRAAC', 'RealizaDAVOS'                , ACBRAACRealizaDAVOS);
    ACBRAACDAVConfAnexoII           := ArquivoINI.ReadString  ('ACBRAAC', 'DAVConfAnexoII'              , ACBRAACDAVConfAnexoII);
    ACBRAACRealizaLancamentoMesa    := ArquivoINI.ReadString  ('ACBRAAC', 'RealizaLancamentoMesa'       , ACBRAACRealizaLancamentoMesa);
    ACBRAACIndiceTecnicoProd        := ArquivoINI.ReadString  ('ACBRAAC', 'IndiceTecnicoProd'           , ACBRAACIndiceTecnicoProd);
    ACBRAACBarSimilarECFRestaurante := ArquivoINI.ReadString  ('ACBRAAC', 'BarSimilarECFRestaurante'    , ACBRAACBarSimilarECFRestaurante);
    ACBRAACBarSimilarECFComum       := ArquivoINI.ReadString  ('ACBRAAC', 'BarSimilarECFComum'          , ACBRAACBarSimilarECFComum);
    ACBRAACBarSimilarBalanca        := ArquivoINI.ReadString  ('ACBRAAC', 'BarSimilarBalanca'           , ACBRAACBarSimilarBalanca);
    ACBRAACUsaImpressoraNaoFiscal   := ArquivoINI.ReadString  ('ACBRAAC', 'UsaImpressoraNaoFiscalV'     , ACBRAACUsaImpressoraNaoFiscal);
    ACBRAACDAVDiscrFormula          := ArquivoINI.ReadString  ('ACBRAAC', 'DAVDiscrFormula'             , ACBRAACDAVDiscrFormula);
    ACBRAACRecompoeGT               := ArquivoINI.ReadString  ('ACBRAAC', 'RecompoeGT'                  , ACBRAACRecompoeGT);
    ACBRAACCupomMania               := ArquivoINI.ReadString  ('ACBRAAC', 'CupomMania'                  , ACBRAACCupomMania);
    ACBRAACMinasLegal               := ArquivoINI.ReadString  ('ACBRAAC', 'MinasLegal'                  , ACBRAACMinasLegal);

    BALMonitorar                    := ArquivoINI.ReadString  ('BALANCA', 'MONITORAR'                   , BALMonitorar);
    BALModelo                       := ArquivoINI.ReadInteger ('BALANCA', 'MODELO'                      , BALModelo);
    BALPorta                        := ArquivoINI.ReadString  ('BALANCA', 'PORTA'                       , BALPorta);
    BALVelocidade                   := ArquivoINI.Readinteger ('BALANCA', 'VELOCIDADE'                  , BALVelocidade);
    BALData                         := ArquivoINI.ReadInteger ('BALANCA', 'DATA'                        , BALData);
    BALParity                       := ArquivoINI.ReadInteger ('BALANCA', 'PARITY'                      , BALParity);
    BALStop                         := ArquivoINI.ReadInteger ('BALANCA', 'STOP'                        , BALStop);
    BALHandshake                    := ArquivoINI.ReadInteger ('BALANCA', 'HANDSHAKE'                   , BALHandshake);
    BALTimeOut                      := ArquivoINI.ReadInteger ('BALANCA', 'TIME_OUT'                    , BALTimeOut);
    BALVerificador                  := ArquivoINI.ReadInteger ('BALANCA', 'CODIGO'                      , BALVerificador);
    BALInicioCodigo                 := ArquivoINI.ReadInteger ('BALANCA', 'INICIO'                      , BALInicioCodigo);
    BALTamanhoCodigo                := ArquivoINI.ReadInteger ('BALANCA', 'TAMANHO'                     , BALTamanhoCodigo);
    BALBuscaPeso                    := ArquivoINI.ReadString  ('BALANCA', 'LER_PESO'                    , BALBuscaPeso);

    ECFHotel                        := ArquivoINI.ReadString  ('HOTEL', 'HABILITAR'                     , ECFHotel);
    ECFHotelGrupo                   := ArquivoINI.ReadInteger ('HOTEL', 'Grupo'                         , ECFHotelGrupo);
  finally
    FreeAndNil(ArquivoINI);
  end;
end;

end.

