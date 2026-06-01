unit UManImportarTabIBPT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ExtDlgs, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxProgressBar, cxGroupBox, cxRadioGroup, ComObj,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, ACBrIBPTax;

type
  TfrmManImportarTabIBPT = class(TFrmManPadrao)
    pnlArquivo: TPanel;
    grpArquivo: TGroupBox;
    dlgOpenPicPicture: TOpenPictureDialog;
    btnArquivo: TBitBtn;
    edtArquivo: TEdit;
    pnlInformacao: TPanel;
    grp1: TGroupBox;
    lblVersao: TLabel;
    lblVigencia: TLabel;
    pnlProgresso: TPanel;
    grpProgresso: TGroupBox;
    pbStatus: TcxProgressBar;
    btnDownload: TBitBtn;
    lblArquivo: TLabel;
    rdOpcao: TcxRadioGroup;
    procedure btnArquivoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnDownloadClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AtualizarTabelaIBPT(pArquivo: string);
    procedure AtualizarTabelaOutros(pArquivo: string);
  public
    { Public declarations }
  end;

var
  frmManImportarTabIBPT: TfrmManImportarTabIBPT;

implementation

uses
  UDMNcm, UClassNCM, UDMBase, UClassGlobal;

{$R *.dfm}

{ TfrmManImportarTabIBPT }

procedure TfrmManImportarTabIBPT.AtualizarTabelaIBPT(pArquivo: string);
var
  i, x: Integer;
  vDestinoArq, vOrigem, vArquivoArq, vDestinoVer, vArquivoVer, vDestinoZIP, vTexto, vExcecao: string;
  vURL: string;
  Query: TFDQuery;
  TXT: TextFile;
  vNCM: TNCM;
begin
  Query       := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;
  x := 0;

  UClassNCM.AtualizarStatusNCM;

//  //Endereço de download, baixo do site do RÉGYS BORGES DA SILVEIRA
//  vURL := 'https://s3-sa-east-1.amazonaws.com/ibpt.deolhonoimposto.2017/pacote/04871082000109/18.1.A/0487108200010920180108090634830.zip?AWSAccessKeyId=AKIAIHLYEUTPVLUFJ3ZA&Expires=1515496180&Signature=s1idr6Mj0hVSq2eOsBV0zBvwpKs%3D';
//  if Trim(vURL) <> '' then
//    DMNCM.AcBrIBPT.URLDownload := vURL;
//
//  if DMNCM.AcBrIBPT.DownloadTabela = False then
//  begin
//    raise Exception.Create('Erro ao fazer o download da Tabela IBPT.');
//    Exit;
//  end;

  if DMNCM.AcBrIBPT.AbrirTabela(pArquivo) then
  begin
    try
      //Seto os valores na progress bar
      pbStatus.Position := 1;
      pbStatus.Properties.Min := 1;
      pbStatus.Properties.Max := DMNCM.AcBrIBPT.Itens.Count;
      //Mostro a informação do Arquivo
      lblVersao.Caption := 'Versão: ' + DMNCM.AcBrIBPT.VersaoArquivo;
      lblVersao.Refresh;
      lblVigencia.Caption := 'Vigência: ' + Format('%s a %s', [DateToStr(DMNCM.AcBrIBPT.VigenciaInicio), DateToStr(DMNCM.AcBrIBPT.VigenciaFim)]);
      lblVigencia.Refresh;
      for I := 0 to (DMNCM.AcBrIBPT.Itens.Count - 1) do
      begin
        x := x + 1;

        if ((Trim(DMNCM.AcBrIBPT.Itens[I].NCM) <> EmptyStr) and
           (DMNCM.AcBrIBPT.Itens[I].NCM <> '00000000') and
           (Trim(DMNCM.AcBrIBPT.Itens[I].Excecao) = EmptyStr))
        then
        begin
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE OR INSERT INTO tb_ncm       ');
          Query.SQL.Add('            (ncm_codigo,            ');
          Query.SQL.Add('             ncm_descricao,         ');
          Query.SQL.Add('             ncm_tipo,              ');
          Query.SQL.Add('             ncm_aliq_nac,          ');
          Query.SQL.Add('             ncm_aliq_imp,          ');
          Query.SQL.Add('             ncm_aliq_est,          ');
          Query.SQL.Add('             ncm_status,            ');
          Query.SQL.Add('             ncm_aliq_mun)          ');
          Query.SQL.Add('     VALUES (:ncm_codigo,           ');
          Query.SQL.Add('             :ncm_descricao,        ');
          Query.SQL.Add('             :ncm_tipo,             ');
          Query.SQL.Add('             :ncm_aliq_nac,         ');
          Query.SQL.Add('             :ncm_aliq_imp,         ');
          Query.SQL.Add('             :ncm_aliq_est,         ');
          Query.SQL.Add('             :ncm_status,           ');
          Query.SQL.Add('             :ncm_aliq_mun)         ');
          Query.SQL.Add('     MATCHING (ncm_codigo)          ');
          Query.ParamByName('ncm_codigo').AsString        := DMNCM.AcBrIBPT.Itens[I].NCM;
          Query.ParamByName('ncm_descricao').AsString     := Copy(UpperCase(DMNCM.AcBrIBPT.Itens[I].Descricao), 1, 2000);
          Query.ParamByName('ncm_aliq_nac').AsString      := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].FederalNacional), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_aliq_imp').AsString      := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].FederalImportado), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_aliq_est').AsString      := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].Estadual), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_status').AsString        := 'A';
          Query.ParamByName('ncm_aliq_mun').AsString      := StringReplace(FloatToStr(DMNCM.AcBrIBPT.Itens[I].Municipal), ',','.', [rfReplaceAll, rfIgnoreCase]);
          Query.ParamByName('ncm_tipo').AsString          := TabelaToString(DMNCM.AcBrIBPT.Itens[I].Tabela);
          Query.ExecSQL;
        end;
        pbStatus.Position := x;
        pbStatus.Refresh;
      end;
      MessageDlg('Dados atualizados com sucesso.', mtInformation, [mbOK], 0);
    finally
      Query.Close;
      if (DMNCM.fdtrnsNCM.Active) then
        DMNCM.fdtrnsNCM.CommitRetaining;
    end;
  end;
