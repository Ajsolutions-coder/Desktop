unit UMovCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, System.Win.ComObj;

type
  TFrmMovCotacao = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1COT_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_ABERTURA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_HORA_ABERTURA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_HORA_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_ENCERRAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_HORA_ENCERRAMENTO: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    img1: TImage;
    lbl3: TLabel;
    img5: TImage;
    lbl1: TLabel;
    img7: TImage;
    lbl2: TLabel;
    ilCotacao: TImageList;
    N1: TMenuItem;
    FecharCotacao: TMenuItem;
    RelatriodeGanhadores1: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FecharCotacaoClick(Sender: TObject);
    procedure RelatriodeGanhadores1Click(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure ExportarCotacaoExcel();
  public
    { Public declarations }
  end;

var
  FrmMovCotacao: TFrmMovCotacao;

implementation

uses
  UDMCotacao, UClassRegistroUtilizado, UManCotacao, UClassGlobal, UClassCotacao, URelCotacaoGanhadores;

{$R *.dfm}

procedure TFrmMovCotacao.AbrirFormularioManutencao;
begin
  if (DMCotacao.fdqryLISTA_COTACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'COTACAO', DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('COTACAO', DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger;
    FrmManCotacao := TFrmManCotacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCotacao.ShowModal;
  finally
    FrmManCotacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('COTACAO', DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsString);
  end;
  DMCotacao.fdqryLISTA_COTACAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovCotacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível alterar - Cotação cancelada.');
    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovCotacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString <> 'F') or (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString = 'C')  then
    AbrirFormularioManutencao;
end;

procedure TFrmMovCotacao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  //FrmFtrPedidoVenda.ShowModal;
end;

procedure TFrmMovCotacao.btnImprimirClick(Sender: TObject);
begin
  inherited;
//  try
//    Application.CreateForm(TFrmManPedidoVendaImprimir, FrmManPedidoVendaImprimir);
//    FrmManPedidoVendaImprimir.ShowModal;
//  finally
//    FreeAndNil(FrmManPedidoVendaImprimir);
//  end;
end;

procedure TFrmMovCotacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_COTACAO', 'cot_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovCotacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCotacao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString <> 'C') and
                         (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString <> 'F');
  btnAlterar.Enabled  := (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString <> 'C') and
                         (DMCotacao.fdqryLISTA_COTACAOCOT_STATUS.AsString <> 'F');
end;

procedure TFrmMovCotacao.FecharCotacaoClick(Sender: TObject);
begin
  inherited;
  //Fechar cotação
  UClassCotacao.FecharCotacao(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger, 'F');
  //Exportar para excel
  ExportarCotacaoExcel;
  //Refresh
  cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh;
end;

procedure TFrmMovCotacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCotacao.FecharQueryLista();
  DMCotacao.fdqryLISTA_COTACAO.SQL.Text := SqlPadrao;
  FrmMovCotacao.Release;
  FrmMovCotacao := nil;
end;

procedure TFrmMovCotacao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Cotacao';
  inherited;
  Self.Height := 650;
  Self.Width := 965;
  // Guarda Sql Query
  SqlPadrao := DMCotacao.fdqryLISTA_COTACAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassCotacao.FecharQueryLista;
  UClassCotacao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovCotacao.RelatriodeGanhadores1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmRelCotacaoGanhadores, frmRelCotacaoGanhadores);
    frmRelCotacaoGanhadores.ShowModal;
  finally
    FreeAndNil(frmRelCotacaoGanhadores);
  end;
end;

procedure TFrmMovCotacao.ExportarCotacaoExcel();
var
  vNomeArquivo: string;
	excel: Variant;
	x, xLinha, xColuna, vFornededor: Integer;
