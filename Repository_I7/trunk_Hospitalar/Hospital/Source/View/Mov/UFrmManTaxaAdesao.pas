unit UFrmManTaxaAdesao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask, JvBaseEdits, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Data.DB,
  FireDAC.Comp.Client, UDMBase, UClassFormaPagto, UClassRecebimento,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmManTaxaAdesao = class(TFrmManPadrao)
    grpDadosBaixa: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtVALOR_RECEBIDO: TJvCalcEdit;
    edtDataBaixa: TJvDateEdit;
    lbl4: TLabel;
    edtNomeCliente: TcxTextEdit;
    lbl6: TLabel;
    lbl3: TLabel;
    edtHistorico: TcxTextEdit;
    cbbPagamento: TcxLookupComboBox;
    edtCodigoCliente: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pAcao: string);
    procedure CarregarDadosCliente;
    function GerarFinanceiro(): string;
    procedure LancarMovimentacaoCaixa();
    procedure ImprimirRecibo;
  public
    { Public declarations }
    var
      pDocumento: string;
  end;

var
  frmManTaxaAdesao: TfrmManTaxaAdesao;

  QueryParcelas, Query: TFDQuery;
  vRecibo, vCaixa, vFormaPgto: Integer;
  vEspecieMoeda: string;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  objFormaPgto: TFormaPagto;


implementation

uses
  UClassCliente, UDMFormaPagto, UClassGlobal, UDMCliente, UClassCaixa, UClassMovimentoCaixa,
  UClassMovimentoConta, UDMRecebimento;

{$R *.dfm}

procedure TfrmManTaxaAdesao.AjustarControlesTela(pAcao: string);
begin
  cbbPagamento.SetFocus;
  CarregarDadosCliente;
  edtCodigoCliente.Text := IntToStr(ParametroAbertura.pInteger01);
end;

procedure TfrmManTaxaAdesao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTaxaAdesao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (cbbPagamento.Text = EmptyStr) then
    begin
      cbbPagamento.SetFocus;
      raise Exception.Create('PAGAMENTO não pode ser vazio.');
    end;

    if not(edtVALOR_RECEBIDO.Value > 0) then
    begin
      edtVALOR_RECEBIDO.SetFocus;
      raise Exception.Create('VALOR RECEBIDO não pode ser vazio.');
    end;

    if (edtHistorico.Text = EmptyStr) then
    begin
      edtHistorico.SetFocus;
      raise Exception.Create('HISTÓRICO não pode ser vazio.');
    end;

    if (MessageDlg('Tem certeza que deseja gravar o Recebimento?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    pDocumento := Self.GerarFinanceiro;
    Self.ImprimirRecibo;
    MessageDlg('Recebimento gerado com sucesso.', mtInformation, [mbOK], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTaxaAdesao.CarregarDadosCliente;
Var
  objCliente : TCliente;
  vMensagem: string;
begin

  objCliente := TCliente.Create;
  try
    if (not (ParametroAbertura.pInteger01 > 0)) then
      exit;

    objCliente := UClassCliente.RetornarDadosCliente(ParametroAbertura.pInteger01);

    edtNomeCliente.Text := objCliente.CliRSocialNome;

    edtHistorico.Text := Copy('TAXA DE ADESAO (' +
                              IntToStr(objCliente.CliId) +
                              ' - ' +
                              edtNomeCliente.Text + ')', 1, 100);
    edtHistorico.Refresh;
  finally
    objCliente.Free;
  end;
end;

procedure TfrmManTaxaAdesao.FormShow(Sender: TObject);
begin
  inherited;
  UClassFormaPagto.AbrirQueryPesquisa;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filter :=  '((FPG_ESPECIE_MOEDA = ''DN'') OR ' +
                                                    '(FPG_ESPECIE_MOEDA = ''CC'') OR  ' +
                                                    '(FPG_ESPECIE_MOEDA = ''CD'') OR ' +
                                                    '(FPG_ESPECIE_MOEDA = ''PX''))';
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := True;
  AjustarControlesTela('SHOW');
end;

function TfrmManTaxaAdesao.GerarFinanceiro(): string;
procedure BaixarRecebimentoDinheiro(pNumDoc: string);
  var
    vIndiceEspecieMoeda: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      // Buscar ID do Recebimento que será baixado
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCliente.fdtrnsCliente;
      Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')              ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_documento = :rec_documento)    ');

      Query.SQL.Add(' order by tb_recebimento.rec_id                           ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_origem').AsString := 'ADESAO';
      Query.ParamByName('rec_id_origem').AsInteger := vRecibo;
      Query.ParamByName('rec_sistema').AsString := 'N';
      Query.ParamByName('rec_documento').AsString := pNumDoc;
      Query.Open();

      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.RitRecebimento := Query.FieldByName('rec_id').AsInteger;
          objRecebimentoItem.RitAcao := 'RC';
          objRecebimentoItem.RitDtAcao := getDate;
          objRecebimentoItem.RitValor := edtVALOR_RECEBIDO.Value;

          if (vEspecieMoeda = 'PX') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM PIX';

          if (vEspecieMoeda = 'DN') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM DINHEIRO';

          if (vEspecieMoeda = 'CD') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM CARTAO CREDITO';

          if (vEspecieMoeda = 'CC') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM CARTAO DEBITO';

          objRecebimentoItem.RitDtLancamento := getNow;
          objRecebimentoItem.RitOrigemMovimento := 'ADESAO';
          objRecebimentoItem.RitOrigemNumero := vRecibo;
          objRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda := vEspecieMoeda;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMCliente.fdtrnsCliente);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    finally
      FreeAndNil(Query);
    end;
  end;

  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO CRE'
    else
    if (pMoeda = 'CD') then
      vDescMoeda := 'CARTAO DEB';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := vCaixa;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := getDate;
      ObjMovCaixa.MovDtAgendado    := getDate;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' ADESAO: ' + IntToStr(vRecibo);
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'ADESAO';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := vRecibo;
      ObjMovCaixa.MovCliente       := ParametroAbertura.pInteger01;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMCliente.fdtrnsCliente);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;

