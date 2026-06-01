unit UManCupomExpresso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalc, cxCustomData, Data.DB, cxDBData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxImage, cxLabel, cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridCustomTableView, cxGridDBLayoutView, cxGridCustomView,
  cxGridCustomLayoutView, cxGrid, cxGridTableView, cxGridDBTableView,
  cxGroupBox, cxRadioGroup, cxImageComboBox, Vcl.DBCtrls, dxGDIPlusClasses,
  cxCheckBox, dxBarBuiltInMenu, cxPC;

type
  TfrmManCupomExpresso = class(TFrmManPadrao)

    grpInformacoes: TGroupBox;
    lbl1: TLabel;
    pnlItens: TPanel;
    grpItens: TGroupBox;
    pnlTopo: TPanel;
    pnlValores: TPanel;
    lbl2: TLabel;
    edtValor: TcxCalcEdit;
    grpOpcoes: TGroupBox;
    rdMaiorEstoque: TRadioButton;
    rdPrecoAproximado: TRadioButton;
    rdAleatorio: TRadioButton;
    btnGerarCupom: TcxButton;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn;
    gridItensDBTableView1ORCI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensLevel1: TcxGridLevel;
    gridItensDBTableView1CE_ORIGEM: TcxGridDBColumn;
    tmrIniciar: TTimer;
    btnAlterarProduto: TcxButton;
    cxgrdbclmnItensDBTableView1CE_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1CE_PRECO_PRODUTO: TcxGridDBColumn;
    pnlFiltro: TPanel;
    cbbFiltro: TcxComboBox;
    chkTodaParte: TcxCheckBox;
    edtPesquisaRapida: TcxTextEdit;
    btnConfigura: TcxButton;
    grpStatusSefaz: TGroupBox;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    dbrdEMPN_GERAL_FORMA_EMISSAO_NFCE: TDBRadioGroup;
    pnlFormaPagto: TPanel;
    cxgrdFormasPgto: TcxGrid;
    cxgrdblytvwFormasPgto: TcxGridDBLayoutView;
    cxgrdblytvwtmFormasPgtoFPG_IMAGEM: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmFormasPgtoFPG_DESCRICAO: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmFormasPgtoFPG_ID: TcxGridDBLayoutViewItem;
    dxlytgrp1: TdxLayoutGroup;
    cxgrdlytmFormasPgtoLayoutItem2: TcxGridLayoutItem;
    cxgrdlytmFormasPgtoLayoutItem5: TcxGridLayoutItem;
    cxgrdlytmFormasPgtoLayoutItem1: TcxGridLayoutItem;
    cxgrdlvl2: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure cxgrdblytvwFormasPgtoCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnGerarCupomClick(Sender: TObject);
    procedure cxgrdblytvwFormasPgtoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdblytvwFormasPgtoCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure gridItensDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure tmrIniciarTimer(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);

  private
    { Private declarations }
    procedure GerarCupomExpresso;
    procedure SelecionarFormaPgto(var Key: Word; Shift: TShiftState);

    function GerarNotaFiscal: Integer;

    procedure AbrirManutencaoProduto;
    procedure NovoCupomExpresso;
    procedure AjustarQuadradosPagamento(AColunas, ALinhas: Integer);

    var
      vPodeFechar: Boolean;
      vFormaPgto: integer;
  public
    { Public declarations }
  end;

var
  frmManCupomExpresso: TfrmManCupomExpresso;

implementation

uses
  UDMBase, UDMCupomExpresso, UClassCupomExpresso, UDMNFCe, UClassGlobal, UClassNotaFiscalEmitida, ULoadingNFe, UManNotaFiscalEmitida,
  UCadECF, UClassEmpresa, UManProduto, UClassRegistroUtilizado;

{$R *.dfm}

{ TfrmManCupomExpresso }


procedure TfrmManCupomExpresso.AbrirManutencaoProduto;
var
  vAberturaProduto: TParametro;
