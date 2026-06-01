unit UMovRecebimento;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics,
  Data.DB, System.UITypes, cxGridCustomTableView,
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
  dxSkinsdxRibbonPainter, Winapi.Windows, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, UMovPadrao, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxProgressBar, Vcl.ToolWin,
  Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCheckBox,
  dxSkinWXI, dxUIAClasses;

type
  TFrmMovRecebimento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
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
    cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REC_BOLETO_ANTECIPADO: TcxGridDBColumn;
    btnPromissoria: TBitBtn;
    cxgrdCadastroDBTableView1REC_BOLETO: TcxGridDBColumn;
    N1: TMenuItem;
    DescartarJurosResduo1: TMenuItem;
    mniF8BoletoAvulso1: TMenuItem;
    ilRecebimento: TImageList;
    gridItensDBTableView1DADOS_BOLETO: TcxGridDBColumn;
    btnBoleto: TcxButton;
    btnReceber: TcxButton;
    grpSelecionados: TGroupBox;
    Label9: TLabel;
    lblQtCred_Selecionado: TLabel;
    Label11: TLabel;
    lblTotalCred_Selecionado: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    lblQtdeJuros_Selecionado: TLabel;
    lblTotalJuros_Selecionado: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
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
    procedure DescartarJurosResduo1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure mniF8BoletoAvulso1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1SelectionChanged(
      Sender: TcxCustomGridTableView);
    procedure FormActivate(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioBoletoAvulso();
    procedure AbrirFormularioBoletoConfig();
    procedure TotalizarSelecao;

    procedure ConfigurarGrid;
    procedure SetarPrimeiraLinhaGrid;
  public
    { Public declarations }
  end;

var
  FrmMovRecebimento: TFrmMovRecebimento;

implementation

{$R *.dfm}

uses UDMRecebimento, UClassRecebimento, UManRecebimento, UFtrRecebimento,
  UClassGlobal, UManLiberacaoSenha, UManDescartaValorRecebimento, UManGerarBoletosAvulso, UManConfigBoletoPadrao, UClassBoleto, UDMBoleto, UManRecebimentoConf, UDMBase, UClassCliente;

procedure TFrmMovRecebimento.AbrirFormularioBoletoAvulso;
begin
  try
    DMRecebimento.fdmtbBOLETO_AVULSO.Open;
    frmManGerarBoletosAvulso := TfrmManGerarBoletosAvulso.Create(Self, 'A', ParametroAbertura);
    frmManGerarBoletosAvulso.ShowModal;
  finally
    frmManGerarBoletosAvulso.Release;
    DMRecebimento.fdmtbBOLETO_AVULSO.Close;
  end;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRecebimento.AbrirFormularioBoletoConfig;
begin
  try
    frmManConfigBoletoPadrao := TfrmManConfigBoletoPadrao.Create(Self, 'A', ParametroAbertura);
    frmManConfigBoletoPadrao.ShowModal;
  finally
    frmManConfigBoletoPadrao.Release;
  end;
end;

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
  TotalizarSelecao;
end;

procedure TFrmMovRecebimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
//  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BL') then
//  begin
//    MessageDlg('Não é possível alterar recebimento vinculado a boleto bancário.', mtInformation, [mbYes], 0);
//    Exit;
//  end;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'BX') then
  begin
    MessageDlg('Não é possível alterar recebimento BAIXADO.', mtInformation, [mbYes], 0);
    Exit;
  end;

  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Não é possível alterar recebimento CANCELADO.', mtInformation, [mbYes], 0);
    Exit;
  end;

  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnBoletoClick(Sender: TObject);
begin
  if (btnBoleto.Enabled) then
  begin
    try
      if (DMboleto.fdqryLISTA_BOLETO_CONF.RecordCount > 1) then
      begin
        Application.CreateForm(TfrmManConfigBoletoPadrao, frmManConfigBoletoPadrao);
        try
          if (frmManConfigBoletoPadrao.ShowModal = mrOk) then
            UClassRecebimento.EmitirBoleto();
        finally
          FreeAndNil(frmManConfigBoletoPadrao);
        end;
      end
      else
        UClassRecebimento.EmitirBoleto();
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

procedure TFrmMovRecebimento.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManRecebimentoConf, frmManRecebimentoConf);
  try
    frmManRecebimentoConf.ShowModal;
  finally
    FreeAndNil(frmManRecebimentoConf);
  end;
  UClassRecebimento.AbrirQueryConf;

  ConfigurarGrid;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TFrmMovRecebimento.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    cxgrdCadastroDBTableView1.Controller.ClearSelection;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovRecebimento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString <> 'MANUAL') then
  begin
    if (MessageDlg('Recebimento foi gerado por ' + DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ORIGEM.AsString + '.' + sLineBreak +
               'Tem certeza que deseja Excluir o Recebimento?' , mtConfirmation, [mbNo, mbYes], 0) = mrNo)
    then
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrRecebimento.ShowModal;

  SetarPrimeiraLinhaGrid;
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

