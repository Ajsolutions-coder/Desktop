unit UManAtualizarDadosProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.Buttons, Vcl.StdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmManAtualizarDadosProduto = class(TFrmManPadrao)
    pnl2: TPanel;
    dlgOpen2: TOpenDialog;
    lblStatus: TLabel;
    lblStatus2: TLabel;
    Panel1: TPanel;
    grpSubGrupo: TGroupBox;
    edtSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    GroupBox1: TGroupBox;
    edtCaminho: TEdit;
    spbParmasoft: TSpeedButton;
    chkIncluir: TCheckBox;
    procedure spbParmasoftClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtSubGrupoButtonClick(Sender: TObject);
    procedure edtSubGrupoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AbrirConexaoOrigem(pCaminho : string);
    procedure FiltarDadosDestino();
    procedure AtualizarDadosDestino(pContador: Integer);
    procedure CarregarDadosSubGrupo;
    procedure IncluirItemDestino();
    procedure IncluirDadosDestino(pContador: Integer);
  public
    { Public declarations }
  end;

var
  frmManAtualizarDadosProduto: TfrmManAtualizarDadosProduto;
  qryProdutoOrigem: TFDQuery;

implementation

uses
  UDMBase, UDmAtualizarDadosProdutos, UClassGlobal, UClassProdSubGrupo, UDMProdSubGrupo, UntPesquisar;

{$R *.dfm}

procedure TfrmManAtualizarDadosProduto.AbrirConexaoOrigem(pCaminho: string);
begin
  try
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Database'] := trim(pCaminho);
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
    DMAtualizarDadosProdutos.FDPhysFBDriverLink1.VendorLib := dmbase.fdlnkBase.VendorLib;
    DMAtualizarDadosProdutos.conOrigem.Connected := True;
    btnConfirmar.Enabled := True;
    btnCancelar.Enabled := False;
  except
    ShowMessage('Falha ao concectao ao banco de dados de ORIGEM.');
  end;
  if (DMAtualizarDadosProdutos.conOrigem.Connected = true) then
  begin
    //ShowMessage('Base de ORIGEM conectada com sucesso! - Pronto para iniciar atualização.');
    lblStatus.Caption := 'Base de ORIGEM conectada com sucesso!' +
                         sLineBreak +
                         'Pronto para iniciar atualização.';
    lblStatus.Refresh;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarDadosDestino(pContador: Integer);
