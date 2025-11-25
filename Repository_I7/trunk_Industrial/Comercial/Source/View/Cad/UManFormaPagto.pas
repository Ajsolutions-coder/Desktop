unit UManFormaPagto;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer,
  Data.DB, cxGridLevel,
  cxGridCustomTableView, cxGridDBTableView,
  cxGrid, JvBaseEdits, JvDBControls, cxTextEdit,
  cxDBEdit, JvCombobox, JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, cxGridTableView,
  cxGridCustomView, cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TFrmManFormaPagto = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    dbedtFPG_ID: TcxDBTextEdit;
    cxgrdFormaPagto: TcxGrid;
    cxgrdFormaPagtoDBTableView1: TcxGridDBTableView;
    cxgrdFormaPagtoLevel1: TcxGridLevel;
    Label5: TLabel;
    dbedtFPG_DESCRICAO: TcxDBTextEdit;
    cxgrdFormaPagtoDBTableView1FPGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdFormaPagtoDBTableView1FPGP_PRAZO_DIAS: TcxGridDBColumn;
    Label21: TLabel;
    dbcbbFPG_STATUS: TJvDBComboBox;
    cxgrdFormaPagtoDBTableView1FPGP_ESPECIE_MOEDA: TcxGridDBColumn;
    grpAcrescDesc: TGroupBox;
    lbl2: TLabel;
    dbcbbFPG_ACRES_DESC: TJvDBComboBox;
    lbl3: TLabel;
    dbedtFPG_VALOR_ACRES_DESC: TJvDBCalcEdit;
    grpParcelas: TGroupBox;
    lbl1: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    btnGerarParcelas: TBitBtn;
    edtIntervaloDias: TJvCalcEdit;
    dbcbbFPG_ENTRADA: TJvDBComboBox;
    dbedtFPG_NR_PARCELAS: TJvDBCalcEdit;
    dbedtFPG_TAXA_CARTAO: TJvDBCalcEdit;
    dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox;
    lblTaxaCartao: TLabel;
    lbl6: TLabel;
    grpValorMinimo: TGroupBox;
    Label4: TLabel;
    dbedtFPG_VALOR_MINIMO: TJvDBCalcEdit;
    Label3: TLabel;
    dbcbbFPG_NOTA_FISCAL: TJvDBComboBox;
    Label6: TLabel;
    dbedtFPG_AJUSTE: TJvDBCalcEdit;
    gpbPermissoes: TGroupBox;
    dbchkFPG_AJUSTAR: TcxDBCheckBox;
    dbchkFPG_APLICAR_ACRES_DESC: TcxDBCheckBox;
    dbchkFPG_EXPORTAR: TcxDBCheckBox;
    gpbDespesaAcessoria: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbcbbFPG_APLICAR_DESPESA: TJvDBComboBox;
    dbedtFPG_VALOR_DESPESA: TJvDBCalcEdit;
    dbedtFPG_VALOR_PEDIDO_DESPESA: TJvDBCalcEdit;
    Label2: TLabel;
    dbcbbFPG_FORMA_PAGTO_NFE: TJvDBComboBox;
    grpUsarForma: TGroupBox;
    chckFPG_USAR_NFCE: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure cxgrdFormaPagtoDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure dbcbbFPG_ESPECIE_MOEDAChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManFormaPagto: TFrmManFormaPagto;

implementation

{$R *.dfm}

uses UDMFormaPagto, UClassFormaPagto, UClassGlobal;

procedure TFrmManFormaPagto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFormaPagto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os forma pagamento de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFormaPagto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger = 0) then
    begin
      dbedtFPG_NR_PARCELAS.SetFocus;
      raise Exception.Create('Informe o Número de Parcelas');
    end;
    if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString = EmptyStr) then
    begin
      dbcbbFPG_ENTRADA.SetFocus;
      raise Exception.Create('Informe se Forma de Pagamento terá entrada ou não');
    end;

    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
      if (MessageDlg('As Parcelas serão excluídas e incluídas novamente. Tem certeza q deseja continuar ?', mtConfirmation, mbYesNo, 0) = mrNo) then  Exit;
    UClassFormaPagto.GerarParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger,
                                   edtIntervaloDias.AsInteger,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA.AsString);
    UClassFormaPagto.FecharQueryListaParcelas;
    UClassFormaPagto.AbrirQueryListaParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger);
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.AsString := UClassFormaPagto.MontarDescricaoResumida();

    btnCancelar.Visible := (Acao = 'I');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.cxgrdFormaPagtoDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  registro: TBookmark;
begin
  inherited;
  try
    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.State in [dsEdit, dsInsert]) then
      DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Post;
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.AsString := UClassFormaPagto.MontarDescricaoResumida();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.dbcbbFPG_ESPECIE_MOEDAChange(Sender: TObject);
begin
  inherited;
  dbedtFPG_TAXA_CARTAO.Enabled := dbcbbFPG_ESPECIE_MOEDA.Text = 'CARTÃO';
end;

procedure TFrmManFormaPagto.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Forma_Pagto';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_FORMA_PAGTO', 'fpg_empresa');
    UClassFormaPagto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtFPG_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManFormaPagto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtFPG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA PAGTO NF-e 4.0', dbcbbFPG_FORMA_PAGTO_NFE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbFPG_FORMA_PAGTO_NFE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
  begin
    mensagem := 'Não foi gerado parcelas para Forma de Pagamento. VERIFIQUE!!!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnGerarParcelas.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString = 'S') then
  begin
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.First;
    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_ESPECIE_MOEDA.AsString = 'CC') then
    begin
      mensagem := 'Primeira parcela no Cartão, Forma de Pagamento não pode ter ENTRADA. VERIFIQUE!!!';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdFormaPagto.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;
end;

end.
