unit UManGerarCarne;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, JvBaseEdits, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, cxButtons, Vcl.ExtCtrls,
  UDMBase, UClassGlobal, UClassRecebimento, UClassCliente, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, System.DateUtils, FireDAC.Comp.Client, cxMaskEdit,
  cxDropDownEdit, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TfrmManGerarCarne = class(TFrmManPadrao)
    pnlCedente: TPanel;
    grpCedente: TGroupBox;
    lbl4: TLabel;
    edtCODIGOCLIENTE: TcxTextEdit;
    edtNOMECLIENTE: TcxTextEdit;
    lbl2: TLabel;
    edtDATAREFERENCIA: TJvDateEdit;
    edtPARCELAS: TJvCalcEdit;
    Label2: TLabel;
    edtVALOR_RECEBER: TJvCalcEdit;
    lbl1: TLabel;
    edtDATAVCTO: TJvCalcEdit;
    lbl3: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOMEDODIADASEMANA: TcxGridDBColumn;
    cbbTipoBoleto: TcxComboBox;
    lbl5: TLabel;
    rdgrpOpcao: TRadioGroup;
    btnGerar: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtDATAREFERENCIAExit(Sender: TObject);
    procedure rdgrpOpcaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure GerarFinanceiroPrazo();
    function CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;
    procedure ImprimirBoleto;
    procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
  public
    { Public declarations }
  end;

var
  frmManGerarCarne: TfrmManGerarCarne;
  objRecebimento: TRecebimento;
  objCliente: TCliente;
  vCarne, vBoletoConf: Integer;

implementation

uses
  UDMCliente, UDMBoleto, UClassBoleto, UCadBoletoConf, UClassBorderoCobranca,
  UDMBorderoCobranca;


{$R *.dfm}

procedure TfrmManGerarCarne.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if ((MessageDlg('Deseja relamente cancelar o carnê gerado?', mtConfirmation, mbYesNo, 0) = mrYes)) then
  begin
    UClassRecebimento.ExcluirRecebimentosGerados('CARNE', vCarne, DMCliente.fdtrnsCliente);
    Self.Close;
  end;
end;

procedure TfrmManGerarCarne.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ImprimirBoleto;
  Self.Close;
end;

procedure TfrmManGerarCarne.btnGerarClick(Sender: TObject);
begin
  inherited;
  if (edtDATAREFERENCIA.Date = 0) then
  begin
    edtDATAREFERENCIA.SetFocus;
    raise Exception.Create('Data Referência não pode ser vazia.');
  end;

  if not (edtPARCELAS.Value > 0) then
  begin
    edtPARCELAS.SetFocus;
    raise Exception.Create('Parcelas não pode ser vazia.');
  end;

  if not (edtDATAVCTO.Value > 0) then
  begin
    edtPARCELAS.SetFocus;
    raise Exception.Create('Dia Vencimento não pode ser vazio.');
  end;

  if not (edtVALOR_RECEBER.Value > 0) then
  begin
    edtVALOR_RECEBER.SetFocus;
    raise Exception.Create('Valor à Receber não pode ser vazio.');
  end;

  GerarFinanceiroPrazo;
end;

procedure TfrmManGerarCarne.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(objCliente);
  DMCliente.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure TfrmManGerarCarne.FormShow(Sender: TObject);
begin
  inherited;
  objCliente := UClassCliente.RetornarDadosCliente(ParametroAbertura.pInteger01);
  edtCODIGOCLIENTE.Text := IntToStr(objCliente.CliId);
  edtNOMECLIENTE.Text := objCliente.CliRSocialNome;
  //edtPARCELAS.Text := '12';
  edtDATAVCTO.Text := IntToStr(objCliente.CliVctoBoleto);
  edtDATAREFERENCIA.Date := getDate;
  edtDATAVCTO.SetFocus;
  edtDATAREFERENCIAExit(Self);
end;

procedure TfrmManGerarCarne.GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean);
var
  registro: TBookmark;
  vBoleto: TBoleto;
  vCliente: TCliente;
  vAberturaConf: TParametro;
  vTM: Integer;
