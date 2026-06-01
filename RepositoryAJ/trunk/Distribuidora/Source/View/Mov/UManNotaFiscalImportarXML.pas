unit UManNotaFiscalImportarXML;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, JvBaseDlg,
  JvSelectDirectory, cxImageComboBox, cxMaskEdit, cxButtonEdit, Vcl.Buttons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses, dxCoreGraphics;

type
  TFrmManNotaFiscalImportarXML = class(TFrmManPadrao)
    Panel2: TPanel;
    lbl1: TLabel;
    Label11: TLabel;
    GroupBox2: TGroupBox;
    chkSelecionarXml: TcxCheckBox;
    edtPesquisa: TcxTextEdit;
    cxgrdXMLs: TcxGrid;
    cxgrdbtblvwXML: TcxGridDBTableView;
    cxgrdbtblvwXMLXML_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_MODELO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_SERIE: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CID_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_UF: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_DT_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_CAMINHO_XML: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_XML: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_TIPO_FRETE: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_FANTASIA: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_IE: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_ENDERECO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_BAIRRO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CID_COD_MUNICIPIO: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CEP: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_EMAIL: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_TELEFONE: TcxGridDBColumn;
    cxgrdbtblvwXMLEMI_CIDADE: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_FANTASIA: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_IE_RG: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_ENDERECO: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_BAIRRO: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_CID_COD_MUNICIPIO: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_CEP: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_UF: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_EMAIL: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_TELEFONE: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_CIDADE: TcxGridDBColumn;
    cxgrdbtblvwXMLDEST_CID_NOME: TcxGridDBColumn;
    cxgrdbtblvwXMLPROD_PREDOMINANTE: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    jvsdPastaXml: TJvSelectDirectory;
    cxgrdbtblvwXMLXML_NAT_OP: TcxGridDBColumn;
    cxgrdbtblvwXMLNAT_OP: TcxGridDBColumn;
    cxgrdbtblvwXMLXML_AMBIENTE: TcxGridDBColumn;
    edtPastaXML: TcxButtonEdit;
    lbl2: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure edtPastaXMLClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkSelecionarXmlPropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbtblvwXMLCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
    procedure AlterarSelecao(pSel: string);
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalImportarXML: TFrmManNotaFiscalImportarXML;

implementation

{$R *.dfm}

uses UDMNotaFiscalImportarXML, UClassGlobal, UClassNotaFiscalImportarXML,
  ULoadingNFe, UClassOrcamento, UDMNotaFiscalEmitida;

procedure TFrmManNotaFiscalImportarXML.AlterarSelecao(pSel: string);
var
  registro: TBookmark;
  I: Integer;
begin
  if not(DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Active) then
    Exit;
  registro := DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GetBookmark;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.DisableControls;
  try
    with cxgrdbtblvwXML.ViewData do
    begin
      for I := 0 to RowCount - 1 do
      begin
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Locate('XML_MODELO;XML_SERIE;XML_NUMERO', VarArrayOf([Rows[I].Values[cxgrdbtblvwXMLXML_MODELO.Index], Rows[I].Values[cxgrdbtblvwXMLXML_SERIE.Index], Rows[I].Values[cxgrdbtblvwXMLXML_NUMERO.Index]]), [loCaseInsensitive]);
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Edit;
        DMNotaFiscalImportarXML.fdmtbLISTAR_XMLSXML_SELECIONADO.AsString := pSel;
      end;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.RecordCount > 0) then
    begin
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.GotoBookmark(registro);
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.FreeBookmark(registro);
    end;
    DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EnableControls;
  end;
end;

procedure TFrmManNotaFiscalImportarXML.btnConfirmarClick(Sender: TObject);
begin
  try

    UClassNotaFiscalImportarXML.AbrirQueryConf;
    UClassNotaFiscalImportarXML.VerificarSelecao;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Importando notas fiscais', 'P')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Importando notas fiscais');

    try
      UClassNotaFiscalImportarXML.ImportarXMLNotasFiscais(True);
      DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.EmptyDataSet;
      UClassNotaFiscalImportarXML.ListarXmlsImportacao(edtPastaXML.Text);
    finally
      FreeAndNil(FrmLoadingNFe);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_CONFIG.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXML.btnFecharClick(Sender: TObject);
begin
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManNotaFiscalImportarXML.chkSelecionarXmlPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkSelecionarXml.Checked then
      AlterarSelecao('S')
    else
      AlterarSelecao('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXML.cxgrdbtblvwXMLCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwXMLEMI_CNPJ_CPF.Index] <> TGlobal.GetInstance.EmpCnpj) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TFrmManNotaFiscalImportarXML.edtPastaXMLClick(Sender: TObject);
begin
  inherited;
  try
    if (jvsdPastaXml.Execute) then
    begin
      edtPastaXML.Text := jvsdPastaXml.Directory;

      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Listando notas fiscais', 'P')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Listando notas fiscais');

      try
        UClassNotaFiscalImportarXML.ListarXmlsImportacao(jvsdPastaXml.Directory);
      finally
        FreeAndNil(FrmLoadingNFe);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalImportarXML.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMNotaFiscalImportarXML.fdmtbLISTAR_XMLS.Close;
end;

procedure TFrmManNotaFiscalImportarXML.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Importar [F12]';
  btnCancelar.Visible := False;
  btnConfirmar.Visible := True;
  btnFechar.Visible := True;
end;

end.
