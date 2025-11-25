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
  dxSkinscxPCPainter, Vcl.Menus, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmManFormaPagto = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    dbedtFPG_ID: TcxDBTextEdit;
    Label5: TLabel;
    dbedtFPG_DESCRICAO: TcxDBTextEdit;
    Label21: TLabel;
    dbcbbFPG_STATUS: TJvDBComboBox;
    dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox;
    lbl6: TLabel;
    lbl4: TLabel;
    dbedtFPG_INTERVALO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure cxgrdFormaPagtoDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure dbedtFPG_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtFPG_PLANO_CONTASExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoConta;
  public
    { Public declarations }
  end;

var
  FrmManFormaPagto: TFrmManFormaPagto;

implementation

{$R *.dfm}

uses UDMFormaPagto, UClassFormaPagto, UClassGlobal, UntPesquisar, UDMPlanoContas, UClassPlanoContas;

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
//  try
//    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
//      if (MessageDlg('As Parcelas serão excluídas e incluídas novamente. Tem certeza q deseja continuar ?', mtConfirmation, mbYesNo, 0) = mrNo) then  Exit;
//
//    UClassFormaPagto.GerarParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger,
//                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger,
//                                   edtIntervaloDias.AsInteger,
//                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString,
//                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA.AsString);
//    UClassFormaPagto.FecharQueryListaParcelas;
//    UClassFormaPagto.AbrirQueryListaParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger);
//    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.AsString := UClassFormaPagto.MontarDescricaoResumida();
//
//    btnCancelar.Visible := (Acao = 'I');
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS), mtWarning, [mbOK], 0);
//    end;
//  end;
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

procedure TFrmManFormaPagto.dbedtFPG_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoConta;
  //    dbedtFPG_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFormaPagto.dbedtFPG_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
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

    CarregarDadosPlanoConta;

    if (Acao = 'I') then
      dbcbbFPG_ESPECIE_MOEDA.SetFocus;

    if (Acao = 'A') then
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

  Result := True;
end;

procedure TFrmManFormaPagto.CarregarDadosPlanoConta;
var
  vPlanoContas: TPlanoConta;
begin
  if not(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.Clear;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.Clear;
        Exit;
      end;
      DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

end.
