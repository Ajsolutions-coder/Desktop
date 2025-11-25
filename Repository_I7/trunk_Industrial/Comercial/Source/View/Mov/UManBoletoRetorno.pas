unit UManBoletoRetorno;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,  Vcl.Graphics, Data.DB, cxGridLevel, cxGridDBTableView,
  cxGrid, cxTextEdit, dxPScxGridLnk,
  dxPSCore, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPScxCommon, Vcl.ImgList, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TFrmManBoletoRetorno = class(TFrmManPadrao)
    grp1: TGroupBox;
    btnAbrirArquivoRetorno: TBitBtn;
    edtArquivoRetorno: TcxTextEdit;
    grp5: TGroupBox;
    cxgrdRetorno: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnGridDBTableView1RET_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1RET_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1RET_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    dlgOpen: TOpenDialog;
    btnBaixarBoletas: TBitBtn;
    btnImprimir: TBitBtn;
    cxgrdbclmncxgrdbtblvw1RET_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_SITUACAO: TcxGridDBColumn;
    ilRecebimento: TImageList;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    tsRetornoBoletos: TTabSheet;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BOLR_STATUS_BOLETO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_DT_BAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_ID_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_VALOR_MORA_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_NOME_ARQUIVO_RETORNO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_SITUACAO: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    tsNaoEncontrados: TTabSheet;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    cxgrdNaoEncontrado: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdbtblvw1RET_DT_BAIXA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOLR_DT_PROCESSAMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1BOLR_DT_PROCESSAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1RET_ANTECIPADO: TcxGridDBColumn;
    cxgrdbtblvw1RET_TIPO_OCORRENCIA: TcxGridDBColumn;
    cxgrdbtblvw1RET_MOTIVO_OCORRENCIA: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw1RET_NOME_CLIENTE: TcxGridDBColumn;
    procedure btnAbrirArquivoRetornoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnBaixarBoletasClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxgrdbtblvwCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  FrmManBoletoRetorno: TFrmManBoletoRetorno;
  vHint: THintWindow;
  vTemBoletoNaoEncontrado: Boolean;

implementation

{$R *.dfm}

uses UDMBoleto, UClassBoleto, UClassGlobal, UClassAuditoria,
  URelBoletosImportados;

procedure TFrmManBoletoRetorno.AjustarControleTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  btnConfirmar.Enabled := False;
  btnConfirmar.Visible := False;
  btnCancelar.Enabled  := False;
  btnCancelar.Visible  := False;
  btnFechar.Visible    := True;
  btnAbrirArquivoRetorno.SetFocus;
end;

procedure TFrmManBoletoRetorno.btnAbrirArquivoRetornoClick(Sender: TObject);
begin
  inherited;
  vTemBoletoNaoEncontrado := False;
  if (DMBoleto.fdmtbRETORNO.RecordCount > 0) then
    DMBoleto.fdmtbRETORNO.EmptyDataSet;
  dlgOpen.InitialDir := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString;
  dlgOpen.Title := 'Selecione o Arquivo de Retorno para ser processado';
  if  (DMBoleto.fdqryTB_BOLETO_CONFBOLC_BANCO.AsInteger = 1) then
  begin
    dlgOpen.DefaultExt := '*.ret';
    dlgOpen.Filter := 'Arquivos RETORNO (*.ret)|*.ret|';
  end
  else
  begin
    dlgOpen.DefaultExt := '*.ret';
    dlgOpen.Filter := 'Arquivos RETORNO (*.ret)|*.ret|';
  end;

  if dlgOpen.Execute then
   begin
     edtArquivoRetorno.Text := dlgOpen.FileName;
     try
       if UpperCase(ExtractFileDir(dlgOpen.FileName)) <> UpperCase(DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString) then
         raise Exception.Create('Arquivo selecionado deve estar dentro do CAMINHO DE RETORNO informado nas Configurações - VERIFIQUE');
       UClassBoleto.ProcessarRetorno(ExtractFileName(dlgOpen.FileName));
       DMBoleto.fdmtbRETORNO.Open;
     except
       on E : Exception do
       begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
       end;
     end;
   end;
   FrmManBoletoRetorno.SetFocus;
end;