procedure TFrmMovRecebimento.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    cxgrdCadastroDBTableView1.DataController.SelectAll;
    TotalizarSelecao;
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

procedure TFrmMovRecebimento.btnReceberClick(Sender: TObject);
var
  vCliente: TCliente;
begin
  inherited;

  try
    vCliente := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
    if vCliente.CliStatus = 'I' then
    begin
       MessageDlg(' Cliente Inativo primeiro ATIVE para receber.', mtInformation, [mbOk], 0);
       Exit;
    end;
  finally
    FreeAndNIl(vCliente);
  end;

  try
    UClassRecebimento.VerificarSelecao('RECEBER', cxgrdCadastroDBTableView1);
    UClassRecebimento.IncluirBorderoRecebimentoNovo(cxgrdCadastroDBTableView1);
    DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
    cxgrdCadastroDBTableView1.Controller.ClearSelection;
    TotalizarSelecao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovRecebimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRecebimento.ConfigurarGrid;
begin
  cxgrdCadastroDBTableView1.BeginUpdate;
  try
    // Limpa ordenações anteriores e mantém grupos
    cxgrdCadastroDBTableView1.DataController.ClearSorting(True);

    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.GroupIndex := -1;
    cxgrdCadastroDBTableView1REC_DT_EMISSAO.GroupIndex := -1;
    cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.GroupIndex := -1;

    case DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_QUEBRAR.AsInteger of
      0: begin
           cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.GroupIndex := -1;
           cxgrdCadastroDBTableView1REC_DT_EMISSAO.GroupIndex := -1;
           cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.GroupIndex := -1;
         end;
      1: begin
           cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.GroupIndex := 0;
         end;
      2: begin
           cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1REC_DT_EMISSAO.GroupIndex := 0;
         end;
      3: begin
           cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.GroupIndex := 0;
         end;
    end;

    // Expandir ou recolher conforme configuração
    if (DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_EXPANDIR.AsString = 'S') then
      cxgrdCadastroDBTableView1.DataController.Groups.FullExpand
    else
      cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;

  finally
    cxgrdCadastroDBTableView1.EndUpdate;
    SetarPrimeiraLinhaGrid;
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
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1REC_DT_VENCIMENTO.Index] < Date))
  then
  begin
    try
      if not(StringToColor(DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_FONTE_DESTAQUE_COR.AsString) = clNone) then
        ACanvas.Canvas.Font.Color := StringToColor(DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_FONTE_DESTAQUE_COR.AsString)
      else
        ACanvas.Canvas.Font.Color := $000000B9;
    except
     ACanvas.Canvas.Font.Color := $000000B9;
    end;
  end;

  if ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB')
    or (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB'))
  then
    btnPromissoria.Enabled := True
  else
    btnPromissoria.Enabled := False;
end;

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1CustomDrawGroupCell(
  Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo;
  var ADone: Boolean);
var
  R: TRect;
  sCorFundo, sCorFonte: string;
begin
  // NEGRITO só na quebra
  ACanvas.Font.Style := [fsBold];

  sCorFundo := DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_FUNDO_QUEBRA_COR.AsString;
  sCorFonte := DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_FONTE_QUEBRA_COR.AsString;

  try
    // 1. Definição da Cor do Fundo
    if (sCorFundo <> '') and (UpperCase(sCorFundo) <> '536870911') and (sCorFundo <> '-1') then
      ACanvas.Brush.Color := StringToColor(sCorFundo)
    else
      ACanvas.Brush.Color := clBtnFace; // Cinza padrão do Windows

    ACanvas.Brush.Style := bsSolid;
    ACanvas.FillRect(AViewInfo.Bounds);

    // 2. Área com margem para o texto (evita encostar na borda)
    R := AViewInfo.Bounds;
    InflateRect(R, -20, 0);

    // 3. Definição da Cor do Texto
    if (sCorFonte <> '') and (UpperCase(sCorFonte) <> '536870911') and (sCorFonte <> '-1') then
      ACanvas.Font.Color := StringToColor(sCorFonte)
    else
      ACanvas.Font.Color := clBlack; // Garante leitura se não houver config

    // 4. Desenho do Texto (Centralizado verticalmente)
    DrawText(ACanvas.Handle,
             PChar(AViewInfo.Text),
             Length(AViewInfo.Text),
             R,
             DT_LEFT or DT_VCENTER or DT_SINGLELINE);

    ADone := True; // Avisa ao cxGrid que o desenho manual foi concluído
  except
    ADone := False; // Caso algo falhe, a grid usa o desenho padrão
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

procedure TFrmMovRecebimento.cxgrdCadastroDBTableView1SelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmMovRecebimento.DescartarJurosResduo1Click(Sender: TObject);
begin
  inherited;
  if ((DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger > 0) and
     (DMRecebimento.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PB'))
  then
  begin
    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if (FrmManLiberacaoSenha.ShowModal = mrOk) then
      begin
        try
          ParametroAbertura.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
          frmManDescartaValorRecebimento := TFrmManDescartaValorRecebimento.Create(Self, 'A', ParametroAbertura);
          FrmManDescartaValorRecebimento.ShowModal;
        finally
          FrmManDescartaValorRecebimento.Release;
        end;
      end;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
    DMRecebimento.fdqryLISTA_RECEBIMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  end;
end;

procedure TFrmMovRecebimento.FormActivate(Sender: TObject);
begin
  inherited;
  if (cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Active) and (Self.HelpContext = 999) then
  begin
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh;
    TotalizarSelecao;
    Self.HelpContext := 0;
  end;
end;

procedure TFrmMovRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecebimento.FecharQueryLista();
  UClassBoleto.FecharQueryConf;
  DMRecebimento.fdqryRECEBIMENTO_CONFIG.Close;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovRecebimento.FormDestroy(Sender: TObject);
begin
  inherited;
  DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) then
  begin
    btnBoletoClick(Self);
    Exit;
  end;
  if (key = VK_F9) then
  begin
    //btnPromissoriaClick(Self);
    btnReceber.Click;
    Exit;
  end;
  if (key = VK_F12) then
  begin
    DescartarJurosResduo1Click(Self);
    Exit;
  end;
end;

procedure TFrmMovRecebimento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Recebimento';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMRecebimento.fdqryLISTA_RECEBIMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrRecebimento, FrmFtrRecebimento);
  // Abrir a Query que apresenta os dados no GRID
  UClassRecebimento.AbrirQueryConf;
  UClassRecebimento.FecharQueryLista;
  UClassRecebimento.AbrirQueryLista();
  // Abrir tabela boleto padrao
  UClassBoleto.AbrirQueryConf;
  cxgrdcadastro.SetFocus;

  btnFiltrar.Enabled := (TGlobal.GetInstance.UsuFiltrarFinanceiro = 'S');

  ConfigurarGrid;
end;

procedure TFrmMovRecebimento.mniF8BoletoAvulso1Click(Sender: TObject);
begin
  inherited;
  AbrirFormularioBoletoAvulso;
end;

procedure TFrmMovRecebimento.SetarPrimeiraLinhaGrid;
begin
  cxgrdCadastroDBTableView1.BeginUpdate;

  try
    // Expandir ou recolher conforme configuração
    if (DMRecebimento.fdqryRECEBIMENTO_CONFIGRCO_EXPANDIR.AsString = 'S') then
      cxgrdCadastroDBTableView1.DataController.Groups.FullExpand
    else
      cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;

  finally
    cxgrdCadastroDBTableView1.EndUpdate;

    // 🔥 COLOCA EXATAMENTE AQUI (fora do BeginUpdate)
    with cxgrdCadastroDBTableView1 do
    begin
      DataController.GotoFirst;
      Controller.TopRowIndex := 0;
      Controller.FocusedRowIndex := 0;
    end;
  end;
end;

procedure TFrmMovRecebimento.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel, I: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  vValue, vTipo, vJuros, vValorJuros, vMulta, vDias: Variant;
begin
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  qtSel := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;

  if not(cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 1) then
  begin
    grpSelecionados.Visible := False;
    Exit;
  end;

  grpSelecionados.Visible := True;
  for I := 0 to cxgrdCadastroDBTableView1.Controller.SelectedRecordCount - 1 do
  begin
    vValue := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('FC_VALOR_ABERTO').Index];
    vTipo := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('REC_TIPO').Index];
    vJuros := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('REC_COBRAR_JUROS').Index];
    vValorJuros := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('JUROS_ABERTO').Index];
    vMulta := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('REC_VALOR_MULTA').Index];
    vDias := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex,
      cxgrdCadastroDBTableView1.GetColumnByFieldName('FC_DIAS_ATRASO').Index];

    if (vDias <= TGlobal.Getinstance.EmpcRecCarenciaDias) then
       vJuros := 'N';

    // Verificar se o titulo está selecionado
    if ((VarToStrDef(vTipo, '')) = 'CR') then
    begin
      inc(qtCredSelecionado);
      vlCredSelecionado := vlCredSelecionado + Currency(vValue);
    end
    else if ((VarToStrDef(vTipo, '')) = 'JR') then
    begin
      inc(qtJurosSelecionado);
      vlJurosSelecionado := vlJurosSelecionado + Currency(vValue);
    end
    else
    // if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'DP') then
    begin
      if (Currency(vValue) > (Currency(vValorJuros) + iif(Integer(vDias) > 0, Currency(vMulta), 0))) then
      begin
        inc(qtRecSelecionado);
        if (VarToStrDef(vJuros, 'N') = 'S') then
          vlRecSelecionado := vlRecSelecionado + Currency(vValue) - Currency(vValorJuros) - iif(Integer(vDias) > 0, Currency(vMulta), 0)
        else
          vlRecSelecionado := vlRecSelecionado + Currency(vValue);

        if (VarToStrDef(vJuros, 'N') = 'S') and (Currency(vValorJuros) + iif(Integer(vDias) > 0, Currency(vMulta), 0) > 0) then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + Currency(vValorJuros) + iif(Integer(vDias) > 0, Currency(vMulta), 0);
        end
      end
      else
      begin
        inc(qtJurosSelecionado);
        vlJurosSelecionado := vlJurosSelecionado + Currency(vValue);
      end;
    end;

    inc(qtSel);
  end;

  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtSel) + '     -     VALOR:   ' +
    FormatFloat('#,###,##0.00', vlRecSelecionado + vlJurosSelecionado + vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);

end;

end.
