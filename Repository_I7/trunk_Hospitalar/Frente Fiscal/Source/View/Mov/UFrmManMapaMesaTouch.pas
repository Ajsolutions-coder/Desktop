unit UFrmManMapaMesaTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.DBCGrids, Winapi.MMSystem, System.DateUtils, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits;

type
  TfrmManMapaMesaTouch = class(TFrmManPadrao)
    btnFechamento: TBitBtn;
    statPrincipal: TStatusBar;
    btnTrocar: TBitBtn;
    btnResumo: TBitBtn;
    tmrDataHora: TTimer;
    btnAtualizar: TBitBtn;
    btnExcluir: TBitBtn;
    edtNumero: TJvCalcEdit;
    lblMenuFiscal: TLabel;
    dbctrlgrdMesa: TDBCtrlGrid;
    imgMesa: TImage;
    lblFundo: TLabel;
    lblInformacao2: TLabel;
    lblInformacao1: TLabel;
    pnl1: TPanel;
    pnl2: TPanel;
    Panel1: TPanel;
    lbl1: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure dbctrlgrdMesaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure lblMesaInformacaoClick(Sender: TObject);
    procedure imgMesaClick(Sender: TObject);
    procedure tmrDataHoraTimer(Sender: TObject);
    procedure statPrincipalDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const [Ref] Rect: TRect);
    procedure btnFechamentoClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbctrlgrdMesaDblClick(Sender: TObject);
    procedure btnTrocarClick(Sender: TObject);
    procedure btnResumoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure VenderOrcamento(pCancelar: Boolean);
    procedure AtualizarMesas();
    procedure FinalizarMesas();
    procedure TransferenciaMesas();
    function TimeBetween(aDateStart, aDateEnd: TDateTime): String;
    procedure ZerarTempo();
    procedure ResumoMesa();
    procedure ExcluirMesa();

  public
    { Public declarations }
  end;

var
  frmManMapaMesaTouch: TfrmManMapaMesaTouch;
  vAcaoTouch, vIndAcreDescOrcamento: string;
  vVenda, vMesa, vComanda, vVendedor, vOrcamento: Integer;
  vTimePreparacao: TDateTime;
  vPodeFechar: Boolean;
  vConsumindo, vOciosa, vPerdida: Integer;
  vVlrAcreDescOrcamento: Currency;

implementation

uses
  UDMCupomFiscal, UClassGlobal, UClassCupomFiscal, UDMBase, UPrincipal, UFrmManVendaOrcamento, UClassConfiguracao, UFrmManTransferenciaMesa, UFrmManGerencialMesa, UFrmMensagemSistema, UClassProduto;

{$R *.dfm}

procedure TfrmManMapaMesaTouch.AtualizarMesas;
begin
  DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Close;
  UClassCupomFiscal.AbrirQueryListaOrcamentoTouch;
  DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Refresh;
  dbctrlgrdMesa.Refresh;
  ZerarTempo;
end;

procedure TfrmManMapaMesaTouch.btnAtualizarClick(Sender: TObject);
begin
  inherited;
  try
    AtualizarMesas;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
  Self.Close;
end;

procedure TfrmManMapaMesaTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
  vPodeFechar := True;
  Self.Close;
end;

procedure TfrmManMapaMesaTouch.btnExcluirClick(Sender: TObject);
begin
  inherited;
  ExcluirMesa;
  //keybd_event(VK_ESCAPE, 0, 0, 0);
end;

procedure TfrmManMapaMesaTouch.btnFechamentoClick(Sender: TObject);
begin
  inherited;
  FinalizarMesas;
  keybd_event(VK_ESCAPE, 0, 0, 0);
end;

procedure TfrmManMapaMesaTouch.btnResumoClick(Sender: TObject);
begin
  inherited;
  try
    ResumoMesa;
    AtualizarMesas;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.btnTrocarClick(Sender: TObject);
begin
  inherited;
  try
    TransferenciaMesas;
    AtualizarMesas;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.dbctrlgrdMesaDblClick(Sender: TObject);
begin
  inherited;
//  VenderOrcamento(DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA.AsInteger);
//  AtualizarMesas;
end;

procedure TfrmManMapaMesaTouch.dbctrlgrdMesaPaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var
  vArqImagem, vStatusComanda, vMesa: String;
  vTempo: Integer;
begin
  inherited;

