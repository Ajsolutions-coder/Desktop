unit UManEnviarXMLContador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvExStdCtrls, JvCombobox, cxContainer, cxTextEdit, Vcl.FileCtrl, ShellApi,
  System.Zip, JvBaseEdits, System.DateUtils, ACBrMail, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxPSCore, dxPScxCommon, cxGridExportLink, JvBaseDlg, JvSelectDirectory, cxImageComboBox, Vcl.OleCtrls, SHDocVw;

type
  TfrmManEnviarXMLContador = class(TFrmManPadrao)
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnl5: TPanel;
    grpModelo: TGroupBox;
    cbbFormaEmissao: TJvComboBox;
    btnSelecionar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grpSerie: TGroupBox;
    edtSerie: TcxTextEdit;
    lblStatus: TLabel;
    grpAgrupar: TGroupBox;
    cbbAgrupar: TJvComboBox;
    btnExportar: TBitBtn;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxgrdbclmnNFE_CAMINHO_XML: TcxGridDBColumn;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpExportar: TGroupBox;
    edtExportar: TJvComboEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cxgrdbclmnCadastroDBTableView1NF_XML_VALIDADO: TcxGridDBColumn;
    btnNFe: TBitBtn;
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1NF_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cbbAgruparChange(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure edtExportarButtonClick(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure MarcarXML(str: string);
    procedure CarregarXMLContador(pXML: string);
    procedure SalvarXMLContador();
    procedure LimparPasta(hHandle: THandle; Const sPath : String; Confirm: boolean);
    procedure CompactarArquivo(pDirZip, pDir: string);
    procedure EnviarEmailContador();
  public
    { Public declarations }
    procedure MostrarMensagemStatus(pMensagem: string);
  end;

var
  frmManEnviarXMLContador: TfrmManEnviarXMLContador;
  vModelo, vSerie, vTotSelecionado: Integer;
  vDataInicial, vDataFinal: TDate;
  vDiretorio, vDirLimpa, vDirZip, vDirXml, vAno, vMes, vTipoDoc: string;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassGlobal, UManEMailXmlContador, UDMBase, UManNotaFiscalEmitida;

procedure TfrmManEnviarXMLContador.btnCancelarClick(Sender: TObject);
begin
  inherited;
  MarcarXML('N');
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Close;
  Self.Close;
end;

procedure TfrmManEnviarXMLContador.btnConfirmarClick(Sender: TObject);
var
  vCompConfigurado: Boolean;
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;

  vTotSelecionado := UClassNotaFiscalEmitida.RetornaTotalXMLContadorSelecionado(vModelo,
                                                                                vSerie,
                                                                                vDataInicial,
                                                                                vDataFinal,
                                                                                vTipoDoc);

  if (vTotSelecionado > 0) then
  begin
    SalvarXMLContador;
    if (cbbTipo.ItemIndex = 1) then
    begin
      CompactarArquivo(vDirZip, vDirXml);
      EnviarEmailContador;
    end;
    btnConfirmar.Enabled := False;
  end
  else
    MessageDlg('Nenhum registro selecionado.', mtWarning, [mbOK], 0);
end;

procedure TfrmManEnviarXMLContador.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    MostrarMensagemStatus('AGUARDE... DESMARCANDO TODOS OS REGISTROS...');
    MarcarXML('N');
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Refresh;
    MostrarMensagemStatus('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManEnviarXMLContador.btnExportarClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Xml Contador.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar('Xml Contador.xls'), nil, nil, SW_SHOW);
end;

procedure TfrmManEnviarXMLContador.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    MostrarMensagemStatus('AGUARDE... SELECIONANDO TODOS OS REGISTROS...');
    MarcarXML('S');
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Refresh;
    MostrarMensagemStatus('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManEnviarXMLContador.btnNFeClick(Sender: TObject);
var
  pAbertura: TParametro;
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_ID.AsInteger;
    pAbertura.pString01 := 'XML';
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', pAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
end;

procedure TfrmManEnviarXMLContador.btnSelecionarClick(Sender: TObject);
var
  vTudoCerto: Boolean;
begin
  inherited;

  PreencherFiltros;
  MostrarMensagemStatus('AGUARDE... PREPARANDO REGISTROS...');
  MarcarXML('N');
  MostrarMensagemStatus('AGUARDE... FILTRANDO O PERÍODO...');
  UClassNotaFiscalEmitida.AbrirQuerySelecionarXMLContador(vModelo,
                                                          vSerie,
                                                          vDataInicial,
                                                          vDataFinal,
                                                          vTipoDoc);
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Refresh;

  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount > 0) then
  begin
    MostrarMensagemStatus('AGUARDE... VERIFICANDO SE TODOS OS XML ESTÃO ASSINADOS.');
    if UClassNotaFiscalEmitida.VerificaXMLAssinado(vModelo,
                                                   vSerie,
                                                   vDataInicial,
                                                   vDataFinal,
                                                   vTipoDoc)
    then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Refresh; //btnSelecionar.Click;

      vTudoCerto := UClassNotaFiscalEmitida.VerificaXMLAssinado(vModelo,
                                                                vSerie,
                                                                vDataInicial,
                                                                vDataFinal,
                                                                vTipoDoc);
    end;

    MostrarMensagemStatus('REGISTROS FILTRADOS COM SUCESSO.');
    btnConfirmar.Enabled := True
  end
  else
  begin
    MostrarMensagemStatus('NENHUM REGISTRO ENCONTRADO.');
    btnConfirmar.Enabled := False;
  end;

end;

procedure TfrmManEnviarXMLContador.CarregarXMLContador(pXML: string);
begin
  if not(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(pXML)) then
   // raise Exception.Create('Não foi possível Carregar XML. ' + sLineBreak);
end;

procedure TfrmManEnviarXMLContador.cbbAgruparChange(Sender: TObject);
begin
  inherited;
//  cxgrdCadastroDBTableView1NF_SERIE.GroupIndex := -1;
//  cxgrdCadastroDBTableView1NF_DT_EMISSAO.GroupIndex := -1;
//  cxgrdCadastroDBTableView1NOP_CFOP.GroupIndex := -1;

  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount > 0) then
  begin
    if (cbbAgrupar.ItemIndex = 0) then
    begin
      cxgrdCadastroDBTableView1NF_SERIE.GroupIndex := -1;
      cxgrdCadastroDBTableView1NF_DT_EMISSAO.GroupIndex := -1;
      cxgrdCadastroDBTableView1NOP_CFOP.GroupIndex := -1;
    end
    else
    if (cbbAgrupar.ItemIndex = 1) then
    begin
      cxgrdCadastroDBTableView1NF_SERIE.GroupIndex := 0;
    end
    else
    if (cbbAgrupar.ItemIndex = 2) then
    begin
      cxgrdCadastroDBTableView1NF_DT_EMISSAO.GroupIndex := 0;
    end
    else
    if (cbbAgrupar.ItemIndex = 3) then
    begin
      cxgrdCadastroDBTableView1NOP_CFOP.GroupIndex := 0;
    end;

    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Refresh;
  end;
end;

procedure TfrmManEnviarXMLContador.cbbTipoChange(Sender: TObject);
begin
  inherited;
  if (cbbTipo.ItemIndex = 0) then
  begin
    cbbFormaEmissao.ItemIndex := 0;
    grpExportar.Enabled := True;
  end
  else
    grpExportar.Enabled := False;
end;

procedure TfrmManEnviarXMLContador.CompactarArquivo(pDirZip, pDir: string);
var
  ZipFile: TZipFile;
begin
  MostrarMensagemStatus('AGUARDE... COMPACTANDO ARQUIVOS...');
  ZipFile := TZipFile.Create;
  try
    // Compacta os arquivos
    ZipFile.ZipDirectoryContents(pDirZip, pDir);

    MostrarMensagemStatus('ARQUIVO COMPACTADO COM SUCESSO.');
    Sleep(1000);
  finally
    // Libera o objeto da memória
    ZipFile.Free;
    MostrarMensagemStatus('');
  end;
end;

procedure TfrmManEnviarXMLContador.cxgrdCadastroDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnNFE_CAMINHO_XML.Index] = null) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TfrmManEnviarXMLContador.cxgrdCadastroDBTableView1NF_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;
end;

