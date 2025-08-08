unit UManConhecimentoTranspInutilizado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  dxGDIPlusClasses, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, DateUtils,
  cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter;

type
  TFrmManConhecimentoTranspInutilizado = class(TFrmManPadrao)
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
    edtJustificativa: TcxTextEdit;
    pnlDadosNFe: TPanel;
    Label1: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    btnConfNFe: TBitBtn;
    edtAmbiente: TcxTextEdit;
    cxgrdCTeInutilizado: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1CTIN_MODELO: TcxGridDBColumn;
    cxGridDBTableView1CTIN_SERIE: TcxGridDBColumn;
    cxGridDBTableView1CTIN_NR_INICIAL: TcxGridDBColumn;
    cxGridDBTableView1CTIN_NR_FINAL: TcxGridDBColumn;
    cxGridDBTableView1CTIN_JUSTIFICATIVA: TcxGridDBColumn;
    cxGridDBTableView1CTIN_USUARIO: TcxGridDBColumn;
    cxGridDBTableView1CTIN_ANO: TcxGridDBColumn;
    cxGridDBTableView1CTIN_PROTOCOLO: TcxGridDBColumn;
    cxGridDBTableView1CTIN_DATA_HORA_INUT: TcxGridDBColumn;
    cxGridDBTableView1CTIN_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CTIN_COD_RETORNO: TcxGridDBColumn;
    cxGridDBTableView1CTIN_MSG_RETORNO: TcxGridDBColumn;
    cxGridDBTableView1USU_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnInutilizarClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManConhecimentoTranspInutilizado: TFrmManConhecimentoTranspInutilizado;
  vComponenteConfigurado, vStatusVerificado: Boolean;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCTE, ULoadingNFe, UDMCTe, UManEmpresa,
  UClassConhecimentoTransp, UDMConhecimentoTransporte, UDMBase;

procedure TFrmManConhecimentoTranspInutilizado.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  UClassConhecimentoTransp.FecharQueryCTeInutilizados;
  Self.Close;
end;

procedure TFrmManConhecimentoTranspInutilizado.btnConfNFeClick(Sender: TObject);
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
  if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
    edtAmbiente.Text := 'PRODUÇÃO'
  else
  if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
    edtAmbiente.Text := 'HOMOLOGAÇÃO';
end;

procedure TFrmManConhecimentoTranspInutilizado.btnInutilizarClick(
  Sender: TObject);
var
  vNumeroNF, vNrFinal: integer;
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))then
      raise Exception.Create(mensagem);

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Inutilizando CT-e', 'I')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Inutilizando CT-e');

    try
      // Inutilizar NF-e
      UClassCTe.InutilizarConhecimentos(edtSerie.AsInteger,
                                                       edtNrInicial.AsInteger,
                                                       edtNrFinal.AsInteger,
                                                       edtAno.AsInteger,
                                                       TGlobal.GetInstance.UsuId,
                                                       edtModelo.Text,
                                                       edtJustificativa.Text);
      // Grava notas inutilizadas no bd (SE FOREM INUTILIZADAS) VERIFICAR ESSA CONDIÇÃO
      UClassConhecimentoTransp.IncluirSequenciaCTeInutilizados(TGlobal.GetInstance.EmpnWsAmbiente,
                                                                  edtSerie.AsInteger,
                                                                  edtNrInicial.AsInteger,
                                                                  edtNrFinal.AsInteger,
                                                                  edtAno.AsInteger,
                                                                  DMCTe.ACBrCTe.WebServices.Inutilizacao.cStat,
                                                                  edtModelo.Text,
                                                                  DMCTe.ACBrCTe.WebServices.Inutilizacao.Protocolo,
                                                                  DMCTe.ACBrCTe.WebServices.Inutilizacao.xMotivo,
                                                                  edtJustificativa.Text,
                                                                  DMCTe.ACBrCTe.WebServices.Inutilizacao.XML_procInutCTe,
                                                                  DMCTe.ACBrCTe.WebServices.Inutilizacao.dhRecbto);
      if (DMCTe.ACBrCTe.WebServices.Inutilizacao.cStat = 102) OR (DMCTe.ACBrCTe.WebServices.Inutilizacao.cStat = 563) then
      begin
        // Incluir Notas Fiscais Inutilizadas
//        vNumeroNF := edtNrInicial.AsInteger;
//        vNrFinal   := edtNrFinal.AsInteger;
//        while (vNumeroNF <= vNrFinal) do
//        begin
//          UClassConhecimentoTransp.IncluirCTeInutilizado(edtModelo.Text, edtSerie.AsInteger, vNumeroNF, TGlobal.GetInstance.EmpnWsAmbiente);
//          vNumeroNF := vNumeroNF + 1;
//        end;
      end;
    finally
      DMCTe.ACBrCTe.WebServices.Inutilizacao.Clear;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      UClassConhecimentoTransp.AbrirQueryCTeInutilizados;
    end;
    MessageDlg('INUTILIZAÇÃO CONCLUÍDA COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspInutilizado.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTe;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Verificando disponibilidade do SEFAZ', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Verificando disponibilidade do SEFAZ');

    try
      imgVerde.Visible := UClassCTe.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMCTe.ACBrCTe.WebServices.StatusServico.xMotivo);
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

procedure TFrmManConhecimentoTranspInutilizado.FormShow(Sender: TObject);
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
  if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
    edtAmbiente.Text := 'PRODUÇÃO'
  else
  if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
    edtAmbiente.Text := 'HOMOLOGAÇÃO';
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassCTE.ConfigurarComponenteCTe;

    if (not(vStatusVerificado)) then
      btnStatus.Click();

    // Abrir Query de Notas Inutilizadas
    UClassConhecimentoTransp.AbrirQueryCTeInutilizados();

    edtAno.Value := YearOf(Date);
    edtModelo.Value := TGlobal.GetInstance.EmpnModeloCTe;
    edtSerie.Value := 1;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManConhecimentoTranspInutilizado.ValidarCampos(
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
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SERIE', edtSerie.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtSerie.SetFocus;
    Result := False;
    Exit;
  end;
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
    mensagem := 'NÚMERO INICIAL não pode ser maior que NÙMERO FINAL. VERIFIQUE!';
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
