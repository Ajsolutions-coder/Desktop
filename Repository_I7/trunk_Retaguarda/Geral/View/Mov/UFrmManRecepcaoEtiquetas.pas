unit UFrmManRecepcaoEtiquetas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxTextEdit, cxDBEdit, FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit,
  cxCalendar, Vcl.Mask, JvExMask, JvToolEdit;

type
  TFrmManRecepcaoEtiquetas = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    edtBarras: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    edtCostureiro: TcxTextEdit;
    edtSequencia: TcxTextEdit;
    edtControle: TcxTextEdit;
    edtProduto: TcxTextEdit;
    edtPontos: TcxTextEdit;
    pnl3: TPanel;
    lbl1: TLabel;
    edtEmissao: TJvDateEdit;
    procedure edtBarrasExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEtiqueta(pControle: Integer; pSequencia: Integer);
    procedure CarregarDadosCapa(pControle: Integer);
    procedure GravarStatusImpressao(pEtiqueta: Integer; pSeq: Integer; pEmissao: TDateTime);
    procedure GravarQtdeRecepcionada(pEtiqueta: Integer);

  public
    { Public declarations }
  end;

var
  FrmManRecepcaoEtiquetas: TFrmManRecepcaoEtiquetas;

implementation

{$R *.dfm}

uses UClassEtiqueta, UClassEtiquetaItens, UCadPadrao, UClassGlobal,
  UDMEtiquetaItens, UDMBase, UDMEtiqueta;


procedure TFrmManRecepcaoEtiquetas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Etiqueta Itens?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassEtiquetaItens.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEtiquetasItens.fdtrnsETIQUETASITENS), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManRecepcaoEtiquetas.btnConfirmarClick(Sender: TObject);
var
   Contr, Seq : Integer;
   Emissao    : TDateTime;
begin
  inherited;
  Contr   := StrToInt(edtControle.Text);
  Seq     := StrToInt(edtSequencia.Text);
  Emissao := StrToDate(edtEmissao.Text);
  //if MessageDlg('Confirma a recepção desta etiqueta?', mtConfirmation, mbYesNo, 0) = mrYes then
  //   begin
        GravarStatusImpressao(Contr, Seq, Emissao);
        CarregarDadosCapa(Contr);
  //   end;
  edtBarras.Clear;
  //edtControle.Clear;
  //edtProduto.Clear;
  //edtPontos.Clear;
  //edtCostureiro.Clear;
  //edtSequencia.Clear;
  edtBarras.SetFocus;
end;

procedure TFrmManRecepcaoEtiquetas.CarregarDadosCapa(pControle: Integer);
Var
  objEtiqueta  : TEtiqueta;
  pRecepcionada: Integer;
begin
  //edtProduto.Clear;
  //edtPontos.Clear;
  //edtCostureiro.Clear;
  //edtSequencia.Clear;

  objEtiqueta := TEtiqueta.Create;
  try
    //Carregando o objeto
    objEtiqueta := UClassEtiqueta.RetornaDadosMarca(pControle);

    {Caso não encontrar para o ID informado}
    if (objEtiqueta.etiq_id = 0) then
    begin
      MessageDlg('Etiqueta já recolhida. Verifique!', mtWarning, [mbOK], 0);
      edtBarras.clear;
      edtBarras.SetFocus;
      Exit;
    end;

    //Carregando os campos
    pRecepcionada := objEtiqueta.Etiq_qtde_recepcionada;
    UClassEtiqueta.AtualizarRecepcionadaCapa(pControle, pRecepcionada);
  finally
    objEtiqueta.Free;
  end;
end;

procedure TFrmManRecepcaoEtiquetas.CarregarDadosEtiqueta(pControle: Integer; pSequencia: Integer);
Var
  objEtiquetaItens : TEtiquetaItens;