//  if not(FileExists(TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + 'Comanda_Perdida.png') or
//         FileExists(TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + 'Comanda_Ociosa.png') or
//         FileExists(TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + 'Comanda_Consumindo.png'))
//  then
//  begin
//    imgMesa.Picture := nil;
//    lblInformacao1.Caption := EmptyStr;
//    lblInformacao2.Caption := EmptyStr;
//    lblFundo.Color := clBtnFace;
//    Exit;
//  end;

  if (DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.RecordCount > 0) then
  begin
    vTempo := (MinutesBetween(getNow, DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO.AsDateTime));

    if (vTempo >= vPerdida) then // perdida
      vArqImagem := TConfiguracaoECF.GetInstance.ECFCaminho_Imagem + '\' + 'Comanda_Perdida.png';

    if ((vTempo >= vConsumindo) and (vTempo < vPerdida)) then // ociosa
      vArqImagem := TConfiguracaoECF.GetInstance.ECFCaminho_Imagem + '\' + 'Comanda_Ociosa.png';

    if (vTempo < vConsumindo) then // Consumindo
      vArqImagem := TConfiguracaoECF.GetInstance.ECFCaminho_Imagem + '\' + 'Comanda_Consumindo.png';

    imgMesa.Picture.LoadFromFile(vArqImagem);

    lblInformacao1.Top := lblFundo.Top;
    lblInformacao1.Left := lblFundo.Left;
    lblInformacao1.Width := lblFundo.Width;

    lblInformacao2.Left := lblFundo.Left;
    lblInformacao2.Top := (lblFundo.Top + (lblInformacao1.Height - 2));
    lblInformacao2.Height := (lblFundo.Height - (lblInformacao1.Height - 5));
    lblInformacao2.Width := lblFundo.Width;

    if (DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_MESA.AsInteger > 0) then
      vMesa := 'Mesa: ' + FormatFloat('000', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_MESA.AsInteger);

    lblInformacao1.Caption := FormatFloat('000', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA.AsInteger);
    lblInformacao2.Caption := 'R$ ' + FormatCurr('###0.00', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_VALOR_TOTAL.AsCurrency) +
                              sLineBreak +
                              FormatDateTime('HH:MM:SS', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO.AsDateTime) +
                              sLineBreak +
                              vMesa;
  end
  else
  begin
    imgMesa.Picture := nil;
    lblInformacao1.Caption := EmptyStr;
    lblInformacao2.Caption := EmptyStr;
    lblFundo.Color := clBtnFace;
  end;
end;

procedure TfrmManMapaMesaTouch.edtNumeroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if (StrToIntDef(edtNumero.Text,0) > 0) then
  begin
    if (Key = VK_RETURN) then
    begin
      try
        //DMCupomFiscal.ECFTransacaoTEF.BloquearMouseTeclado(True);
        pnlDados.Enabled := False;
        pnlControles.Enabled := False;

        Application.CreateForm(TfrmMensagemSistema, frmMensagemSistema);
        frmMensagemSistema.Show;
        frmMensagemSistema.lblMensagem.Caption := 'Aguarde. Abrindo Cupom Fiscal.';
        frmMensagemSistema.lblMensagem.Refresh;

        FinalizarMesas;
      finally
        //DMCupomFiscal.ECFTransacaoTEF.BloquearMouseTeclado(False);
        if (vOrcamento > 0) then
        begin
          FreeAndNil(frmMensagemSistema);
          btnConfirmarClick(Self);
        end
        else
        begin
          frmMensagemSistema.lblMensagem.Caption := 'Comanda não encontrada.';
          frmMensagemSistema.lblMensagem.Refresh;
          Sleep(1000);
          FreeAndNil(frmMensagemSistema);
          pnlDados.Enabled := True;
          pnlControles.Enabled := True;
          edtNumero.Clear;
          edtNumero.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.ExcluirMesa;
begin
  VenderOrcamento(True);
  AtualizarMesas;
end;

procedure TfrmManMapaMesaTouch.FinalizarMesas;
begin
  VenderOrcamento(False);
  AtualizarMesas;
end;

procedure TfrmManMapaMesaTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManMapaMesaTouch.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla de trocar mesas
  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    btnTrocarClick(Sender);
    Exit;
  end;
  //Tecla de atualização
  if (Key = VK_F5) then
  begin
    btnAtualizarClick(Sender);
    Exit;
  end;
  //Tecla de resumo
  if (Key = VK_F8) then
  begin
    btnResumoClick(Sender);
    Exit;
  end;
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end;
  //Tecla de iniciar cupom
  if (Key = VK_F10) then
  begin
    VenderOrcamento(True);
    Exit;
  end;