begin
  vAberturaProduto.pInteger01 := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO.AsString);
  end;
end;


procedure TfrmManCupomExpresso.AjustarQuadradosPagamento(AColunas,
  ALinhas: Integer);
var
  W, H: Integer;
  LarguraItem, AlturaItem: Integer;
begin
  if (cxgrdFormasPgto.ClientWidth <= 0) or (cxgrdFormasPgto.ClientHeight <= 0) then
    Exit;

  if AColunas < 1 then
    AColunas := 3;

  if ALinhas < 1 then
    ALinhas := 3;

  W := cxgrdFormasPgto.ClientWidth - 40;
  H := cxgrdFormasPgto.ClientHeight - 40;

  LarguraItem := W div AColunas;
  AlturaItem  := H div ALinhas;

  cxgrdblytvwFormasPgto.BeginUpdate;
  try
    cxgrdblytvwFormasPgto.OptionsView.MaxColumnCount := AColunas;
    cxgrdblytvwFormasPgto.OptionsView.MaxRowCount := ALinhas;

    cxgrdblytvwFormasPgto.OptionsView.RecordSize.Width := LarguraItem;
    cxgrdblytvwFormasPgto.OptionsView.RecordSize.Height := AlturaItem;
  finally
    cxgrdblytvwFormasPgto.EndUpdate;
  end;
end;

procedure TfrmManCupomExpresso.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoProduto;
end;

procedure TfrmManCupomExpresso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManCupomExpresso.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmCadECF, frmCadECF);
  try
    frmCadECF.ShowModal;
  finally
    FreeAndNil(frmCadECF);
    CarregarConfiguracaoNFCe;
  end;

  AjustarQuadradosPagamento(DMNFCe.fdqryTB_NFCeECF_PGTO_TOUCH_COLUNA.AsInteger,
                            DMNFCe.fdqryTB_NFCeECF_PGTO_TOUCH_LINHA.AsInteger);
end;

procedure TfrmManCupomExpresso.btnConfirmarClick(Sender: TObject);
begin
  //inherited;

  if not(edtValor.Value > 0) then
  begin
    edtValor.SetFocus;
    Application.MessageBox('VALOR DO CUPOM não pode ser vazio.', 'Atenção', MB_OK or MB_ICONWARNING);
    exit;
  end;

  if not(vFormaPgto > 0) then
  begin
    cxgrdFormasPgto.SetFocus;
    Application.MessageBox('Caro usuário você não escolheu a FORMA DE PAGAMENTO. Escolha e tente novamente.', 'Atenção', MB_OK or MB_ICONWARNING);
    exit;
  end;

  edtValor.Enabled := False;
  cxgrdFormasPgto.Enabled := False;

  if (GerarNotaFiscal > 0) then
  begin
    if ParametroAbertura.pInteger01 > 0 then
    begin
      inherited;
      ModalResult := mrOk;
      Self.Close;
    end
    else
      NovoCupomExpresso;
  end;
end;

procedure TfrmManCupomExpresso.btnFecharClick(Sender: TObject);
begin
  inherited;
  // BUG #7 corrigido: usa 'is' em vez de comparar ClassName por string,
  // alem de verificar se Parent esta atribuido.
  try
    if Assigned(Self.Parent) and (Self.Parent is TcxTabSheet) then
    begin
      keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
      keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
    end
    else
      Close;
  except
    Close;
  end;
end;

procedure TfrmManCupomExpresso.btnGerarCupomClick(Sender: TObject);
begin
  inherited;
  ConstruiSplash('Aguarde! Escolhendo os itens... ', 'V', False);
  try
    GerarCupomExpresso;
  finally
    DestruirSplash;
  end;
end;

procedure TfrmManCupomExpresso.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
    finally
      vStatusVerificado := True;
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
    end;
  end;
end;

