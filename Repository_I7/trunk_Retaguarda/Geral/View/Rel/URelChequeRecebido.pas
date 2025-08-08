unit URelChequeRecebido;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls,
  JvCombobox,

  Vcl.Mask, JvToolEdit, System.DateUtils, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons, System.IniFiles;

type
  TFrmRelChequeRecebido = class(TFrmRelPadrao)
    chkDestacarRecAtrasados: TCheckBox;
    pnl1: TPanel;
    grpTipo: TGroupBox;
    grpSituacao: TGroupBox;
    pnl2: TPanel;
    grpFiltro: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbStatus: TJvComboBox;
    cbbSituacao: TJvComboBox;
    pnl3: TPanel;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    grpDias: TGroupBox;
    lblPrazo: TLabel;
    edtPrazoInicial: TEdit;
    edtPrazoFinal: TEdit;
    Label1: TLabel;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosCliente;
    procedure GerarRelatorio;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();
  public
    { Public declarations }
  end;

var
  FrmRelChequeRecebido: TFrmRelChequeRecebido;
  vLinha, vPrazoInicial, vPrazoFinal: Integer;
  vTipoData, vStatus, vSituacao, vCliente, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UDMCliente, UClassCliente, UClassGlobal,
  UClassChequeRecebido, UDMChequeRecebido;

procedure TFrmRelChequeRecebido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassChequeRecebido.AbrirQueryRelChequeRecebido(vStatus, vSituacao, vCliente, vTipoData, vDataInicial, vDataFinal, vPrazoInicial, vPrazoFinal);
      GerarRelatorio;
      //ImprimirRelatorio;
    finally
      UClassChequeRecebido.FecharQueryRelChequeRecebido;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelChequeRecebido.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCodigoCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelChequeRecebido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelChequeRecebido.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelChequeRecebido.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  CarregarDadosCliente;
end;

procedure TFrmRelChequeRecebido.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigoCliente.Clear;

  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);
//  vStatus   := EmptyStr;
//  vTipoData := EmptyStr;
//  vCliente  := EmptyStr;
//  vDataInicial := 0;
//  vDataFinal   := 0;

  CarregarConfigRelatorio();

  cbbTipoData.SetFocus;

  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;

  tsConfRDPrint.TabVisible := False;
end;

procedure TFrmRelChequeRecebido.GerarRelatorio;
var
  vVendedor   : Integer;
  vNomeQuebra : string;
begin
  try
    if (cbbTipoData.Text = 'EMISSÃO') then vNomeQuebra := 'por Emissão';
    if (cbbTipoData.Text = 'VENCIMENTO') then vNomeQuebra := 'por Vencimento';
    if (cbbTipoData.Text = 'DEPÓSITO') then vNomeQuebra := 'por data de Depósito';
    if (cbbTipoData.Text = 'PASSADO') then vNomeQuebra := 'por data de Passagem';
    if (cbbTipoData.Text = '1 DEVOLUÇÃO') then vNomeQuebra := 'por 1ª Devolução';
    if (cbbTipoData.Text = '2 DEVOLUÇÃO') then vNomeQuebra := 'por 2ª Devolução';
    if (cbbTipoData.Text = 'INADIPLENTE') then vNomeQuebra := 'por Inadiplente';

    DMChequeRecebido.frxrprtRel_Cheque_Recebido.variables['vTituloRelatorio'] := QuotedStr('Listagem de Cheques Recebidos (' +
                                                                                           vNomeQuebra + ')');
    DMChequeRecebido.frxrprtRel_Cheque_Recebido.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMChequeRecebido.frxrprtRel_Cheque_Recebido.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMChequeRecebido.frxrprtRel_Cheque_Recebido.Variables['vQualQuebra'] := QuotedStr(vTipoData);
    DMChequeRecebido.frxrprtRel_Cheque_Recebido.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelChequeRecebido.ImprimirRelatorio;
var
  vTotalData, vTotalGeral: Currency;
  vQtdeData, vQtdeGeral: Integer;
  vDataAnterior, vDataAtual: TDate; // Variavel para controlar mudança de data
  vCor: TColor; // Variavel pra receber cor vermelha caso recebimento esteja em aberto e vencido
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      //RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
  vTotalData   := 0;
  vTotalGeral  := 0;
  vQtdeData    := 0;
  vQtdeGeral   := 0;
  vDataAnterior := 0;
  vDataAtual    := 1;