begin
  vCaixa := 0;
  vEspecieMoeda := EmptyStr;

  vRecibo := TGlobal.GetInstance.proximoID('TB_NUMERO_RECIBO');

  //Deleto pra garantir
  UClassRecebimento.ExcluirRecebimentosGerados('ADESAO',
                                               vRecibo,
                                               DMCliente.fdtrnsCliente);

  // Buscar Caxa Padrão
  if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
    vCaixa := TGlobal.GetInstance.EmpcCaixaPadrao;

  // Buscar Caixa vinculado a Usuario
  objFormaPgto := UClassFormaPagto.RetornarDadosFormaPagto(cbbPagamento.EditValue);
  try
    if (objFormaPgto.FpgId > 0) then
    begin
      vFormaPgto := objFormaPgto.FpgId;
      vEspecieMoeda := objFormaPgto.FpgEspecieMoeda;
    end;
  finally
    FreeAndNil(objFormaPgto);
  end;

  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo          := 'DP';
    if (vEspecieMoeda = 'DN') or
       (vEspecieMoeda = 'CC') or
       (vEspecieMoeda = 'CD') or
       (vEspecieMoeda = 'PX')
    then
      objRecebimento.RecStatus        := 'BX'
    else
      objRecebimento.RecStatus        := 'AB';

    objRecebimento.RecCliente       := ParametroAbertura.pInteger01;
    objRecebimento.RecDtEmissao     := getdate;
    objRecebimento.RecFormaPagto    := vFormaPgto;
    objRecebimento.RecDtVencimento  := getdate;
    objRecebimento.RecDtLancamento  := getNow();

    if not(UClassRecebimento.VerificarDuplicidadeRecebimento('I', EmptyStr, DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger) > 0) then
    begin
      objRecebimento.RecDocumento     := 'A' +
                                         IntToStr(ParametroAbertura.pInteger01)
    end
    else
    begin
      objRecebimento.RecDocumento     := 'A' +
                                         IntToStr(ParametroAbertura.pInteger01) +
                                         '-' +
                                         IntToStr(UClassRecebimento.VerificarDuplicidadeRecebimento('I', EmptyStr, DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger));
    end;

    Result := objRecebimento.RecDocumento;

    objRecebimento.RecValor         :=  edtVALOR_RECEBIDO.Value;
    objRecebimento.RecVendedor      :=  0;
    objRecebimento.RecAberto        := 'S';
    objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem        := 'ADESAO';
    objRecebimento.RecIdOrigem      := vRecibo;
    objRecebimento.RecObservacao    := edtHistorico.Text; //'INCLUSÃO DO RECEBIMENTO PELA ADESAO: ' + IntToStr(vRecibo);
    objRecebimento.RecSistema       := 'N';
    objRecebimento.RecPagoCartao    := 'N';

    UClassRecebimento.IncluirRecebimento(objRecebimento, DMCliente.fdtrnsCliente);

    if (vEspecieMoeda = 'DN') or
       (vEspecieMoeda = 'CC') or
       (vEspecieMoeda = 'CD') or
       (vEspecieMoeda = 'PX')
    then
      BaixarRecebimentoDinheiro(objRecebimento.RecDocumento);
  finally
    FreeAndNil(objRecebimento);
    if (vEspecieMoeda = 'DN') or
       (vEspecieMoeda = 'CC') or
       (vEspecieMoeda = 'CD') or
       (vEspecieMoeda = 'PX')
    then
      Self.LancarMovimentacaoCaixa;
  end;

end;

procedure TfrmManTaxaAdesao.ImprimirRecibo;
begin
  UClassRecebimento.AbrirQueryImpressaoRecibo(0, pDocumento);
  try
    try
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.variables['pValorRecebido'] := QuotedStr(FormatCurr('#,##0.00', DMRecebimento.fdqryIMPRIMIR_RECEBIMENTOREC_VALOR.AsCurrency));
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.variables['vVlrExtenso'] := QuotedStr(TGlobal.GetInstance.valorPorExtenso(DMRecebimento.fdqryIMPRIMIR_RECEBIMENTOREC_VALOR.AsCurrency));
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.ShowReport();
    finally
      DMRecebimento.fdqryIMPRIMIR_RECEBIMENTO.Close;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmManTaxaAdesao.LancarMovimentacaoCaixa;
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO CRE'
    else
    if (pMoeda = 'CD') then
      vDescMoeda := 'CARTAO DEB';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := vCaixa;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := getDate;
      ObjMovCaixa.MovDtAgendado    := getDate;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' ' + edtHistorico.Text;  // ADESAO: ' + IntToStr(vRecibo);
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'ADESAO';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := vRecibo;
      ObjMovCaixa.MovCliente       := ParametroAbertura.pInteger01;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMCliente.fdtrnsCliente);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (vEspecieMoeda = 'PX') then
    MovimentarCaixa('PX', edtVALOR_RECEBIDO.Value);

  if (vEspecieMoeda = 'DN') then
    MovimentarCaixa('DN', edtVALOR_RECEBIDO.Value);
  // Cartao CREDITO
  if (vEspecieMoeda = 'CC') then
    MovimentarCaixa('CC', edtVALOR_RECEBIDO.Value);

  if (vEspecieMoeda = 'CD') then
    MovimentarCaixa('CD', edtVALOR_RECEBIDO.Value);
end;

end.