//  //Tecla de iniciar cupom
//  if (Key = VK_F12) then
//  begin
//    VenderOrcamento(False);
//    Exit;
//  end;
end;

procedure TfrmManMapaMesaTouch.FormShow(Sender: TObject);
begin
  inherited;
  Self.WindowState := wsMaximized;
  pnlControles.SetFocus;
  UClassCupomFiscal.AbrirQueryListaOrcamentoTouch();
  Self.Caption := 'Empresa Logada: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[2].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe; //'V1.0A';
  statPrincipal.Panels[4].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];
  ZerarTempo;
  vPodeFechar := False;
  edtNumero.SetFocus;
  vConsumindo := TConfiguracaoECF.GetInstance.ECFTempo_Comanda_Consumindo;
  vOciosa := (TConfiguracaoECF.GetInstance.ECFTempo_Comanda_Perdida - TConfiguracaoECF.GetInstance.ECFTempo_Comanda_Consumindo);
  vPerdida := TConfiguracaoECF.GetInstance.ECFTempo_Comanda_Perdida;
end;

procedure TfrmManMapaMesaTouch.imgMesaClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdMesaDblClick(Sender);
end;

procedure TfrmManMapaMesaTouch.lblMesaInformacaoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdMesaDblClick(Sender);
end;

procedure TfrmManMapaMesaTouch.ResumoMesa;
begin
  Application.CreateForm(TfrmManGerencialMesa, frmManGerencialMesa);
  try
    frmManGerencialMesa.ShowModal
  finally
    FreeAndNil(frmManGerencialMesa);
  end;
end;

procedure TfrmManMapaMesaTouch.statPrincipalDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const [Ref] Rect: TRect);
begin
  inherited;
  with statPrincipal.Canvas do
  begin
    //FillRect(Rect);
    //Escreve o texto em cada panel
    if Panel.Index = 0 then
    begin
      TextOut(Rect.Left, Rect.Top, 'ECF ');
      if (FrmPrincipal.vECFStatus <> 'DESLIGADO') then
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 0)
      else
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 2);
    end;

    if Panel.Index = 1 then
    begin
      TextOut(Rect.Left, Rect.Top, 'TEF ');
      if (FrmPrincipal.vTEFConectado) then
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 0)
      else
        DMBase.ilCirculosStatus.Draw(statPrincipal.Canvas, Rect.Left + 25, Rect.Top, 2);
    end;
  end;

end;

function TfrmManMapaMesaTouch.TimeBetween(aDateStart,
  aDateEnd: TDateTime): String;
var
  Hour, Minute, Second: Integer;
begin
  Result := '';

  if (aDateStart < aDateEnd) then
    Second := Round(86400 * (aDateEnd - aDateStart))
  else
    Second := Round(86400 * (aDateStart - aDateEnd));

  Hour := Second div 3600;
  Second := Second - (Hour * 3600);
  Minute := Second div 60;
  Second := Second - (Minute * 60);

  if (Hour > 0) then
  begin
    if (Length(IntToStr(Hour)) > 2) then
      Result := IntToStr(Hour)
    else
      Result := FormatFloat('00', Hour);
  end
  else
    Result := FormatFloat('00', 0);

  Result := Result + ':' + FormatFloat('00', Minute) + ':' + FormatFloat('00', Second);
end;