end;

procedure TfrmManImportarTabIBPT.AtualizarTabelaOutros(pArquivo: string);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, x      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vCodNCM: String;
  vFimVigencia : TDate;

  Query: TFDQuery;
  vNCM: TNCM;
begin
  inherited;

  Query       := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNCM.fdtrnsNCM;

  UClassNCM.AtualizarStatusNCM;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    UClassGlobal.TGlobal.GetInstance.EmpId := 1;

    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := pArquivo;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    x := 0;

    //Seto os valores na progress bar
    pbStatus.Position := 1;
    pbStatus.Properties.Min := 1;
    pbStatus.Properties.Max := NrLinhas;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := EmptyStr;
      vCodNCM := EmptyStr;
      vFimVigencia := 0;

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            1 : vCodNCM := VarToStr(RangeMatrix[K, r]);
            3 : vFimVigencia := VarToDateTime(RangeMatrix[K, r]);
          end;
        end;
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      x := x + 1;

      if (vCodNCM <> EmptyStr) then
      begin
        vNCM := UClassNCM.RetornarDadosNCM(vCodNCM);

        Query.SQL.Clear;
        Query.SQL.Add(' UPDATE OR INSERT INTO tb_ncm       ');
        Query.SQL.Add('            (ncm_codigo,            ');
        Query.SQL.Add('             ncm_descricao,         ');
        Query.SQL.Add('             ncm_aliq_nac,          ');
        Query.SQL.Add('             ncm_aliq_imp,          ');
        Query.SQL.Add('             ncm_aliq_est,          ');
        Query.SQL.Add('             ncm_status,            ');
        Query.SQL.Add('             ncm_aliq_mun)          ');
        Query.SQL.Add('     VALUES (:ncm_codigo,           ');
        Query.SQL.Add('             :ncm_descricao,        ');
        Query.SQL.Add('             :ncm_aliq_nac,         ');
        Query.SQL.Add('             :ncm_aliq_imp,         ');
        Query.SQL.Add('             :ncm_aliq_est,         ');
        Query.SQL.Add('             :ncm_status,           ');
        Query.SQL.Add('             :ncm_aliq_mun)         ');
        Query.SQL.Add('     MATCHING (ncm_codigo)          ');
        Query.ParamByName('ncm_codigo').AsString        := vCodNCM;

        if (vNCM.NcmCodigo = EmptyStr) then
          Query.ParamByName('ncm_descricao').AsString     := 'Importado ' + vCodNCM;

        if (vFimVigencia < getNow) and (vFimVigencia > 0) then
          Query.ParamByName('ncm_status').AsString := 'I'
        else
          Query.ParamByName('ncm_status').AsString := 'A';

        Query.ExecSQL;
      end;

      pbStatus.Position := x;
      pbStatus.Refresh;
    end;
  finally
    Query.Close;
    if (DMNCM.fdtrnsNCM.Active) then
      DMNCM.fdtrnsNCM.CommitRetaining;

    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarTabIBPT.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
  begin
    edtArquivo.Text := dlgOpenPicPicture.FileName;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmManImportarTabIBPT.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImportarTabIBPT.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtArquivo.Text) <> EmptyStr) then
  begin
    if FileExists(Trim(edtArquivo.Text)) then
    begin
      if rdOpcao.ItemIndex = 0 then
        AtualizarTabelaIBPT(Trim(edtArquivo.Text))
      else
        AtualizarTabelaOutros(Trim(edtArquivo.Text));
    end;
  end;
end;

procedure TfrmManImportarTabIBPT.btnDownloadClick(Sender: TObject);
begin
  inherited;
  //Puxa do ftp
  try
    lblArquivo.Visible := True;

    if FileExists(ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv') then
     DeleteFile(ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv');

    lblArquivo.Caption := 'Deletando arquivo.';
    lblArquivo.Refresh;

    lblArquivo.Caption := 'Aguarde download.';
    lblArquivo.Refresh;

    TGlobal.GetInstance.BaixarArquivoFTP('www.parmatech.com.br',
                                         'parmatech',
                                         'gestor2020',
                                         'TabelaIBPT.csv',
                                         ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv',
                                         21);

    lblArquivo.Caption := 'Arquivo baixado.';
    lblArquivo.Refresh;

    edtArquivo.Text := ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv';
    edtArquivo.Refresh;

    Sleep(1000);

    btnConfirmarClick(Self);

    btnCancelarClick(Self);
  except
    raise Exception.Create('Erro ao receber arquivo do Servidor.');
  end;
end;

procedure TfrmManImportarTabIBPT.FormShow(Sender: TObject);
begin
  inherited;
  if FileExists(ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv') then
    DeleteFile(ExtractFilePath(Application.ExeName) + 'TabelaIBPT.csv');
end;

end.