procedure TfrmManEnviarXMLContador.edtExportarButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    edtExportar.Text :=  JvSelectDirectory1.Directory;
end;

procedure TfrmManEnviarXMLContador.EnviarEmailContador;
begin
  try
    ParametroAbertura.pString01 := vDirZip;

    if (TGlobal.GetInstance.EmpEMailContador <> EmptyStr) then
      ParametroAbertura.pString02 := TGlobal.GetInstance.EmpEMailContador;

    ParametroAbertura.pString03 := cbbFormaEmissao.Text +
                                   ' EMITIDOS ' +
                                   vMes + ' DE ' +
                                   vAno +
                                   ' ' +
                                   TGlobal.GetInstance.EmpRazao_social;

    ParametroAbertura.pString04 := 'Segue em anexo os XMLs das ' +
                                   sLineBreak +
                                   cbbFormaEmissao.Text +
                                   ' emitidas pela empresa: ' + TGlobal.GetInstance.EmpRazao_social;

    FrmManEMailXmlContador := TFrmManEMailXmlContador.Create(Self, 'A', ParametroAbertura);
    FrmManEMailXmlContador.ShowModal;
  finally
    FrmManEMailXmlContador.Release;
  end;
end;

procedure TfrmManEnviarXMLContador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  MarcarXML('N');
end;

procedure TfrmManEnviarXMLContador.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
  begin
    btnSelecionar.Click;
    exit;
  end;
end;

procedure TfrmManEnviarXMLContador.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.SetFocus;
  btnConfirmar.Enabled := False;
  cbbTipoChange(Self);
end;

