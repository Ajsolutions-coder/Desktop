unit UManSequencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons, dxLayoutContainer,
  dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData, cxImageComboBox,
  cxCalc, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxButtonEdit, cxContainer,
  cxTextEdit, cxImage, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses,
  Vcl.Buttons, dxBarBuiltInMenu, JvExStdCtrls, JvCombobox, cxPC;

type
  TFrmManSequencia = class(TFrmManPadrao)
    cxstylAlterar: TcxStyle;
    pnlPesquisa: TPanel;
    edtPesquisa: TcxTextEdit;
    pnlNotas: TPanel;
    pnlGrid: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEQ_EMPRESA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEQ_TABELA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEQ_SEQUENCIAL: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnAtualizar: TcxButton;
    pnlTopoNFe: TPanel;
    grpNFe: TGroupBox;
    btnExcluirSequencia: TSpeedButton;
    btnIncluirSequencia: TSpeedButton;
    Label35: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label54: TLabel;
    pnlSequenciaNumeros: TPanel;
    cxgrdSequenciaNumeracao: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbtblvw2NFN_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbtblvw2NFN_MODELO: TcxGridDBColumn;
    cxgrdbtblvw2NFN_SERIE: TcxGridDBColumn;
    cxgrdbtblvw2NFN_NUMERO: TcxGridDBColumn;
    cxgrdbtblvw2NFN_AMBIENTE: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    edtSerie: TcxTextEdit;
    edtNumero: TcxTextEdit;
    cbbAmbiente: TJvComboBox;
    cbbModelo: TJvComboBox;
    pnlTopo2: TPanel;
    grpMDFe: TGroupBox;
    btnExcluirNumeoMDFe: TSpeedButton;
    btnIncluirNumeroMDFe: TSpeedButton;
    Label78: TLabel;
    Label79: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    Panel2: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1MEN_MANIFESTO: TcxGridDBColumn;
    cxGridDBTableView1MEN_MODELO: TcxGridDBColumn;
    cxGridDBTableView1MEN_SERIE: TcxGridDBColumn;
    cxGridDBTableView1MEN_NUMERO: TcxGridDBColumn;
    cxGridDBTableView1MEN_AMBIENTE: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    edtModeloMDFe: TcxTextEdit;
    edtSerieMDFe: TcxTextEdit;
    edtNumeroMDFe: TcxTextEdit;
    cbbAmbienteMDFe: TJvComboBox;
    grpCTe: TGroupBox;
    btnExcluirNumeroCTe: TSpeedButton;
    btnIncluirNumeroCTe: TSpeedButton;
    Label93: TLabel;
    Label94: TLabel;
    Label95: TLabel;
    Label96: TLabel;
    Panel4: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2CTN_NOTA_FISCAL: TcxGridDBColumn;
    cxGridDBTableView2CTN_MODELO: TcxGridDBColumn;
    cxGridDBTableView2CTN_SERIE: TcxGridDBColumn;
    cxGridDBTableView2CTN_NUMERO: TcxGridDBColumn;
    cxGridDBTableView2CTN_AMBIENTE: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    edtSerieCTe: TcxTextEdit;
    edtNumeroCTe: TcxTextEdit;
    cbbAmbienteCTe: TJvComboBox;
    cbbModeloCte: TJvComboBox;
    grpNFSe: TGroupBox;
    btnExcluirNumNFSe: TSpeedButton;
    btnIncluirNumNFSe: TSpeedButton;
    Label130: TLabel;
    Label132: TLabel;
    Label133: TLabel;
    Panel3: TPanel;
    cxgrdNFSe: TcxGrid;
    cxgrdbtblvwNFSe: TcxGridDBTableView;
    cxgrdbtblvwNFSeNSN_NOTA_SERVICO: TcxGridDBColumn;
    cxgrdbtblvwNFSeNSN_SERIE: TcxGridDBColumn;
    cxgrdbtblvwNFSeNSN_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwNFSeNSN_AMBIENTE: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    edtSerieNFSe: TcxTextEdit;
    edtNumeroNFSe: TcxTextEdit;
    cbbAmbienteNFSe: TJvComboBox;
    btnAtualizarNFe: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1SEQ_SEQUENCIALPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure edtPesquisaPropertiesEditValueChanged(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAtualizarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnAtualizarNFeClick(Sender: TObject);
    procedure cxgrdbtblvw2CustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure btnIncluirSequenciaClick(Sender: TObject);
    procedure btnExcluirSequenciaClick(Sender: TObject);
    procedure btnIncluirNumNFSeClick(Sender: TObject);
    procedure btnExcluirNumNFSeClick(Sender: TObject);
  private
    { Private declarations }
    procedure BuscarID;

  public
    { Public declarations }
  end;
  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmManSequencia: TFrmManSequencia;

implementation

{$R *.dfm}

uses UDMSequencia, UClassSequencia, UClassGlobal, UDMBase, UClassAuditoria,
  UClassEmpresa, UDMEmpresa;

procedure TFrmManSequencia.btnAtualizarClick(Sender: TObject);
begin
  inherited;
  ConstruiSplash('Aguarde... Atualizando sequenciais do sistema.', 'V');
  try
    UClassSequencia.SincronizarTodosSequenciais;
  finally
    DestruirSplash;
  end;

//select max(n.nf_numero) as nf_numero,
//       n.nf_modelo,
//       n.nf_serie,
//       nfe.nfe_ambiente
//from tb_nota_fiscal n
//  left outer join tb_nota_fiscal_nfe nfe on (nfe.nfe_empresa = n.nf_empresa) and (nfe.nfe_notafiscal = n.nf_id)
//group by 2,3,4


end;

procedure TFrmManSequencia.btnAtualizarNFeClick(Sender: TObject);
begin
  inherited;
  ConstruiSplash('Aguarde... Atualizando númeração dos Documentos Eletrônicos.', 'V');
  try
    UClassSequencia.SincronizarDocEletronico;
  finally
    DestruirSplash;
  end;
end;

procedure TFrmManSequencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    ModalResult := mrCancel;
    UClassSequencia.Finalizar('CAN');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSequencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSequencia.Finalizar('CON');
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSequencia.btnExcluirNumNFSeClick(Sender: TObject);
var
  vDescricao: String;
begin
  inherited;
  if (MessageDlg('Deseja excluir a numeração?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    Exit;

  vDescricao := 'Serie: ' + DMSequencia.fdqryLISTA_NOTA_SERVICO_NUMNSN_SERIE.AsString +
                ' Numero: ' + DMSequencia.fdqryLISTA_NOTA_SERVICO_NUMNSN_NUMERO.AsString +
                ' Ambiente: ' + DMSequencia.fdqryLISTA_NOTA_SERVICO_NUMNSN_AMBIENTE.AsString;

  UClassAuditoria.AuditarQuery('TB_NOTA_SERVICO_NFSE',
                               'NUMERO NFS-E',
                               IntToStr(TGlobal.GetInstance.EmpId),
                               vDescricao,
                               'E',
                               getNow,
                               nil,
                               nil,
                               DMSequencia.fdtrnsSeq,
                               TGlobal.GetInstance.UsuId);

  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Delete;
  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Refresh;
end;

procedure TFrmManSequencia.btnExcluirSequenciaClick(Sender: TObject);
var
  vDescricao: String;
begin
  inherited;
  if (MessageDlg('Deseja excluir a numeração?', mtConfirmation, mbYesNo, 0) <> mrYes)
  then
    Exit;

  vDescricao := 'Modelo: ' + DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERONFN_MODELO.AsString +
                ' Serie: ' + DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERONFN_SERIE.AsString +
                ' Numero: ' + DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERONFN_NUMERO.AsString +
                ' Ambiente: ' + DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERONFN_AMBIENTE.AsString;

  UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL',
                               'NUMERO NOTA FISCAL',
                               IntToStr(TGlobal.GetInstance.EmpId),
                               vDescricao,
                               'E',
                               getNow,
                               nil,
                               nil,
                               DMSequencia.fdtrnsSeq,
                               TGlobal.GetInstance.UsuId);

  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Delete;
  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Refresh;
end;

procedure TFrmManSequencia.btnIncluirNumNFSeClick(Sender: TObject);
begin
  inherited;
  UClassEmpresa.AlterarUltimoNumeroNFSe(edtSerieNFSe.Text, DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger,  StrToInt(edtNumeroNFSe.Text), cbbAmbiente.ItemIndex + 1);
  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Refresh;
end;

procedure TFrmManSequencia.btnIncluirSequenciaClick(Sender: TObject);
begin
  inherited;
  if (cbbModelo.Text = EmptyStr) then
  begin
    cbbModelo.SetFocus;
    raise Exception.Create('MODELO não pode ser vazio.');
  end;

  if (edtSerie.Text = EmptyStr) then
  begin
    edtSerie.SetFocus;
    raise Exception.Create('SÉRIE não pode ser vazio.');
  end;

  if (edtNumero.Text = EmptyStr) then
  begin
    edtNumero.SetFocus;
    raise Exception.Create('NÚMERO não pode ser vazio.');
  end;

  AlterarUltimoNumeroNF(cbbModelo.Text,
                        TGlobal.GetInstance.EmpId,
                        StrToInt(edtSerie.Text),
                        StrToInt(edtNumero.Text),
                        cbbAmbiente.ItemIndex + 1);

  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Refresh;
end;

procedure TFrmManSequencia.BuscarID;
var
  vId: Integer;
begin
  try
    vId := UClassSequencia.RetornarID(DMSequencia.fdqryLISTA_SEQSEQ_TABELA.AsString, DMSequencia.fdqryLISTA_SEQSEQ_EMPRESA.AsInteger);
    if not(vId > 0) then
      Exit;

    if not(DMSequencia.fdqryLISTA_SEQ.State in [dsEdit]) then
      DMSequencia.fdqryLISTA_SEQ.Edit;
    DMSequencia.fdqryLISTA_SEQSEQ_SEQUENCIAL.AsInteger := vId;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSequencia.cxgrdbtblvw2CustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  R: TRect;
begin
  // NEGRITO só na quebra
  ACanvas.Font.Style := [fsBold];

  try
    ACanvas.Brush.Color := $006CFFFF; // Cinza padrão do Windows

    ACanvas.Brush.Style := bsSolid;
    ACanvas.FillRect(AViewInfo.Bounds);

    // 2. Área com margem para o texto (evita encostar na borda)
    R := AViewInfo.Bounds;
    InflateRect(R, -20, 0);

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

procedure TFrmManSequencia.cxgrdCadastroDBTableView1CustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  R: TRect;
begin
  // NEGRITO só na quebra
  ACanvas.Font.Style := [fsBold];

  try
    ACanvas.Brush.Color := $006CFFFF; // Cinza padrão do Windows

    ACanvas.Brush.Style := bsSolid;
    ACanvas.FillRect(AViewInfo.Bounds);

    // 2. Área com margem para o texto (evita encostar na borda)
    R := AViewInfo.Bounds;
    InflateRect(R, -15, 0);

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

procedure TFrmManSequencia.cxgrdCadastroDBTableView1SEQ_SEQUENCIALPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  // Buscar ID
  Self.BuscarID;
end;

procedure TFrmManSequencia.edtPesquisaPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmManSequencia.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
//  begin
//    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
//      edtPesquisa.SetFocus;
//  end;
  if (key = VK_F2) then
    btnAtualizar.Click
  else
  if (key = VK_F8) then
    btnAtualizarNFe.Click;
end;

procedure TFrmManSequencia.FormShow(Sender: TObject);
begin
  vAction := 'act_Sis_Sequencia';
  Acao := 'A';
  inherited;
  try
    UClassSequencia.AbrirListaSeq;
    cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
    cxgrdbtblvw2.DataController.Groups.FullExpand;
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