procedure TfrmManCupomExpresso.cxgrdblytvwFormasPgtoCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  K: Word;
begin
  inherited;
  AHandled := True;
  K := VK_RETURN;
  SelecionarFormaPgto(K, []);
end;

procedure TfrmManCupomExpresso.cxgrdblytvwFormasPgtoCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  K: Word;
begin
  inherited;
  AHandled := True;
  K := VK_RETURN;
  SelecionarFormaPgto(K, []);
end;

procedure TfrmManCupomExpresso.cxgrdblytvwFormasPgtoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  AView: TcxGridDBLayoutView;
begin
  SelecionarFormaPgto(Key, Shift);

  AView := cxgrdFormasPgto.FocusedView as TcxGridDBLayoutView;

  if AView = nil then
    Exit;

  if AView.Controller.FocusedItemIndex < 0 then
    Exit;

  case Key of
    VK_RIGHT:
      begin
        if AView.Controller.FocusedItemIndex < AView.ItemCount - 1 then
          AView.Controller.FocusedItemIndex :=
            AView.Controller.FocusedItemIndex + 1;
        //Key := 0;
      end;

    VK_LEFT:
      begin
        if AView.Controller.FocusedItemIndex > 0 then
          AView.Controller.FocusedItemIndex :=
            AView.Controller.FocusedItemIndex - 1;
        //Key := 0;
      end;
  end;
end;

procedure TfrmManCupomExpresso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Gravar Grid
  if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

  gridItensDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  TCupomExpresso.FecharTabelas;
end;

procedure TfrmManCupomExpresso.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F3 then
  begin
    AbrirManutencaoProduto;
    Exit;
  end
  else
  if key = VK_F6 then
  begin
    GerarCupomExpresso;
    Exit;
  end
  else
  if key = VK_F7 then
  begin
    rdMaiorEstoque.Checked := True;
    Exit;
  end
  else
  if key = VK_F8 then
  begin
    rdPrecoAproximado.Checked := True;
    Exit;
  end
  else
  if key = VK_F9 then
  begin
    rdAleatorio.Checked := True;
    Exit;
  end;
end;

procedure TfrmManCupomExpresso.FormShow(Sender: TObject);
begin
  Acao := 'I';
  inherited;

  vFormaPgto := 0;

  // Carregar Configuração do grid
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    gridItensDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  //Carrega Configuração do NFC-e
  UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

  TCupomExpresso.AbrirListaFormaPagto;

  ParametroAbertura.pString01 := 'NFCE';

  if (ParametroAbertura.pCurrency01 > 0) then
  begin
    edtValor.Value := ParametroAbertura.pCurrency01;
    edtValor.Enabled := False;
  end
  else
    edtValor.SetFocus;

  tmrIniciar.Enabled := True;

  AjustarQuadradosPagamento(DMNFCe.fdqryTB_NFCeECF_PGTO_TOUCH_COLUNA.AsInteger,
                            DMNFCe.fdqryTB_NFCeECF_PGTO_TOUCH_LINHA.AsInteger);
end;

procedure TfrmManCupomExpresso.GerarCupomExpresso;
var
  vModo: TCupomExpresso.TModoSelecaoProduto;
begin
  if not (edtValor.Value > 0) then
  begin
    edtValor.SetFocus;
    Application.MessageBox('VALOR DO CUPOM não pode ser vazio.', 'Atenção', MB_OK or MB_ICONWARNING);
    Exit;
  end;

  if rdMaiorEstoque.Checked then
    vModo := TCupomExpresso.TModoSelecaoProduto.spEstoque
  else
  if rdPrecoAproximado.Checked then
    vModo := TCupomExpresso.TModoSelecaoProduto.spPrecoAproximado
  else
    vModo := TCupomExpresso.TModoSelecaoProduto.spAleatorio;

  TCupomExpresso.MontarCupomExpresso(
    edtValor.Value,
    vModo,
    ParametroAbertura.pInteger01,
    ParametroAbertura.pString01
  );