procedure TfrmManEnviarXMLContador.LimparPasta(hHandle: THandle; Const sPath : String; Confirm: boolean);
var
  OpStruc: TSHFileOpStruct;
  FromBuffer, ToBuffer: Array[0..128] of Char;
begin
  fillChar( OpStruc, Sizeof(OpStruc), 0 );
  FillChar( FromBuffer, Sizeof(FromBuffer), 0 );
  FillChar( ToBuffer, Sizeof(ToBuffer), 0 );
  StrPCopy( FromBuffer, sPath);
  With OpStruc Do
  Begin
    Wnd:= hHandle;
    wFunc:=FO_DELETE;
    pFrom:= @FromBuffer;
    pTo:= @ToBuffer;
    if not confirm then
    begin
      fFlags:= FOF_NOCONFIRMATION;
    end;
    fAnyOperationsAborted := False;
    hNameMappings := nil;
    //lpszProgressTitle := nil;
  End;
  ShFileOperation(OpStruc);
end;

procedure TfrmManEnviarXMLContador.MarcarXML(str: string);
begin
  UClassNotaFiscalEmitida.SelecionarXMLContador(str,
                                                vModelo,
                                                vSerie,
                                                vDataInicial,
                                                vDataFinal,
                                                vTipoDoc);
end;


procedure TfrmManEnviarXMLContador.MostrarMensagemStatus(pMensagem: string);
begin
  lblStatus.Caption := pMensagem;
  lblStatus.Refresh;
end;

procedure TfrmManEnviarXMLContador.PreencherFiltros;
begin
  case cbbFormaEmissao.ItemIndex of
    0: vModelo := 55;
    1: vModelo := 65;
    2: vModelo := 57;
  end;

  case cbbTipo.ItemIndex of
    0: vTipoDoc := 'R';
    1: vTipoDoc := 'E';
  end;

  vSerie :=  StrToIntDef(edtSerie.Text, 0);
  vMes := FormatDateTime('DD_MM', edtDataInicial.Date);
  vAno := FormatDateTime('DD_MM_YYYY', edtDataFinal.Date);

  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vDirXml := ExtractFilePath(Application.ExeName) +
             'XML_Contador\' +
             vMes +
             '_A_' +
             vAno;

  vDirLimpa := (ExtractFilePath(Application.ExeName) + 'XML_Contador');

  vDirZip := vDirXml + '.zip';
end;

procedure TfrmManEnviarXMLContador.SalvarXMLContador;
var
  registro: TBookmark;
  i: Integer;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Active) then
    Exit;

  i := 0;

  registro := DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.First;

    if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount > 0) then
    begin
      MostrarMensagemStatus('AGUARDE... EXCLUÍNDO ARQUIVOS TEMPORÁRIOS...');

      if (cbbTipo.ItemIndex = 0) then
      begin
        vDirLimpa := Trim(edtExportar.Text);
        if DirectoryExists(vDirLimpa) then
          LimparPasta(Self.Handle, vDirLimpa, False);
      end
      else
      begin
        if DirectoryExists(vDirLimpa) then
          LimparPasta(Self.Handle, vDirLimpa, False);
      end;

      Sleep(1000);

      while not(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Eof) do
      begin
        if I = 126 then
          Sleep(10);

        if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_SELECIONADO.AsString = 'S') then
        begin
          if (cbbTipo.ItemIndex = 0) then
          begin
            if (Trim(edtExportar.Text) = EmptyStr) then
              vDiretorio := ExtractFilePath(Application.ExeName) +
                            'XML_Contador\' +
                            vMes +
                            '_A_' +
                            vAno +
                            '\' +
                            'RECEBIDAS\' +
                            cbbFormaEmissao.Text
            else
              vDiretorio := Trim(edtExportar.Text);
          end
          else
            vDiretorio := ExtractFilePath(Application.ExeName) +
                          'XML_Contador\' +
                          vMes +
                          '_A_' +
                          vAno +
                          '\' +
                          cbbFormaEmissao.Text +
                          '\' +
                          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_SERIE.AsString;

          if not DirectoryExists(vDiretorio)then
          begin
            if not CreateDir(vDiretorio) then
              ForceDirectories(vDiretorio);
          end;

          CarregarXMLContador(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_XML.AsString);

//          if (cbbTipo.ItemIndex = 0) then
//            DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_XML.SaveToFile(vDiretorio +
//                                                                          '\' +
//                                                                          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_CAMINHO_XML.AsString)
//          else
            DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_XML.SaveToFile(vDiretorio +
                                                                          '\' +
                                                                          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_CHAVE_ACESSO.AsString + '.xml');
          i := i + 1;

          MostrarMensagemStatus('AGUARDE... GERANDO ARQUIVO(S) ' +
                                FormatFloat('########0', i) +
                                ' DE ' +
                                FormatFloat('########0', vTotSelecionado));
        end;
        DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Next
      end;
      MostrarMensagemStatus('ARQUIVOS GERADOS COM SUCESSO.');
    end;
  finally
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.FreeBookmark(Registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.EnableControls;
  end;
end;



end.