begin
  inherited;
  try
    // Alinhamento coluna
    // 1 = xlnone
    // 2 = xlleft
    // 3 = xlcenter
    // 4 = xlright

    //Verifica se o arquivo existe para exportação
    vNomeArquivo := ExtractFilePath(Application.ExeName) + 'Cotacao\COTACAO_' + FormatFloat('000000', DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger) + '.xlsx';

    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + 'Cotacao')) then
      ForceDirectories(ExtractFilePath(Application.ExeName) + 'Cotacao');

    //Se exitir o arquivo deleta
    if FileExists(vNomeArquivo) then
      DeleteFile(vNomeArquivo);

    UClassCotacao.AbrirQueryFechamento(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger);

    if (DMCotacao.fdqryCOTACAO_FECHAMENTO.RecordCount > 0) then
    begin
      //Mostro a 1ª mensagem
      vHint := TGlobal.GetInstance.MensagemAviso('Aguarde... Criando o arquivo.', 1500);

      //Crio a planilha do excel
      Excel := CreateOleObject('Excel.Application');
      Excel.Visible       := False;
      Excel.DisplayAlerts := False;
      Excel.Workbooks.Add;
      Excel.Workbooks[1].Sheets.Add;
      Excel.Workbooks[1].WorkSheets[1].Name := 'Worksheet';
      Excel.Workbooks[1].WorkSheets[1].DisplayPageBreaks := True;

      //Configurando pagina
      // Posição da pagina
      Excel.Workbooks[1].ActiveSheet.PageSetup.Orientation := 2;

      // Zoom
      //Excel.Workbooks[1].ActiveSheet.PageSetup.Zoom := 95;

      // Show/Hide Gridlines:
      Excel.ActiveSheet.PageSetup.PrintGridlines := True;

      //Quebrar linha da celula
      Excel.Range['A5:ZZ5'].WrapText := True;

      //Empresa
      Excel.Cells[1, 1].HorizontalAlignment               := 2;    //Alinhado esquerda
      Excel.Cells[1, 1].Font.Bold                         := True; //Negrito
      Excel.WorkBooks[1].Sheets[1].Cells[1, 1].Font.Size	:= 16;
      Excel.WorkBooks[1].Sheets[1].Cells[1, 1].Font.Color := clRed;
      Excel.WorkBooks[1].Sheets[1].Cells[1, 1]            := TGlobal.GetInstance.EmpRazao_social;

      //Data da cotação
      Excel.Cells[2, 1].HorizontalAlignment              := 2;    //Alinhado esquerda
      Excel.Cells[2, 1].Font.Bold                        := True; //Negrito
      Excel.WorkBooks[1].Sheets[1].Cells[2, 1].Font.Size := 12;
      Excel.WorkBooks[1].Sheets[1].Cells[2, 1]           := 'DATA COTACAO: ' +
                                                            FormatDateTime('DD/MM/YYYY', DMCotacao.fdqryLISTA_COTACAOCOT_DT_ABERTURA.AsDateTime);

      //Data de encerramento e hora
      Excel.Cells[3, 1].HorizontalAlignment              := 2;    //Alinhado esquerda
      Excel.Cells[3, 1].Font.Bold                        := True; //Negrito
      Excel.WorkBooks[1].Sheets[1].Cells[3, 1].Font.Size := 12;
      Excel.WorkBooks[1].Sheets[1].Cells[3, 1]           := 'DATA ENCERRAMENTO: ' +
                                                            FormatDateTime('DD/MM/YYYY', DMCotacao.fdqryLISTA_COTACAOCOT_DT_ENCERRAMENTO.AsDateTime) +
                                                            ' ' +
                                                            FormatDateTime('HH:MM', DMCotacao.fdqryLISTA_COTACAOCOT_HORA_ENCERRAMENTO.AsDateTime);

      //Titulo Produto
      Excel.Cells[5, 1].Font.Bold              := True; //Negrito
      Excel.Cells[5, 1].HorizontalAlignment    := 2;    //Alinhado esquerda
      Excel.WorkBooks[1].Sheets[1].Cells[5, 1] := 'PRODUTOS';

      //Titulo Unidade
      Excel.Cells[5, 2].Font.Bold                            := True; //Negrito
      Excel.Cells[5, 2].HorizontalAlignment                  := 3;    //Alinhado Centro
      Excel.WorkBooks[1].Sheets[1].Cells[5, 2]               := 'UNID';

      //Titulo Quantidade
      Excel.Cells[5, 3].Font.Bold                            := True; //Negrito
      Excel.Cells[5, 3].HorizontalAlignment                  := 4;    //Alinhado direita
      Excel.WorkBooks[1].Sheets[1].Cells[5, 3]               := 'QUANTIDADE';

      //Começar apartir da coluna
      xColuna := 3;

      //Lista os fornecedores
      DMCotacao.fdqryCOTACAO_FORNECEDOR.First;
      while not(DMCotacao.fdqryCOTACAO_FORNECEDOR.Eof) do
      begin
        xColuna := xColuna + 1;

        Excel.Cells[5, xColuna].ColumnWidth            := 12;
        Excel.Cells[5, xColuna].Font.Bold              := True; //Negrito
        Excel.Cells[5, xColuna].HorizontalAlignment    := 3;    //Alinhado a esquerda
        Excel.WorkBooks[1].Sheets[1].Cells[5, xColuna] := DMCotacao.fdqryCOTACAO_FORNECEDORFOR_RSOCIAL_NOME.AsString;

        DMCotacao.fdqryCOTACAO_FORNECEDOR.Next;
      end;

      //Começar a partir da linha
      xLinha := 5;

      //Lista os Itens
      DMCotacao.fdqryCOTACAO_ITENS.First;
      while not(DMCotacao.fdqryCOTACAO_ITENS.Eof) do
      begin
        xLinha := xLinha + 1;

        excel.Cells[xLinha, 1].ColumnWidth            := 50;
        excel.Cells[xLinha, 1].HorizontalAlignment    := 2;  //Alinhado a esquerda
        excel.WorkBooks[1].Sheets[1].Cells[xLinha, 1] := DMCotacao.fdqryCOTACAO_ITENSCOTL_PRODUTO_DESCRICAO.AsString +
                                                         ' CÓD: ' +
                                                         DMCotacao.fdqryCOTACAO_ITENSCOTL_PRODUTO.AsString;

        excel.Cells[xLinha, 2].ColumnWidth            := 8;
        excel.Cells[xLinha, 2].HorizontalAlignment    := 3; //Alinhado no centro
        excel.WorkBooks[1].Sheets[1].Cells[xLinha, 2] := DMCotacao.fdqryCOTACAO_ITENSCOTL_PRODUTO_UNIDADE.AsString;

        excel.Cells[xLinha, 3].ColumnWidth            := 13;
        excel.Cells[xLinha, 3].HorizontalAlignment    := 4; //Alinhado a direita
        excel.WorkBooks[1].Sheets[1].Cells[xLinha, 3] := DMCotacao.fdqryCOTACAO_ITENSCOTL_QUANTIDADE.AsFloat;

        DMCotacao.fdqryCOTACAO_ITENS.Next;
      end;

      //Zera variaveis
      vFornededor := 0;
      xColuna     := 3;

      //Lista produtos da cotação
      DMCotacao.fdqryCOTACAO_FECHAMENTO.First;
      while not(DMCotacao.fdqryCOTACAO_FECHAMENTO.Eof) do
      begin

        if ((vFornededor = 0) or (vFornededor <> DMCotacao.fdqryCOTACAO_FECHAMENTOCOTL_FORNECEDOR.AsInteger)) then
        begin
          xLinha  := 5;
          xColuna := xColuna + 1;
          vFornededor := DMCotacao.fdqryCOTACAO_FECHAMENTOCOTL_FORNECEDOR.AsInteger;
        end;

        xLinha := xLinha + 1;

        //Lista o preço
        excel.Cells[xLinha, xColuna].ColumnWidth                          := 10;
        excel.Cells[xLinha, xColuna].HorizontalAlignment                  := 3;
        excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna].NumberFormat  := '#.##0,00';
        excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna]               := DMCotacao.fdqryCOTACAO_FECHAMENTOCOTL_PRECO_DIGITADO.AsFloat;

        //Destaca preço ganhador
        if (DMCotacao.fdqryCOTACAO_FECHAMENTOCOTL_POSICAO.AsInteger = 1) then
        begin
          Excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna].Font.Color	   := clRed;
          Excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna].Interior.Color := clYellow;
          Excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna].Borders.Color  := clBlack;
          Excel.Cells[xLinha, xColuna].Font.Bold                             := True; //Negrito
        end;

        //Destaca preço 2º lugar
        if (DMCotacao.fdqryCOTACAO_FECHAMENTOCOTL_POSICAO.AsInteger = 2) then
        begin
          Excel.WorkBooks[1].Sheets[1].Cells[xLinha, xColuna].Font.Color	 := clBlue;
          Excel.Cells[xLinha, xColuna].Font.Bold                           := True; //Negrito
        end;

        DMCotacao.fdqryCOTACAO_FECHAMENTO.Next;
      end;

      //Salva o arquivo
      Excel.WorkBooks[1].Sheets[1].SaveAs(vNomeArquivo);
      Excel.Quit;

      //Destruo a 1ª mensagem
      FreeAndNil(vHint);

      //Mostro a 2ª mensagem
      vHint := TGlobal.GetInstance.MensagemAviso('Pronto. Arquivo criado com sucesso.', 1500);

      //Destruo a 2ª mensagem
      FreeAndNil(vHint);

      MessageDlg('Local do arquivo gerado.' +
                  sLineBreak +
                  vNomeArquivo, mtInformation, [mbOK], 0);
    end
    else
    begin
      UClassCotacao.AtualizarStatusCotacao(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger, 'A');
      MessageDlg('Nenhum preço foi lançado.', mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      FreeAndNil(vHint);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
