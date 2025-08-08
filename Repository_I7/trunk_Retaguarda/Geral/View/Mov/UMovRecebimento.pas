unit UMovRecebimento;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics,

  Data.DB,
  cxGridCustomTableView,
  cxGridDBTableView, Vcl.StdCtrls, Vcl.ExtCtrls, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, Vcl.Imaging.jpeg, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, UCadBoletoConf, UntPesquisar, UClassBoleto, UDMBoleto,
  UManBoletoEmitir, UClassFormaPagto, cxCheckBox;

type
  TFrmMovRecebimento = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    iRecebimento: TImageList;
    lblAberto: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    img2: TImage;
    img3: TImage;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    Image4: TImage;
    Image1: TImage;
    Label4: TLabel;
    img1: TImage;
    lbl7: TLabel;
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DATA_ULT_REC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1JUROS_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    btnBoleto: TBitBtn;
    cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn;
    img8: TImage;
    lbl8: TLabel;
    cxgrdCadastroDBTableView1REC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_BOLETO_ANTECIPADO: TcxGridDBColumn;
    btnPromissoria: TBitBtn;
    cxgrdCadastroDBTableView1REC_BOLETO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_FORMA_PAGTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CTAC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CTAC_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CTAC_DIGITO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CTAC_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CTAC_DIGITO_CONTA: TcxGridDBColumn;
    N1: TMenuItem;
    Atualizarplanodecontasrecebimentos1: TMenuItem;
    ConfiguraodeBoletos1: TMenuItem;
    cxgrdCadastroDBTableView1REC_SISTEMA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_AVALISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AVA_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FC_VALOR_PAGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CESSAO_TITULO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnBoletoClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnPromissoriaClick(Sender: TObject);
    procedure Atualizarplanodecontasrecebimentos1Click(Sender: TObject);
    procedure ConfiguraodeBoletos1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovRecebimento: TFrmMovRecebimento;

implementation

{$R *.dfm}

uses UDMRecebimento, UClassRecebimento, UManRecebimento, UFtrRecebimento,
  UClassGlobal;

procedure TFrmMovRecebimento.AbrirFormularioManutencao;
begin
  if (DMRecebimento.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecebimento.Atualizarplanodecontasrecebimentos1Click(
  Sender: TObject);
begin
  inherited;
  // Metodo para lançar movimentção do plano de contas para recebimentos Vazios
  try
    if (MessageDlg('Tem certeza que deseja atualizar Movimentos no Plano de contas', mtConfirmation, mbYesNo, 0) = mrYes) then
      UClassRecebimento.AtualizarPlanoContasRecebimento();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecebimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BL') then
  begin
    MessageDlg('Não é possível alterar recebimento vinculado a boleto bancário', mtInformation, [mbYes], 0);
    Exit;
  end;

  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnBoletoClick(Sender: TObject);
var
  vBoletoConf: Integer;
  vFormaPagto: TFormaPagto;
begin
  if (btnBoleto.Enabled) then
  begin
    vBoletoConf := 0;
    try
      Application.CreateForm(TFrmManBoletoEmitir, FrmManBoletoEmitir);
      try
        FrmManBoletoEmitir.vValidarConta := True;
        FrmManBoletoEmitir.vContaFormaPagto := DMRecebimento.fdqryLISTA_RECEBIMENTOFPG_BOLETO_CONF.AsInteger;
        vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_FORMA_PAGTO.AsInteger);
        try
          if (vFormaPagto.FpgEspecieMoeda <> 'BL') then
          begin
            if (MessageDlg('Forma de Pagamento do recebimento não esta configurado como Boleto. Tem certeza que deseja emitir boleto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
              exit;
          end;
        finally
          FreeAndNil(vFormaPagto);
        end;

        if (FrmManBoletoEmitir.ShowModal = mrOk) then
          vBoletoConf := FrmManBoletoEmitir.vConta;
      finally
        FrmManBoletoEmitir.Release;
      end;

      if (vBoletoConf > 0) then
        UClassRecebimento.EmitirBoleto(vBoletoConf);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmMovRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel cancelar Recebimento com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString <> 'MANUAL') then
  begin
    if (MessageDlg('Recebimento foi gerado por ' + DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString + '.' + sLineBreak +
               'Tem certeza que deseja Excluir o Recebimento?' , mtConfirmation, [mbNo, mbYes], 0) = mrNo) then
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecebimento.ShowModal;
end;

procedure TFrmMovRecebimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_RECEBIMENTO', 'rec_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecebimento.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  UClassRecebimento.ImprimirPromissoriasRazao(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger);
end;

procedure TFrmMovRecebimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.ConfiguraodeBoletos1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
  try
    FrmCadBoletoConf.ShowModal;
  finally
    FreeAndNil(FrmCadBoletoConf);
  end;
end;

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'AB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'PB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_STATUS.Index] = 'BL'))
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.Index] < Date))then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnBoleto.Enabled := ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR')) or
                       ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BL') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR')) or
                       ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB') and (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString <> 'CR'));
end;

procedure TFrmMovRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecebimento.FecharQueryLista();
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrRecebimento);
  FrmMovRecebimento.Release;
  FrmMovRecebimento := nil;
end;

procedure TFrmMovRecebimento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Recebimento';
  inherited;
  Self.Height := 600;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecebimento, FrmFtrRecebimento);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecebimento.FecharQueryLista;
  UClassRecebimento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