//  RDprint.Abrir;
//  DMChequeRecebido.fdqryRel_Cheque_Recebido.First;
//  while not(DMChequeRecebido.fdqryRel_Cheque_Recebido.Eof) do
//  begin
//    // testa se a data mudou imprime a data
//    if (vDataAtual <> vDataAnterior) then
//    begin
//      case (cbbTipoData.ItemIndex) of
//        0: RDprint.impf(vLinha, 01, 'EMITIDO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO.AsDateTime), []);
//        1: RDprint.impf(vLinha, 01, 'VENCIMENTO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO.AsDateTime), []);
//        2: RDprint.impf(vLinha, 01, 'DEPOSITADO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime), []);
//        3: RDprint.impf(vLinha, 01, 'PASSADO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime), []);
//        4: RDprint.impf(vLinha, 01, 'DEVOLVIDO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime), []);
//        5: RDprint.impf(vLinha, 01, '2 DEVOLUCAO EM: '+FormatDateTime('DD/MM/YYYY', DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime), []);
//      end;
//      IncrementaLinha;
//      IncrementaLinha;
//    end;
//    // Imprimir Status
//    RDprint.impf(vLinha, 01, DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_STATUS.AsString, []);
//    RDprint.impf(vLinha, 11, DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_SITUACAO.AsString, []);
//    RDprint.impf(vLinha, 23, FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.iif(vTipoData = 'V', DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO.AsDateTime, DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO.AsDateTime)), []);
//    RDprint.impf(vLinha, 35, Copy(DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_NUMERO_CHEQUE.AsString, 01, 10), []);
//    RDprint.impVal(vLinha, 46, '#,###,##0.00', DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_VALOR_CHEQUE.AsCurrency, []);
//    RDprint.impf(vLinha, 59,  Copy(FormatFloat('000000', DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_CLIENTE.AsInteger) + '-' + DMChequeRecebido.fdqryRel_Cheque_RecebidoCLI_RSOCIAL_NOME.AsString, 01, 36), []);
//    IncrementaLinha;
//
//    if (vTipoData = 'E') then
//      vDataAnterior := DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO.AsDateTime
//    else
//    if (vTipoData = 'V') then
//      vDataAnterior := DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO.AsDateTime
//    else
//      vDataAnterior := DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime;
//
//    // Totalizar Data
//    vQtdeData := vQtdeData + 1;
//    vTotalData := vTotalData + DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_VALOR_CHEQUE.AsCurrency;
//    DMChequeRecebido.fdqryRel_Cheque_Recebido.Next;
//
//    if (vTipoData = 'E') then
//      vDataAtual := DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO.AsDateTime
//    else
//    if (vTipoData = 'V') then
//      vDataAtual := DMChequeRecebido.fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO.AsDateTime
//    else
//      vDataAtual := DMChequeRecebido.fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO.AsDateTime;
//
//    // Se mudar a data ou for ultimo registro imprime Totalizador da Data
//    if (vDataAtual <> vDataAnterior) or (DMChequeRecebido.fdqryRel_Cheque_Recebido.Eof) then
//    begin
//      IncrementaLinha;
//      // Imprime total da data
//      RDprint.ImpF(vLinha, 01, 'TOTAL DA DATA:       QTDE CHEQUES:                VLR CHEQUES:             ', [negrito]);
//      RDprint.impF(vLinha, 36, FormatCurr('#,###,##0', vQtdeData), []);
//      RDprint.impF(vLinha, 64, FormatCurr('#,###,##0.00', vTotalData), []);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//      // Alimentar totais Geral
//      vQtdeGeral := vQtdeGeral + vQtdeData;
//      vTotalGeral := vTotalGeral + vTotalData;
//      // zerar totais da data
//      vQtdeData := 0;
//      vTotalData := 0;
//    end;
//  end;
//  // Imprimir total Geral
//  RDprint.ImpF(vLinha, 04, 'TOTAL GERAL ->                            QTDE CHEQUES:               VLR TOTAL:             ', [negrito]);
//  RDprint.ImpF(vLinha, 60, FormatCurr(',0', vQtdeGeral), []);
//  RDprint.ImpF(vLinha, 85, FormatCurr(',0.00', vTotalGeral), []);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//
//  RDprint.Fechar;
end;