procedure TfrmManMapaMesaTouch.tmrDataHoraTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  statPrincipal.Panels[5].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Se atualização estiver configurado
  if (TConfiguracaoECF.GetInstance.ECFTempo_Atualizacao_Mesa > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[6].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        AtualizarMesas;
        ZerarTempo;
      end;
    end;
  end;
end;

procedure TfrmManMapaMesaTouch.TransferenciaMesas;
begin
  Application.CreateForm(TfrmManTransferenciaMesa, frmManTransferenciaMesa);
  try
    frmManTransferenciaMesa.ShowModal
  finally
    FreeAndNil(frmManTransferenciaMesa);
  end;
end;

procedure TfrmManMapaMesaTouch.VenderOrcamento(pCancelar: Boolean);
var
  vContinuaFechamento: Boolean;
  vStatusOrc: string;
  vObjProduto: TProduto;
  vQtdeOrc: Currency;
begin
  vComanda := 0;
  try
    try
      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
      begin
        vOrcamento := UClassCupomFiscal.BuscaDadosComanda(StrToIntDef(edtNumero.Text, 0), 'D');
        vComanda := StrToIntDef(edtNumero.Text, 0);
      end
      else
        vOrcamento := StrToInt(edtNumero.Text);

      UClassCupomFiscal.AbrirQueryPesquisaOrcamento(vOrcamento);

      DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.First; //Posiciona no primeiro registro da tabela filtrada
      if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.RecordCount > 0) then
      begin
        //Alimento o número do orçamento
        FrmPrincipal.vNumeroOrcamento := vOrcamento;
        vStatusOrc := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString;

        //Pego valor de acrescimo ou desconto
        if ((DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_INDICADOR_DESCONTO.AsString <> EmptyStr) and
           (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency > 0))
        then
        begin
          vIndAcreDescOrcamento := 'D';
          vVlrAcreDescOrcamento := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency;
        end;

        if ((DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_INDICADOR_ACRESCIMO.AsString <> EmptyStr) and
           (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency > 0))
        then
        begin
          vIndAcreDescOrcamento := 'A';
          vVlrAcreDescOrcamento := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency;
        end;

        //Vendo os itens
        while not(DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Eof) do
        begin

          frmMensagemSistema.lblMensagem.Caption := 'Aguarde. ' +
                                                    sLineBreak +
                                                    'Registanto o item: ' + DMCupomFiscal.fdqryPESQUISA_ORCAMENTOPRD_DESCRICAO.AsString;
          frmMensagemSistema.lblMensagem.Refresh;

          //Retorna os dados do produto
          vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_PRODUTO.AsInteger);

          if vObjProduto.PrdUtilizarGrade = 'S' then
          begin
            if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency < 1) then
              vQtdeOrc := 1
            else
              vQtdeOrc := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency;
          end
          else
            vQtdeOrc := DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE.AsCurrency;

          FrmPrincipal.VenderProduto('',
                                     DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_PRODUTO.AsString,
                                     'S',
                                     vQtdeOrc,
                                     False,
                                     0,
                                     DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_COMANDA.AsInteger,
                                     DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR.AsInteger);

          //Aplica Desconto
          if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO.AsCurrency > 0) then
            FrmPrincipal.DescontoItemOrcamento(DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO.AsCurrency,
                                              (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                               DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));

          //Aplica Acrescimo
          if (DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO.AsCurrency > 0) then
            FrmPrincipal.AcrescimoItemOrcamento(DMCupomFiscal.fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO.AsCurrency,
                                               (UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger,
                                                DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) - 1));

          DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Next; //Proximo registro
        end;

        //Aplica Desconto cupom
        if (vIndAcreDescOrcamento = 'D') then
          UClassCupomFiscal.AcrescimoDescontoCupomFiscal('D', '$', vVlrAcreDescOrcamento);

        //Aplica Acrescimo cupom
        if (vIndAcreDescOrcamento = 'A') then
          UClassCupomFiscal.AcrescimoDescontoCupomFiscal('A', '$', vVlrAcreDescOrcamento);

        //Incluir comanda
        if not(pCancelar = True) then
        begin
          UClassCupomFiscal.IncluirCupomComanda(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                                vOrcamento,
                                                vComanda,
                                                vStatusOrc);
        end;

        //Cancelando a mesa
        if (pCancelar = True) then
        begin
          //Cancelo cupom
          FrmPrincipal.CancelarCupomFiscal(True);
          //se deu tudo certo eu passo o status do orcamento para importado
          UClassCupomFiscal.AlterarStatusOrcamento(frmManVendaOrcamento.vIDOrcamento, 'C', DMCupomFiscal.fdtrnsCupomFiscal);
          //Cancelo a movimetação dos itens da mesa
          UClassCupomFiscal.CancelarMovimentacaoOrcamento(frmManVendaOrcamento.vIDOrcamento);
        end;
      end;
    finally
      UClassCupomFiscal.FecharQueryPesquisaOrcamento();
      //if (pCancelar = False) then
        //keybd_event(VK_ESCAPE, 0, 0, 0);
    end;
  except
    UClassCupomFiscal.MostrarMensagem('Erro ao importar a Mesa/Comanda.');
  end;
end;

procedure TfrmManMapaMesaTouch.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', TConfiguracaoECF.GetInstance.ECFTempo_Atualizacao_Mesa));
end;


end.