end;

function TfrmManCupomExpresso.GerarNotaFiscal: Integer;
var
  AParam: TParametrosNotaFiscal;
  vIdNota: Integer;
  vAberturaNF: TParametro;
begin
  Result := 0;

  AParam.ANFCe     := ParametroAbertura.pString01;
  AParam.ASerie    := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
  AParam.AAcaoNota := 'I';
  AParam.ALote     := '';
  AParam.AEmpresa  := TGlobal.GetInstance.EmpId;
  AParam.AID       :=  ParametroAbertura.pInteger01;
  AParam.AVendedor :=  ParametroAbertura.pInteger02;

  try
    vIdNota := TCupomExpresso.GerarNotaFiscal(AParam);

    try
      if (vIdNota > 0) then
      begin
        try
          //Carrega configuração nfc-e
          UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

          vAberturaNF.pInteger01 := vIdNota;

          FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', vAberturaNF);

          UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);

          FrmManNotaFiscalEmitida.btnGerarClick(nil);
        finally
          FrmManNotaFiscalEmitida.Release;

          if not(FrmLoadingNFe = nil) then
            FrmLoadingNFe.Close;

          FreeAndNil(FrmLoadingNFe);
        end;

      end;

      //Incluir comanda
      UClassNotaFiscalEmitida.IncluirNFCePreVenda(vIdNota,
                                                  ParametroAbertura.pInteger01,
                                                  0,
                                                  'F');

      Result := vIdNota;
    finally
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;

  except
    on E: Exception do
      ShowMessage('Erro ao gerar nota: ' + E.Message);
  end;
end;

procedure TfrmManCupomExpresso.gridItensDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if not(ParametroAbertura.pString01 = EmptyStr) then
  begin
    if not(AViewInfo.GridRecord.Values[gridItensDBTableView1CE_ORIGEM.Index] = 'GERADO') then
      ACanvas.Canvas.Font.Color := clGreen
    else
      ACanvas.Canvas.Font.Color := clBlack;
  end;
end;

procedure TfrmManCupomExpresso.NovoCupomExpresso;
begin
  TCupomExpresso.FecharTabelas;
  TCupomExpresso.AbrirListaFormaPagto;

  vFormaPgto := 0;
  edtValor.Value := 0;
  edtValor.Enabled := True;
  cxgrdFormasPgto.Enabled := True;

  edtValor.SetFocus;
end;

procedure TfrmManCupomExpresso.SelecionarFormaPgto(var Key: Word; Shift: TShiftState);
begin
  try
    if (Key = VK_RETURN) then
    begin
      if (DMCupomExpresso.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = EmptyStr) then
        Exit;

      if not (edtValor.Value > 0) then
      begin
        edtValor.SetFocus;
        Application.MessageBox('VALOR DO CUPOM não pode ser vazio.', 'Atenção', MB_OK or MB_ICONWARNING);
        Exit;
      end;

      vFormaPgto := DMCupomExpresso.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger;

      ConstruiSplash('Aguarde! Escolhendo os itens... ', 'V', False);
      try
        GerarCupomExpresso;
      finally
        DestruirSplash;
      end;

      Key := 0;
    end;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManCupomExpresso.tmrIniciarTimer(Sender: TObject);
var
  pAberturaEmpresa: TParametro;
begin
  inherited;
  if (tmrIniciar.Enabled = True) then
  begin
    tmrIniciar.Enabled := False;

    if (TGlobal.GetInstance.EmpNFCeSerie > 0) then
    begin
      grpStatusSefaz.Visible := True;

      btnStatusClick(Self); //Verifico disponibilidade do sefaz

      //Abir configuração empresa
      pAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
      UClassEmpresa.AbrirQueryConfNFe(pAberturaEmpresa);

      Self.WindowState := TWindowState.wsMaximized;
    end
    else
    begin
      grpStatusSefaz.Visible := False;
    end;
  end;


end;

end.