procedure TFrmRelChequeRecebido.PreencherFiltros;
begin

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
    2 : vTipoData := 'CD';
    3 : vTipoData := 'CP';
    4 : vTipoData := 'C1';
    5 : vTipoData := 'C2';
    6 : vTipoData := 'CI';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'AB';
    2 : vStatus := 'BX';
    3 : vStatus := 'CN';
  end;

  case cbbSituacao.ItemIndex of
    0 : vSituacao := EmptyStr;
    1 : vSituacao := 'CR';
    2 : vSituacao := 'CD';
    3 : vSituacao := 'CP';
    4 : vSituacao := 'DS';
    5 : vSituacao := 'C1';
    6 : vSituacao := 'C2';
    7 : vSituacao := 'CI';
    8 : vSituacao := 'CC';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtPrazoInicial.Text <> EmptyStr) And (edtPrazoFinal.Text <> EmptyStr) then
  begin
    vPrazoInicial := StrToInt(edtPrazoInicial.Text);
    vPrazoFinal := StrToInt(edtPrazoFinal.Text);
  end
  else
  begin
    vPrazoInicial := 0;
    vPrazoFinal := 0;
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente   := edtCodigoCliente.Text
  else
    vCliente := EmptyStr;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbStatus.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbStatus.Text;

  if cbbSituacao.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Situação: TODOS'
  else
    vFiltro := vFiltro + ' \ Situação: ' + cbbStatus.Text;

  if (Trim(edtPrazoInicial.Text) <> EmptyStr) and (Trim(edtPrazoFinal.Text) <> EmptyStr)then
    vFiltro := vFiltro + ' \ Prazo Inicial: ' + edtPrazoInicial.Text + ' até ' + 'Prazo Final: ' + edtPrazoFinal.Text;

end;

procedure TFrmRelChequeRecebido.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                                   RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE CHEQUES RECEBIDOS - POR VENCIMENTO                                         PAG: 001
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//STATUS    SITUACAO    DT.EMISSAO  NR.CHEQUE   VALOR CHEQUE  CLIENTE
//------------------------------------------------------------------------------------------------
//VENCIMENTO EM: 15/02/2011
//
//ABERTO    RECEBIDO    DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//BAIXADO   DEPOSITADO  DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//CANCELADO CANCELADO   DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//
//TOTAL DA DATA:       QTDE CHEQUES: 1.000.000      VLR CHEQUES: #,###,##0.00
//------------------------------------------------------------------------------------------------
//VENCIMENTO EM: 15/02/2011
//
//ABERTO    RECEBIDO    DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//BAIXADO   PASSADO     DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//ABERTO    DEVOLVIDO   DD/MM/YYYY 1234567890  #,###,##0.00  05247-SONHO.LEVE.COMERCIO.DE.COLCHOXX
//
//TOTAL DA DATA:       QTDE CHEQUES: 1.000.000      VLR CHEQUES: #,###,##0.00
//------------------------------------------------------------------------------------------------
//   TOTAL GERAL ->                            QTDE CHEQUES: 1.000.000     VLR TOTAL: 0.000.000,00
//------------------------------------------------------------------------------------------------

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM DE CHEQUES RECEBIDOS - POR ' + cbbTipoData.Text, [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO: ' + cbbTipoData.Text + ' DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 01, 'STATUS    SITUACAO                NR.CHEQUE  VALOR CHEQUE  CLIENTE', [negrito]);
//  RDprint.ImpF(06, 23,  TGlobal.GetInstance.iif(vTipoData = 'V', 'DT.EMISSAO', 'DT.VENCTO'), [negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

procedure TFrmRelChequeRecebido.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelChequeRecebido.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'TIPO', cbbTipoData.ItemIndex);
    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    Ini.WriteString('CONF', 'PRAZO_INICIAL', edtPrazoInicial.Text);
    Ini.WriteString('CONF', 'PRAZO_FINAL', edtPrazoFinal.Text);
    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteInteger('CONF', 'SITUACAO', cbbSituacao.ItemIndex);
    Ini.WriteString('CONF', 'CLIENTE_ID', edtCodigoCliente.Text);
    Ini.WriteString('CONF', 'CLIENTE_NOME', edtNomeCliente.Text);
  finally
    Ini.Free;
  end;
end;

procedure TFrmRelChequeRecebido.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelChequeRecebido.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbTipoData.ItemIndex    := ini.ReadInteger('CONF', 'TIPO', cbbTipoData.ItemIndex);
    edtDataInicial.Date      := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date        := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    edtPrazoInicial.Text     := Ini.ReadString('CONF', 'PRAZO_INICIAL', edtPrazoInicial.Text);
    edtPrazoFinal.Text       := Ini.ReadString('CONF', 'PRAZO_FINAL', edtPrazoFinal.Text);
    cbbStatus.ItemIndex      := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    cbbSituacao.ItemIndex    := ini.ReadInteger('CONF', 'SITUACAO', cbbSituacao.ItemIndex);
    edtCodigoCliente.Text    := Ini.ReadString('CONF', 'CLIENTE_ID', edtCodigoCliente.Text);
    edtNomeCliente.Text      := Ini.ReadString('CONF', 'CLIENTE_NOME', edtNomeCliente.Text);
  finally
    ini.Free;
  end;
end;

end.