procedure TFrmManBoletoRetorno.btnBaixarBoletasClick(Sender: TObject);
begin
  inherited;
  //Aqui mostro a mensagem que tem boletos que não foram encontrados
  if (vTemBoletoNaoEncontrado = True) then
    MessageDlg('Existe boleto no arquivo de retorno que não foi encontrado. Verifique por favor.', mtError, [mbOk], 0);
  // Baixar boletos e recebimentos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('BAIXANDO BOLETOS...', 2000);
    try
      UClassBoleto.BaixarRecebimentos;
      // limpar grid
      if (DMBoleto.fdmtbRETORNO.Active) then
        DMBoleto.fdmtbRETORNO.EmptyDataSet;
      // Abrir arquivo denovo com dados atualizados
      UClassBoleto.ProcessarRetorno(ExtractFileName(dlgOpen.FileName));
      // Aqui Gravo os retornos que foram puxados
      UClassBoleto.GravarRetornoArquivoBoletos(ExtractFileName(dlgOpen.FileName));
      // mover arquivo para pasta de lidos
      UClassBoleto.MoverArquivoRetornoLidos(dlgOpen.FileName);
      //Auditoria
      UClassAuditoria.AuditarQuery('TB_BOLETO', 'BAIXA BOLETAS', Copy(DMBoleto.ACBrBoleto.NomeArqRetorno,1,20), 'BAIXADO PELO ARQUIVO DE RETORNO: '+ DMBoleto.ACBrBoleto.NomeArqRetorno, 'A', getNow, nil, nil, DMBoleto.fdtrnsBoleto, TGlobal.GetInstance.UsuId);
    finally
      FreeAndNil(vHint);
    end;
    MessageDlg('Recebimentos Baixados com Sucesso!', mtInformation, [mbOk], 0);
    vTemBoletoNaoEncontrado := False;
  except
     on E : Exception do
     begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
     end;
   end;
//  ShowMessage(DMBoleto.ACBrBoleto.NumeroArquivo);
end;

procedure TFrmManBoletoRetorno.btnFecharClick(Sender: TObject);
begin
  inherited;
  UClassBoleto.FecharListaBoletoRetorno;
  if (DMBoleto.fdmtbRETORNO.Active) then
    DMBoleto.fdmtbRETORNO.EmptyDataSet;
  Self.Close;
end;

procedure TFrmManBoletoRetorno.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmRelBoletosImportados, FrmRelBoletosImportados);
  try
    FrmRelBoletosImportados.ShowModal;
  finally
    FreeAndNil(FrmRelBoletosImportados);
  end;
end;

procedure TFrmManBoletoRetorno.cxgrdbtblvw1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[0] = 'NE') or (AViewInfo.GridRecord.Values[0] = '')) then
  begin
    ACanvas.Canvas.Font.Color := clRed;
    vTemBoletoNaoEncontrado := True;
  end;
end;

procedure TFrmManBoletoRetorno.cxgrdbtblvwCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[0] = 'NE') or (AViewInfo.GridRecord.Values[0] = '')) then
  begin
    ACanvas.Canvas.Font.Color := clRed;
    vTemBoletoNaoEncontrado := True;
  end;
end;

procedure TFrmManBoletoRetorno.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBoleto.FecharQueryBoletoConf;
end;

procedure TFrmManBoletoRetorno.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnAbrirArquivoRetornoClick(Sender);
  if (Key = VK_F8) then
    btnImprimirClick(Sender);
  if (Key = VK_F9) then
    btnBaixarBoletasClick(Sender);
end;

procedure TFrmManBoletoRetorno.FormShow(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  AjustarControleTela;
  UClassBoleto.FecharListaBoletoRetorno;
  vAberturaConf.pInteger01 := UClassBoleto.RetornarConfiguracaoPadrao();
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
end;

procedure TFrmManBoletoRetorno.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsRetornoBoletos) then
  begin
    btnImprimir.Visible := False;
    btnBaixarBoletas.Visible := False;
    UClassBoleto.AbrirListaBoletoRetorno(True);
  end;

  if (pgcManutencao.ActivePage = tsNaoEncontrados) then
  begin
    btnImprimir.Visible := False;
    btnBaixarBoletas.Visible := False;
    UClassBoleto.AbrirListaBoletoRetorno(False);
  end;

  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    btnImprimir.Visible := True;
    btnBaixarBoletas.Visible := True;
    UClassBoleto.FecharListaBoletoRetorno();
  end;
end;

end.