begin
  edtProduto.Clear;
  edtPontos.Clear;
  edtCostureiro.Clear;
  edtSequencia.Clear;

  objEtiquetaItens := TEtiquetaItens.Create;
  try
    //Carregando o objeto
    objEtiquetaItens := UClassEtiquetaItens.BuscarEtiquetaItem(pControle, pSequencia);

    {Caso não encontrar para o ID informado}
    if (objEtiquetaItens.etqti_id = 0) then
    begin
      MessageDlg('Etiqueta já recolhida. Verifique!', mtWarning, [mbOK], 0);
      edtBarras.clear;
      edtBarras.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtControle.Text       := IntToStr(objEtiquetaItens.etqti_etiqueta);
    edtProduto.Text        := objEtiquetaItens.prd_descricao;
    edtPontos.Text         := FloatToStrf(objEtiquetaItens.etq_pontos,ffNumber,2,2);
    edtCostureiro.Text     := objEtiquetaItens.cost_nome;
    edtSequencia.Text      := IntToStr(objEtiquetaItens.etqti_sequencia);
  finally
    objEtiquetaItens.Free;
  end;
end;

procedure TFrmManRecepcaoEtiquetas.edtBarrasExit(Sender: TObject);
var
   ControleBarras : string;
   Controle       : Integer;
   SequenciaBarras: string;
   Sequencia      : Integer;
   vObjEtiquetaItens: TEtiquetaItens;
begin
   inherited;
    vObjEtiquetaItens := TEtiquetaItens.Create;

   if (edtBarras.Text <> '') then
   begin
      if Length(edtBarras.text) = 12  then
         begin
            ControleBarras := Copy(edtBarras.Text, 1, 6);
            Controle       := StrToInt(ControleBarras);
            SequenciaBarras := Copy(edtBarras.Text, 7, 4);
            Sequencia       := StrToInt(SequenciaBarras);
            CarregarDadosEtiqueta(Controle, Sequencia);

            vObjEtiquetaItens := UClassEtiquetaItens.BuscarEtiquetaItem(Controle, Sequencia);

            if (vObjEtiquetaItens.etqti_id > 0) then
            begin
              btnConfirmar.Click;
            end
         end
      else
         begin
            MessageDlg('Formato do campo fora do padrão. Verifique!', mtWarning, [mbOK], 0);
            edtBarras.clear;
            edtBarras.SetFocus;
            Exit;
         end;
   end;
end;

procedure TFrmManRecepcaoEtiquetas.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.Pages[0].Caption := '';
  edtEmissao.Text := DateToStr(Date());
  edtBarras.SetFocus;
end;

procedure TFrmManRecepcaoEtiquetas.GravarQtdeRecepcionada(pEtiqueta: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiqueta.fdtrnsEtiqueta;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_etiquetas set                         ');
    Query.SQL.Add('   etq_qtde_recepcionada = ''S''                       ');
    Query.SQL.Add(' where (etqti_empresa = :etqti_empresa) and      ');
    Query.SQL.Add('       (etqti_etiqueta = :etqti_etiqueta) and    ');
    Query.SQL.Add('       (etqti_sequencia = :etqti_sequencia)      ');
    Query.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('etqti_etiqueta').AsInteger := pEtiqueta;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMEtiquetasItens.fdtrnsETIQUETASITENS.Active) then
    DMEtiquetasItens.fdtrnsETIQUETASITENS.CommitRetaining;
end;

procedure TFrmManRecepcaoEtiquetas.GravarStatusImpressao(pEtiqueta, pSeq: Integer; pEmissao: TDateTime);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasItens.fdtrnsETIQUETASITENS;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_etiqueta_itens set                         ');
    Query.SQL.Add('   etqti_recolhida = ''S'',                           ');
    Query.SQL.Add('   etqti_data_recolhida = :etqti_data_recolhida       ');
    Query.SQL.Add(' where (etqti_empresa = :etqti_empresa) and           ');
    Query.SQL.Add('       (etqti_etiqueta = :etqti_etiqueta) and         ');
    Query.SQL.Add('       (etqti_sequencia = :etqti_sequencia)           ');
    Query.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('etqti_etiqueta').AsInteger := pEtiqueta;
    Query.ParamByName('etqti_sequencia').AsInteger := pSeq;
    Query.ParamByName('etqti_data_recolhida').AsDate := pEmissao;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMEtiquetasItens.fdtrnsETIQUETASITENS.Active) then
    DMEtiquetasItens.fdtrnsETIQUETASITENS.CommitRetaining;
end;

end.