var
  QueryTrib, QueryProd, QueryInsert: TFDQuery;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.ParamByName('prdc_cod_barras').AsString := Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_COD_BARRAS.AsString);
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Open();

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Eof) do
      begin
        lblStatus2.Caption := 'Destino: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsString +
                              sLineBreak +
                              'Origem: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDC_PRODUTO.AsString;
        lblStatus2.Refresh;

        //Atualiza tabela tributação
        try
          try
            QueryTrib := TFDQuery.Create(nil);
            QueryTrib.Connection := DMBase.fdconBase;
            QueryTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryTrib.Close;
            QueryTrib.SQL.Clear;
            QueryTrib.SQL.Add(' update TB_PRODUTO_TRIBUTO                                 ');
            QueryTrib.SQL.Add(' set PRDT_TIPO_PRODUTO = :PRDT_TIPO_PRODUTO,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_CST = :PRDT_ICMS_CST,                       ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ALIQ = :PRDT_ICMS_ALIQ,                     ');
            QueryTrib.SQL.Add('     PRDT_IPI_CST = :PRDT_IPI_CST,                         ');
            QueryTrib.SQL.Add('     PRDT_IPI_ALIQ = :PRDT_IPI_ALIQ,                       ');
            QueryTrib.SQL.Add('     PRDT_PIS_CST_SAI = :PRDT_PIS_CST_SAI,                 ');
            QueryTrib.SQL.Add('     PRDT_PIS_NAT = :PRDT_PIS_NAT,                         ');
            QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_SAI = :PRDT_PIS_ALIQ_SAI,               ');
            QueryTrib.SQL.Add('     PRDT_PIS_CST_ENT = :PRDT_PIS_CST_ENT,                 ');
            QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_ENT = :PRDT_PIS_ALIQ_ENT,               ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_CST_SAI = :PRDT_CONFINS_CST_SAI,         ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_NAT = :PRDT_CONFINS_NAT,                 ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_SAI = :PRDT_CONFINS_ALIQ_SAI,       ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_CST_ENT = :PRDT_CONFINS_CST_ENT,         ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_ENT = :PRDT_CONFINS_ALIQ_ENT,       ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ORIGEM = :PRDT_ICMS_ORIGEM,                 ');
            QueryTrib.SQL.Add('     PRDT_ICMS_CSOSN = :PRDT_ICMS_CSOSN,                   ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ALIQ_CRED = :PRDT_ICMS_ALIQ_CRED,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_MVA = :PRDT_ICMS_MVA,                       ');
            QueryTrib.SQL.Add('     PRDT_TRIBUTACAO_ECF = :PRDT_TRIBUTACAO_ECF,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_MOD_BC = :PRDT_ICMS_MOD_BC,                 ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_MOD_BC = :PRDT_ICMS_ST_MOD_BC,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_ALIQ = :PRDT_ICMS_ST_ALIQ,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_RED_BC = :PRDT_ICMS_ST_RED_BC,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_RED_BC = :PRDT_ICMS_RED_BC,                 ');
            QueryTrib.SQL.Add('     PRDT_CEST = :PRDT_CEST,                               ');
            QueryTrib.SQL.Add('     PRDT_CEST_NCM = :PRDT_CEST_NCM,                       ');
            QueryTrib.SQL.Add('     PRDT_CALCULA_FCI = :PRDT_CALCULA_FCI,                 ');
            QueryTrib.SQL.Add('     PRDT_CODIGO_FCI = :PRDT_CODIGO_FCI,                   ');
            QueryTrib.SQL.Add('     PRDT_CONTEUDO_IMPORTACAO = :PRDT_CONTEUDO_IMPORTACAO, ');
            QueryTrib.SQL.Add('     PRDT_FCP_ALIQ = :PRDT_FCP_ALIQ,                       ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_ALIQ = :PRDT_FCP_ST_ALIQ,                 ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_BC_RET = :PRDT_FCP_ST_BC_RET,             ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_VALOR_RET = :PRDT_FCP_ST_VALOR_RET,       ');
            QueryTrib.SQL.Add('     PRDT_ST_BC_RET = :PRDT_ST_BC_RET,                     ');
            QueryTrib.SQL.Add('     PRDT_ST_VALOR_RET = :PRDT_ST_VALOR_RET,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_VALOR_RET = :PRDT_ICMS_VALOR_RET,           ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_ALIQ_RET = :PRDT_FCP_ST_ALIQ_RET,         ');
            QueryTrib.SQL.Add('     PRDT_MOT_DESON = :PRDT_MOT_DESON,                     ');
            QueryTrib.SQL.Add('     PRDT_COD_BENEF = :PRDT_COD_BENEF,                     ');
            QueryTrib.SQL.Add('     PRDT_DIF_ALIQ = :PRDT_DIF_ALIQ                        ');
            QueryTrib.SQL.Add(' where (PRDT_EMPRESA = :PRDT_EMPRESA) and                  ');
            QueryTrib.SQL.Add('       (PRDT_PRODUTO = :PRDT_PRODUTO)                      ');
            QueryTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_TIPO_PRODUTO.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CST.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_IPI_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_CST.AsString;
            QueryTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_SAI.AsString;
            QueryTrib.ParamByName('PRDT_PIS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_NAT.AsString;
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_SAI.AsCurrency;
            QueryTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_ENT.AsString;
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_ENT.AsCurrency;
            QueryTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_SAI.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_NAT.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_SAI.AsCurrency;
            QueryTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_ENT.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_ENT.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ORIGEM.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CSOSN.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ_CRED.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MVA.AsCurrency;
            QueryTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_TRIBUTACAO_ECF.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MOD_BC.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_MOD_BC.AsInteger;
            QueryTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_RED_BC.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_RED_BC.AsCurrency;
            QueryTrib.ParamByName('PRDT_CEST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST.AsString;
            QueryTrib.ParamByName('PRDT_CEST_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST_NCM.AsString;
            QueryTrib.ParamByName('PRDT_CALCULA_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CALCULA_FCI.AsString;
            QueryTrib.ParamByName('PRDT_CODIGO_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CODIGO_FCI.AsString;
            QueryTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONTEUDO_IMPORTACAO.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_BC_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_BC_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_MOT_DESON').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_MOT_DESON.AsInteger;
            QueryTrib.ParamByName('PRDT_COD_BENEF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_COD_BENEF.AsString;
            QueryTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_DIF_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryTrib.ParamByName('PRDT_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
            QueryTrib.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
            QueryTrib.ExecSQL;
            QueryTrib.Close;
          finally
            FreeAndNil(QueryTrib);
          end;

          //Atualiza tabela produto
          try
            QueryProd := TFDQuery.Create(nil);
            QueryProd.Connection := DMBase.fdconBase;
            QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryProd.Close;
            QueryProd.SQL.Clear;
            QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
            QueryProd.SQL.Add(' set PRD_NCM = :PRD_NCM                                    ');
            QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
            QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
            QueryProd.ParamByName('PRD_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRD_NCM.AsString;
            QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
            QueryProd.ExecSQL;
            QueryProd.Close;
          finally
            FreeAndNil(QueryProd);
          end;

        except
          on E : Exception do
          begin
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO), mtWarning, [mbOK], 0);
          end;
        end;

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Next
      end;
    end
    else
    begin
      //Atualiza tabela produto
      try
        QueryProd := TFDQuery.Create(nil);
        QueryProd.Connection := DMBase.fdconBase;
        QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
        QueryProd.Close;
        QueryProd.SQL.Clear;
        QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
        QueryProd.SQL.Add(' set PRD_SUBGRUPO = :PRD_SUBGRUPO                          ');
        QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
        QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
        QueryProd.ParamByName('PRD_SUBGRUPO').AsInteger := StrToIntDef(edtSubGrupo.Text, 0);
        QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
        QueryProd.ExecSQL;
        QueryProd.Close;
      finally
        FreeAndNil(QueryProd);
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Close;
  end;
end;

procedure TfrmManAtualizarDadosProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAtualizarDadosProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (edtSubGrupo.Text = EmptyStr) then
  begin
    edtSubGrupo.SetFocus;
    raise Exception.Create('Sub Grupo não informado.');
  end;

  FiltarDadosDestino;

  if (chkIncluir.Checked = True) then
    IncluirItemDestino;
end;

procedure TfrmManAtualizarDadosProduto.CarregarDadosSubGrupo;
var
  vSubGrupo: TProdSubGrupo;
begin
  edtDescricaoSubGrupo.Clear;
  if (edtSubGrupo.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupo.Text));
  try
    edtDescricaoSubGrupo.Text := vSubGrupo.PSubGrupoNome;
    if (vSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtDescricaoSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.FiltarDadosDestino;
var
  i: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Open();

    i := 0;

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Eof) do
      begin
        i := i + 1;

        lblStatus.Caption := 'Atualizando ' +
                             FormatFloat('########0', i) +
                             ' de ' +
                             FormatFloat('########0', DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.RecordCount);
        lblStatus.Refresh;

        AtualizarDadosDestino(i);

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Next
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Close;
    btnCancelar.Enabled := True;
  end;
end;

procedure TfrmManAtualizarDadosProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdSubGrupo.FecharQueryLista;
end;

procedure TfrmManAtualizarDadosProduto.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Enabled := False;
  // Abrir Query Lista Grupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
end;

procedure TfrmManAtualizarDadosProduto.IncluirDadosDestino(pContador: Integer);
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib: TFDQuery;
  vCodProd: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_cod_barras').AsString := Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString);
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Open();

    if (DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Eof) do
      begin
        lblStatus2.Caption := 'Destino: ' + DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO.AsString +
                              sLineBreak +
                              'Origem: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_PRODUTO.AsString;
        lblStatus2.Refresh;

        try
          //Atualiza tabela produto
          try
            QueryProd := TFDQuery.Create(nil);
            QueryProd.Connection := DMBase.fdconBase;
            QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryProd.Close;
            QueryProd.SQL.Clear;
            QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
            QueryProd.SQL.Add(' set PRD_DESCRICAO = :PRD_DESCRICAO                        ');
            QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
            QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
            QueryProd.ParamByName('PRD_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString;
            QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO.AsInteger;
            QueryProd.ExecSQL;
            QueryProd.Close;
          finally
            FreeAndNil(QueryProd);
          end;

        except
          on E : Exception do
          begin
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR), mtWarning, [mbOK], 0);
          end;
        end;

        DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Next
      end;
    end
    else
    begin
      if (chkIncluir.Checked = True) then
      begin
        if ((DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString <> 'B') and
           (Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString) <> EmptyStr))
        then
        begin
          vCodProd := 0;

          try
            QueryInsert := TFDQuery.Create(nil);
            QueryInsert.Connection := DMBase.fdconBase;
            QueryInsert.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsert.Close;
            QueryInsert.SQL.Clear;
            QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
            QueryInsert.SQL.Add('                         PRD_ID,                           ');
            QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
            QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
            QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
            QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
            QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
            QueryInsert.SQL.Add('                         PRD_UN_COMPRA,                    ');
            QueryInsert.SQL.Add('                         PRD_UN_VENDA,                     ');
            QueryInsert.SQL.Add('                         PRD_NCM,                          ');
            QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
            QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO,                  ');
            QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
            QueryInsert.SQL.Add('                         PRD_ESTOQUE,                      ');
            QueryInsert.SQL.Add('                         PRD_ESTOQUE_NF,                   ');
            QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
            QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
            QueryInsert.SQL.Add('         :PRD_ID,                                          ');
            QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
            QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
            QueryInsert.SQL.Add('         :PRD_GRUPO,                                       ');
            QueryInsert.SQL.Add('         :PRD_SUBGRUPO,                                    ');
            QueryInsert.SQL.Add('         :PRD_MARCA,                                       ');
            QueryInsert.SQL.Add('         :PRD_UN_COMPRA,                                   ');
            QueryInsert.SQL.Add('         :PRD_UN_VENDA,                                    ');
            QueryInsert.SQL.Add('         :PRD_NCM,                                         ');
            QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
            QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO,                                 ');
            QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
            QueryInsert.SQL.Add('         :PRD_ESTOQUE,                                     ');
            QueryInsert.SQL.Add('         :PRD_ESTOQUE_NF,                                  ');
            QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

            vCodProd := TGlobal.GetInstance.proximoID('TB_PRODUTO');

            QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
            QueryInsert.ParamByName('PRD_STATUS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS.AsString;
            QueryInsert.ParamByName('PRD_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString;
            QueryInsert.ParamByName('PRD_GRUPO').AsInteger := 1;
            QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := StrToIntDef(edtSubGrupo.Text, 0);
            QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := 'UN';
            QueryInsert.ParamByName('PRD_UN_VENDA').AsString := 'UN';
            QueryInsert.ParamByName('PRD_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_NCM.AsString;
            QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString;
            QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

            QueryInsert.ExecSQL;
            QueryInsert.Close;
          finally
            FreeAndNil(QueryInsert);
          end;

          try
            QueryInsertBar := TFDQuery.Create(nil);
            QueryInsertBar.Connection := DMBase.fdconBase;
            QueryInsertBar.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsertBar.Close;
            QueryInsertBar.SQL.Clear;
            QueryInsertBar.SQL.Add(' insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,          ');
            QueryInsertBar.SQL.Add('                                    PRDC_PRODUTO,          ');
            QueryInsertBar.SQL.Add('                                    PRDC_COD_BARRAS,       ');
            QueryInsertBar.SQL.Add('                                    PRDC_SEQUENCIA,        ');
            QueryInsertBar.SQL.Add('                                    PRDC_PRINCIPAL,        ');
            QueryInsertBar.SQL.Add('                                    PRDC_CONVERSAO)        ');
            QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                    ');
            QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                    ');
            QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                 ');
            QueryInsertBar.SQL.Add('         :PRDC_SEQUENCIA,                                  ');
            QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL,                                  ');
            QueryInsertBar.SQL.Add('         :PRDC_CONVERSAO)                                  ');

            QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
            QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString;
            QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_SEQUENCIA.AsInteger;
            QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_PRINCIPAL.AsString;
            QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_CONVERSAO.AsString;

            QueryInsertBar.ExecSQL;
            QueryInsertBar.Close;
          finally
            FreeAndNil(QueryInsert);
          end;

          try
            QueryInsertTrib := TFDQuery.Create(nil);
            QueryInsertTrib.Connection := DMBase.fdconBase;
            QueryInsertTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsertTrib.Close;
            QueryInsertTrib.SQL.Clear;
            QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_TIPO_PRODUTO,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CST,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_IPI_CST,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_IPI_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_SAI,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_NAT,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_SAI,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_ENT,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_ENT,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_SAI,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_NAT,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_SAI,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_ENT,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_ENT,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ORIGEM,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CSOSN,                 ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ_CRED,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MVA,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_TRIBUTACAO_ECF,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MOD_BC,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_MOD_BC,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_ALIQ,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_RED_BC,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_RED_BC,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CEST,                       ');
            QueryInsertTrib.SQL.Add('                                PRDT_CEST_NCM,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_CALCULA_FCI,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CODIGO_FCI,                 ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONTEUDO_IMPORTACAO,        ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_BC_RET,              ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_VALOR_RET,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_ST_BC_RET,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_ST_VALOR_RET,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_VALOR_RET,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ_RET,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_MOT_DESON,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_COD_BENEF,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_DIF_ALIQ)                   ');
            QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_TIPO_PRODUTO,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CST,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_IPI_CST,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_IPI_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_SAI,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_NAT,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_SAI,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_ENT,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_ENT,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_SAI,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_NAT,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_SAI,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_ENT,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_ENT,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ORIGEM,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CSOSN,                 ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ_CRED,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MVA,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_TRIBUTACAO_ECF,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MOD_BC,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_MOD_BC,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_ALIQ,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_RED_BC,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_RED_BC,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CEST,                       ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CEST_NCM,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CALCULA_FCI,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CODIGO_FCI,                 ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONTEUDO_IMPORTACAO,        ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_BC_RET,              ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_VALOR_RET,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ST_BC_RET,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ST_VALOR_RET,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_VALOR_RET,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ_RET,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_MOT_DESON,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_COD_BENEF,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_DIF_ALIQ)                   ');
            QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
            QueryInsertTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TIPO_PRODUTO.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CST.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_IPI_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST.AsString;
            QueryInsertTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_SAI.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_NAT.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_SAI.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_ENT.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_ENT.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_SAI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_NAT.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_SAI.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_ENT.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_ENT.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ORIGEM.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CSOSN.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ_CRED.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MVA.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TRIBUTACAO_ECF.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MOD_BC.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_MOD_BC.AsInteger;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_RED_BC.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_RED_BC.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CEST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST.AsString;
            QueryInsertTrib.ParamByName('PRDT_CEST_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST_NCM.AsString;
            QueryInsertTrib.ParamByName('PRDT_CALCULA_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CALCULA_FCI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CODIGO_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CODIGO_FCI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONTEUDO_IMPORTACAO.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_BC_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_BC_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_MOT_DESON').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_MOT_DESON.AsInteger;
            QueryInsertTrib.ParamByName('PRDT_COD_BENEF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_COD_BENEF.AsString;
            QueryInsertTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_DIF_ALIQ.AsCurrency;
            QueryInsertTrib.ExecSQL;
            QueryInsertTrib.Close;
          finally
            FreeAndNil(QueryInsertTrib);
          end;

        end;
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
  end;
end;

procedure TfrmManAtualizarDadosProduto.IncluirItemDestino;
var
  i: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.ParamByName('prdc_empresa').AsInteger := 1;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Open();

    i := 0;

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Eof) do
      begin
        i := i + 1;

        lblStatus.Caption := 'Atualizando ' +
                             FormatFloat('########0', i) +
                             ' de ' +
                             FormatFloat('########0', DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.RecordCount);
        lblStatus.Refresh;

        IncluirDadosDestino(i);

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Next
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Close;
    btnCancelar.Enabled := True;
  end;
end;

procedure TfrmManAtualizarDadosProduto.spbParmasoftClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminho.Text := dlgOpen2.FileName;
    AbrirConexaoOrigem(edtCaminho.Text);
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados FDB válido!');
end;

end.
