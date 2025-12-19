unit UManNotaFiscalInutilizada;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,

  cxGridLevel,
  cxGridDBTableView,
  cxGrid,
  JvBaseEdits, System.DateUtils, cxContainer, cxTextEdit, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, dxGDIPlusClasses,
  Vcl.Mask, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxImageComboBox, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManNotaFiscalInutilizada = class(TFrmManPadrao)
    pnlNFeCabecalho: TPanel;
    pnlInutilizacao: TPanel;
    lbl2: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    btnInutilizar: TBitBtn;
    edtModelo: TJvCalcEdit;
    edtSerie: TJvCalcEdit;
    edtNrInicial: TJvCalcEdit;
    edtNrFinal: TJvCalcEdit;
    edtAno: TJvCalcEdit;
    pnlDadosNFe: TPanel;
    Label1: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    btnConfNFe: TBitBtn;
    cxgrdNotasInutilizadas: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1NFEIN_MODELO: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_SERIE: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_NR_INICIAL: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_NR_FINAL: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_ANO: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_DT_LANCAMENTO: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_JUSTIFICATIVA: TcxGridDBColumn;
    cxGridDBTableView1NFEIN_USUARIO: TcxGridDBColumn;
    cxGridDBTableView1USU_NOME: TcxGridDBColumn;
    edtJustificativa: TcxTextEdit;
    edtAmbiente: TcxTextEdit;
    cxgrdbclmnNFEIN_STATUS: TcxGridDBColumn;
    btnEnviar: TBitBtn;
    procedure edtJustificativaKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnInutilizarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure InutilizarPendente();
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalInutilizada: TFrmManNotaFiscalInutilizada;
  vComponenteConfigurado, vStatusVerificado: Boolean;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassGlobal,
  UClassNotaFiscalEmitida, ULoadingNFe, UManEmpresa, UManNotaFiscalEmitida, UManLiberacaoSenha, UDMBase;

procedure TFrmManNotaFiscalInutilizada.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;

  if (ParametroAbertura.pString01 <> 'NFCE') then
  begin
    if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
      edtAmbiente.Text := 'PRODUÇÃO'
    else
    if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
      edtAmbiente.Text := 'HOMOLOGAÇÃO';
  end
  else
  begin
    if (TGlobal.GetInstance.EmpnWsAmbienteNFCe = 1) then
      edtAmbiente.Text := 'PRODUÇÃO'
    else
    if (TGlobal.GetInstance.EmpnWsAmbienteNFCe = 2) then
      edtAmbiente.Text := 'HOMOLOGAÇÃO';
  end;
end;

procedure TFrmManNotaFiscalInutilizada.btnEnviarClick(Sender: TObject);
begin
  inherited;
  InutilizarPendente;
end;