begin
  // Incluir Boletos SISTEMA = SIM
  vTM := 0;
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS...', 000);
  try
    registro := DMCliente.fdqryLISTA_RECEBIMENTO.GetBookmark;
    DMCliente.fdqryLISTA_RECEBIMENTO.DisableControls;
    DMCliente.fdqryLISTA_RECEBIMENTO.First;
    while not (DMCliente.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      vBoleto := TBoleto.Create;
      vCliente := UClassCliente.RetornarDadosCliente(DMCliente.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
      try
        vBoleto.BolId := TGlobal.GetInstance.proximoID('TB_BOLETO');
        vBoleto.BolBoletoConf := pBoletoConf;
        vBoleto.BolSelecionado := 'S';
        vBoleto.BolStatus := 'A';
        vBoleto.BolCarteira := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
        vBoleto.BolEspecieDoc := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
        vBoleto.BolDocumento := DMCliente.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
        vBoleto.BolParcela := DMCliente.fdqryLISTA_RECEBIMENTOREC_PARCELA.AsInteger;
        vBoleto.BolDtDocumento := DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
        vBoleto.BolDtVencimento := DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
        vBoleto.BolDtLancamento := getNow;
        vBoleto.BolValorDocumento := DMCliente.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsCurrency;

        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PAG_FACIL.AsString = 'S') then
        begin
          vTM := Length(DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);

          if (DMCliente.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'BL') then
          begin
            vBoleto.BolNossoNumero := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString + TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(TGlobal.GetInstance.proximoID('TB_PAG_FACIL')), '0', (10 - vTM));

            vBoleto.BolAvalistaNome := TGlobal.GetInstance.EmpRazao_social;
            vBoleto.BolAvalistaCnpjCpf := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
            vBoleto.BolAvalistaEndereco := TGlobal.GetInstance.EmpEndereco;
            vBoleto.BolAvalistaNumero := TGlobal.GetInstance.EmpNumero;
            vBoleto.BolAvalistaCompl := TGlobal.GetInstance.EmpComplemento;
            vBoleto.BolAvalistaBairro := TGlobal.GetInstance.EmpBairro;
            vBoleto.BolAvalistaCidade := TGlobal.GetInstance.CidNome;
            vBoleto.BolAvalistaUf := TGlobal.GetInstance.EstSigla;
            vBoleto.BolAvalistaFone := TGlobal.GetInstance.EmpTelefone;
            vBoleto.BolAvalistaCep := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep);
          end
          else
            vBoleto.BolNossoNumero := DMCliente.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
        end
        else
        begin
          //Na GramDecor como o id está maior que 1.000.000 tive que fazer essa rotina para funcionar
          //pois, o boleto do santander estava dando problema
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger > 0) then
            vBoleto.BolNossoNumero := IntToStr(DMCliente.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger - DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsInteger)
          else
            vBoleto.BolNossoNumero := DMCliente.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
        end;

        vBoleto.BolValorAbatimento := 0;
        vBoleto.BolDtAbatimento := 0;
        vBoleto.BolValorMoraJuros := 0;
        vBoleto.BolDtMoraJuros := 0;
        vBoleto.BolValorDesconto := 0;
        vBoleto.BolDtDesconto := 0;
        vBoleto.BolPercentualMulta := 0;
        vBoleto.BolDtProtesto := 0;
        vBoleto.BolcProtestoTipo := EmptyStr;
        vBoleto.BolcJurosTipo := EmptyStr;

        // abatimento
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
        begin
          vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
            vBoleto.BolDtAbatimento := (DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
        end;

        // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
        begin
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
          begin
            // Taxa juros mensal transformar em Valor Por dia
            vBoleto.BolCodigoMora := '1';
            vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
            vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
          end
          else
          begin
            vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
            vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
          end;

          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
            vBoleto.BolDtMoraJuros := (DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
          else
            vBoleto.BolDtMoraJuros := 0;
        end;

        // Multa
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
        begin
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
            vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMCliente.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsCurrency)
          else
            vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
        end;
        if not (vBoleto.BolDtMoraJuros > 0) then
          vBoleto.BolDtMoraJuros := (DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + 1);
        // Protesto
        if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
        begin
          vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
          vBoleto.BolDtProtesto := (DMCliente.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
        end;

        vBoleto.BolLocalPag := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';


        vBoleto.BolMensagem := 'CARNE DE MENSALIDADE (' + TGlobal.GetInstance.EmpFantasia + ') PARCELA ' + DMCliente.fdqryLISTA_RECEBIMENTOREC_PARCELA.AsString + ' DE ' + DMCliente.fdqryLISTA_RECEBIMENTOREC_QTDE_PARCELA.AsString;

        vBoleto.BolRecebimento := DMCliente.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
        vBoleto.BolOrigem := 'CARNE';
        vBoleto.BolIdOrigem := DMCliente.fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM.AsInteger;

        vBoleto.BolSacadoNome := vCliente.CliRSocialNome;
        vBoleto.BolSacadoCnpjCpf := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
        vBoleto.BolSacadoEndereco := vCliente.CliEndereco;
        vBoleto.BolSacadoNumero := vCliente.CliNumero;
        vBoleto.BolSacadoCompl := vCliente.CliComplemento;
        vBoleto.BolSacadoBairro := vCliente.CliBairro;
        vBoleto.BolSacadoCidade := vCliente.CliCidade.CidNome;
        vBoleto.BolSacadoUf := vCliente.CliCidade.CidUF;
        vBoleto.BolSacadoCep := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);
        // Incluir Boleto
        UClassBoleto.IncluirBoleto(vBoleto, DMCliente.fdtrnsCliente);
      finally
        FreeAndNil(vCliente);
        FreeAndNil(vBoleto);
      end;

      DMCliente.fdqryLISTA_RECEBIMENTO.Next;
    end;

    DMCliente.fdqryLISTA_RECEBIMENTO.EnableControls;
    if (registro <> nil) and (DMCliente.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_RECEBIMENTO.GotoBookmark(registro);
      DMCliente.fdqryLISTA_RECEBIMENTO.FreeBookmark(registro);
    end;

    DMCliente.fdqryLISTA_RECEBIMENTO.Refresh;

  finally
    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;

  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;

  if (pImprimirBoleto = True) then
  begin
    // Abrir Query Boletos
    try
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr,     //doc
        EmptyStr,     //status
        EmptyStr,     //remessa
        'CARNE',      //origem
        IntToStr(vCarne), //id_origem
        EmptyStr,     // tipo
        IntToStr(vBoletoConf), //conf
        0, 0, 0, 0);

      // Imprimir boletos originados desse PDV
      case cbbTipoBoleto.ItemIndex of
        0:
          UClassBoleto.ImprimirBoletos('A');
        1:
          UClassBoleto.ImprimirBoletos('C');
      end;

      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  end;
end;

procedure TfrmManGerarCarne.GerarFinanceiroPrazo();
var
  vValorTotalParcelado, vValorParcela, vValorComissao, vValorComissaoSup: Currency;
  vParcela, vNrParcelas: Integer;
  vDataVencimento, pDataReferencia: TDateTime;
  vAbertura: TParametro;
  Query: TFDQuery;
  vInicioAno: Boolean;
  pDiaRef, pDiaVenc: word;
begin
  vValorParcela := Trunc(edtVALOR_RECEBER.Value);
  vNrParcelas := Trunc(edtPARCELAS.Value);

  if not (DMCliente.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
  begin
    vCarne := TGlobal.GetInstance.proximoID('TB_NUMERO_CARNE');

    vAbertura.pInteger01 := vCarne;

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCliente.fdtrnsCliente;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_BORDERO_COBRANCA_ITEM (BCI_EMPRESA,              ');
      Query.SQL.Add('                                                 BCI_BORDERO_COBRANCA,     ');
      Query.SQL.Add('                                                 BCI_SEQUENCIAL,           ');
      Query.SQL.Add('                                                 BCI_CLIENTE,              ');
      Query.SQL.Add('                                                 BCI_DT_EMISSAO,           ');
      Query.SQL.Add('                                                 BCI_PARCELA)              ');
      Query.SQL.Add('                                         values (:BCI_EMPRESA,             ');
      Query.SQL.Add('                                                 :BCI_BORDERO_COBRANCA,    ');
      Query.SQL.Add('                                                 :BCI_SEQUENCIAL,          ');
      Query.SQL.Add('                                                 :BCI_CLIENTE,             ');
      Query.SQL.Add('                                                 :BCI_DT_EMISSAO,          ');
      Query.SQL.Add('                                                 :BCI_PARCELA)             ');
      Query.SQL.Add(' matching (BCI_EMPRESA, BCI_BORDERO_COBRANCA, BCI_SEQUENCIAL)              ');

      Query.ParamByName('BCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('BCI_BORDERO_COBRANCA').AsInteger := vCarne;
      Query.ParamByName('BCI_SEQUENCIAL').AsInteger := 1;
      Query.ParamByName('BCI_CLIENTE').AsInteger := objCliente.CliId;
      Query.ParamByName('BCI_DT_EMISSAO').AsDate := edtDATAREFERENCIA.Date;
      Query.ParamByName('BCI_PARCELA').AsInteger := vNrParcelas;
      Query.ExecSQL;
    finally
      FreeAndNil(Query);
    end;
  end;

  UClassRecebimento.ExcluirRecebimentosGerados('CARNE', vCarne, DMCliente.fdtrnsCliente);

  vInicioAno := (MonthOf(edtDATAREFERENCIA.Date) = 1);
  vParcela := 0;

  pDiaRef := DayOf(edtDATAREFERENCIA.Date);
  pDiaVenc := StrToInt(edtDATAVCTO.Text);

  if rdgrpOpcao.ItemIndex = 1 then
    pDataReferencia := StrToDate('01/01/' + inttostr(YearOf(getnow)))
  else
    pDataReferencia := edtDATAREFERENCIA.Date;

  for vParcela := 1 to vNrParcelas do
  begin
    // Adiciona um mês à data inicial

    if (vParcela = 1) then
    begin
      if rdgrpOpcao.ItemIndex = 1 then
        vDataVencimento := CalcularDataVencimento(pDataReferencia, Trunc(edtDATAVCTO.Value), True)
      else
        vDataVencimento := CalcularDataVencimento(pDataReferencia, Trunc(edtDATAVCTO.Value), False);
    end
    else
      vDataVencimento := CalcularDataVencimento(vDataVencimento, Trunc(edtDATAVCTO.Value));

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo := 'DP';
      objRecebimento.RecStatus := 'AB';
      objRecebimento.RecCliente := objCliente.CliId;
      objRecebimento.RecDtEmissao := edtDATAREFERENCIA.Date;

      objRecebimento.RecDtVencimento := vDataVencimento;

      objRecebimento.RecDtLancamento := getNow();
      objRecebimento.RecDocumento := 'C' + IntToStr(vCarne) + '-' + IntToStr(vParcela);
      objRecebimento.RecValor := vValorParcela;
      objRecebimento.RecAberto := 'S';
      objRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem := 'CARNE';
      objRecebimento.RecIdOrigem := vCarne;
      objRecebimento.RecObservacao := 'INCLUSÃO DO RECEBIMENTO PELO CARNÊ: ' + IntToStr(vCarne);
      objRecebimento.RecSistema := 'S';
      objRecebimento.RecPagoCartao := 'N';
      objRecebimento.RecParcela := vParcela;
      objRecebimento.RecQtdeParcela := vNrParcelas;

      UClassRecebimento.IncluirRecebimento(objRecebimento, DMCliente.fdtrnsCliente);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
  UClassCliente.AbrirQueryCarne(vCarne);
end;

procedure TfrmManGerarCarne.ImprimirBoleto;
var
  vStatusNF: string;
  vAberturaPedido: TParametro;
  vTemBoleto: Boolean;
  registro: TBookmark;
begin
  // Boletos
  vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
  if (vBoletoConf = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;

  //Gerar os boletos
  Self.GerarBoletos(vBoletoConf, True);
end;

procedure TfrmManGerarCarne.rdgrpOpcaoClick(Sender: TObject);
begin
  inherited;
  if rdgrpOpcao.ItemIndex = 1 then
    edtPARCELAS.Text := '12'
  else
  begin
    if (MonthOf(edtDATAREFERENCIA.Date) = 12) then
      edtPARCELAS.Text := '12'
    else
    if (MonthOf(edtDATAREFERENCIA.Date) = 1) then
      edtPARCELAS.Text := '11'
    else
    edtPARCELAS.Text := IntToStr(MonthsBetween(edtDATAREFERENCIA.Date, strtodate('31/12/' + FormatDateTime('yyyy', edtDATAREFERENCIA.Date))));
  end;

  edtPARCELAS.Refresh;
end;

function TfrmManGerarCarne.CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;
var
  Ano, Mes, Dia: Word;
  DataFinal: TDateTime;
begin
  // Obtém o ano e mês da data inicial
  DecodeDate(DataInicial, Ano, Mes, Dia);

  // Adiciona um mês à data inicial
  if not (pInicioAno) then
    DataFinal := IncMonth(DataInicial, 1)
  else
    DataFinal := DataInicial;

  // Ajusta o mês para garantir que a data final esteja no mês correto
  DecodeDate(DataFinal, Ano, Mes, Dia);

  // Ajusta o dia da data final para o dia de vencimento
  // Se o dia do vencimento é maior do que o último dia do mês, ajusta para o último dia do mês
  if DiaVencimento > DaysInMonth(DataFinal) then
    DiaVencimento := DaysInMonth(DataFinal);

  DataFinal := EncodeDate(Ano, Mes, DiaVencimento);

  Result := DataFinal;
end;

procedure TfrmManGerarCarne.edtDATAREFERENCIAExit(Sender: TObject);
var
  vQtdeMes: integer;
begin
  inherited;
  if not (edtPARCELAS.Value > 0) then
  begin
    if (MonthOf(edtDATAREFERENCIA.Date) = 12) then
      edtPARCELAS.Text := '12'
    else
    if (MonthOf(edtDATAREFERENCIA.Date) = 1) then
      edtPARCELAS.Text := '11'
    else
    edtPARCELAS.Text := IntToStr(MonthsBetween(edtDATAREFERENCIA.Date, strtodate('31/12/' + FormatDateTime('yyyy', edtDATAREFERENCIA.Date))));

    edtPARCELAS.Refresh;
  end;
end;

end.