procedure TFrmManNotaFiscalInutilizada.btnFecharClick(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.FecharQueryNotasInutilizadas;
  Close;
end;

procedure TFrmManNotaFiscalInutilizada.btnInutilizarClick(Sender: TObject);
var
  i, vAmbiente, vUltimaNota: Integer;
  vAberturaNF: TParametro;
begin
  inherited;
  try
    vUltimaNota := 0;

    if (not(ValidarCampos(mensagem)))then
      raise Exception.Create(mensagem);

    vUltimaNota := UClassNotaFiscalEmitida.RetornaUltimoNumeroNF(edtModelo.Text, edtSerie.AsInteger);

    //Tela de Aguarde
    if (edtModelo.Text = '65') then
    begin
      if (edtNrFinal.AsInteger > vUltimaNota) then
      begin

        if (MessageDlg('NÚMERO a ser inutilizado é MAIOR que a última NFC-e. Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrNo) then
          Exit;

        if (Assigned(FrmManLiberacaoSenha)) then
          Exit;

        Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
        try
          if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManLiberacaoSenha);
        end;
      end;

      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Inutilizando NFC-e', 'I');
      vAmbiente := TGlobal.GetInstance.EmpnWsAmbienteNFCe;
    end
    else
    begin
      if (edtNrFinal.AsInteger > vUltimaNota) then
      begin

        if (MessageDlg('NÚMERO a ser inutilizado é MAIOR que a última NF-e. Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrNo) then
          Exit;

        if (Assigned(FrmManLiberacaoSenha)) then
          Exit;

        Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
        try
          if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManLiberacaoSenha);
        end;
      end;

      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Inutilizando NF-e', 'I');
      vAmbiente := TGlobal.GetInstance.EmpnWsAmbiente;
    end;

    try
      // Inutilizar NF-e
      UClassNotaFiscalEmitida.InutilizarNotasFiscais(edtSerie.AsInteger,
                                                     edtNrInicial.AsInteger,
                                                     edtNrFinal.AsInteger,
                                                     edtAno.AsInteger,
                                                     TGlobal.GetInstance.UsuId,
                                                     vAmbiente,
                                                     edtModelo.Text,
                                                     edtJustificativa.Text,
                                                     'D');

      //Deleto o nfc-e para liberar a pré-venda para outra transmissão
      if (edtModelo.Text = '65') then
      begin
        for i := edtNrInicial.AsInteger to edtNrFinal.AsInteger do
        begin
          vAberturaNF.pInteger01 := UClassNotaFiscalEmitida.RetornarIdNFCe(i, edtSerie.AsInteger);

          if (vAberturaNF.pInteger01 > 0) then
          begin
            try
              FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'E', vAberturaNF);
              UClassNotaFiscalEmitida.IniciarCadastro('E', vAberturaNF);
              UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
            finally
              FreeAndNil(FrmManNotaFiscalEmitida);
            end;
          end;
        end;
      end;
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AbrirQueryNotasInutilizadas(edtModelo.Text);
    end;
    ModalResult := mrOk;
    MessageDlg('Inutiização concluída com sucesso !!!', mtInformation, [mbOk], 0);

    //Quando vem do formulário de NFC-e
    if ParametroAbertura.pString02 <> EmptyStr then
    begin
      UClassNotaFiscalEmitida.RetornarPreVendaImporta(vAberturaNF.pInteger01);
      btnFecharClick(Self);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalInutilizada.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (ParametroAbertura.pString01 <> 'NFCE') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
   btnInutilizar.Enabled := (vComponenteConfigurado and imgVerde.Visible);
end;

procedure TFrmManNotaFiscalInutilizada.edtJustificativaKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManNotaFiscalInutilizada.FormShow(Sender: TObject);
begin
  inherited;
  vComponenteConfigurado := False;
  vStatusVerificado := False;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  btnCancelar.Visible  := False;
  btnCancelar.Enabled  := False;
  btnConfirmar.Visible := False;
  btnConfirmar.Enabled := False;
  btnFechar.Visible    := True;
  btnFechar.Enabled    := True;

  ModalResult := mrCancel;

  if (ParametroAbertura.pString01 <> 'NFCE') then
  begin
    if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
      edtAmbiente.Text := 'PRODUÇÃO'
    else
    if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
      edtAmbiente.Text := 'HOMOLOGAÇÃO';
  end
  else
  begin
    if (TGlobal.GetInstance.EmpnWsAmbienteNFCe = 1) then
      edtAmbiente.Text := 'PRODUÇÃO'
    else
    if (TGlobal.GetInstance.EmpnWsAmbienteNFCe = 2) then
      edtAmbiente.Text := 'HOMOLOGAÇÃO';
  end;

  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (ParametroAbertura.pString01 <> 'NFCE') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    if (not(vStatusVerificado)) then
      btnStatusClick(self);

    edtAno.Value := YearOf(Date);

    if (ParametroAbertura.pString01 <> 'NFCE') then
    begin
      edtModelo.Value := 55;
      edtSerie.Value := 1;
    end
    else
    begin
      edtModelo.Value := 65;
      edtSerie.Value := ParametroAbertura.pInteger02;

      if (ParametroAbertura.pInteger03 > 0) then
      begin
        edtNrInicial.Value := ParametroAbertura.pInteger03;
        edtNrFinal.Value := ParametroAbertura.pInteger03;
      end;

      if (ParametroAbertura.pString02 <> EmptyStr) then
      begin
        edtJustificativa.Text := ParametroAbertura.pString02;
        btnInutilizar.SetFocus;
      end
      else
        edtNrInicial.SetFocus;

      Self.Caption := 'Manutenção de NFC-e Inutilizadas';
      pnlNFeCabecalho.Caption := 'NFC-e - Nota Fiscal de Consumidor Eletrônica';
    end;

    // Abrir Query de Notas Inutilizadas
    UClassNotaFiscalEmitida.AbrirQueryNotasInutilizadas(edtModelo.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalInutilizada.InutilizarPendente;
var
  vAmbienteInu: Integer;
begin
  try
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Inutilizando NFC-e', 'I');
    // Grava notas inutilizadas no bd
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO.AsString = '65') then
      vAmbienteInu := TGlobal.GetInstance.EmpnWsAmbienteNFCe
    else
      vAmbienteInu := TGlobal.GetInstance.EmpnWsAmbiente;

    // Inutilizar NF-e
    UClassNotaFiscalEmitida.InutilizarNotasFiscais(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_SERIE.AsInteger,
                                                   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL.AsInteger,
                                                   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL.AsInteger,
                                                   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ANO.AsInteger,
                                                   TGlobal.GetInstance.UsuId,
                                                   vAmbienteInu,
                                                   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO.AsString,
                                                   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_JUSTIFICATIVA.AsString,
                                                   'T');
  finally
    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
    AbrirQueryNotasInutilizadas(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO.AsString);
  end;

  MessageDlg('Inutiização concluída com sucesso !!!', mtInformation, [mbOk], 0);
end;

function TFrmManNotaFiscalInutilizada.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO', edtAno.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtAno.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MODELO', edtModelo.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtModelo.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SERIE', edtSerie.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    edtSerie.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO INICIAL', edtNrInicial.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtNrInicial.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO FINAL', edtNrFinal.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtNrFinal.SetFocus;
    Result := False;
    Exit;
  end;
  if (edtNrInicial.AsInteger > edtNrFinal.AsInteger) then
  begin
    mensagem := 'NÚMERO INICIAL não pode ser maior que NÚMERO FINAL. VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtNrInicial.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'JUSTIFICATIVA', edtJustificativa.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtJustificativa.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.






