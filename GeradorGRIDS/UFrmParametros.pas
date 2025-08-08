unit UFrmParametros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinsDefaultPainters, Vcl.StdCtrls, cxButtons, ACBrBase,
  ACBrEnterTab, Datasnap.Provider, Datasnap.DBClient, dxSkinBlack, dxSkinBlue,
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
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmParametros = class(TForm)
    Panel2: TPanel;
    Panel3: TPanel;
    DBGrid1: TDBGrid;
    btnOK: TcxButton;
    cdsParam: TClientDataSet;
    cdsParamNome: TStringField;
    cdsParamTipo: TStringField;
    cdsParamValor: TStringField;
    dstParam: TDataSetProvider;
    dsParam: TDataSource;
    cdsParamid: TIntegerField;
    btnCancelar: TcxButton;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1Exit(Sender: TObject);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure cdsParamAfterScroll(DataSet: TDataSet);
    procedure btnCancelarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmParametros: TFrmParametros;
  vGrupo: String;
implementation

uses unitfrmGeradorSql, UClassProduto, UClassCliente, UntPesquisar, UDMCliente,
  UClassFornecedor, UDMFornecedor, UPesquisarProduto, UClassVendedor,
  UDMVendedor, UClassProdGrupo, UDMProdGrupo, UClassProdSubGrupo,
  UDMProdSubGrupo, UClassNaturezaOperacao, UDMNaturezaOperacao, UClassConta,
  UDMConta, UClassEmpresa, UDMEmpresa;
{$R *.dfm}

procedure TFrmParametros.btnCancelarClick(Sender: TObject);
begin
    FrmParametros.tag := 999;
    Close;
end;

procedure TFrmParametros.btnOKClick(Sender: TObject);
begin
  cdsParam.DisableControls;
  cdsParam.First;
  while not cdsParam.Eof do
  begin
    if trim(cdsParamValor.AsString) = '' then
    begin
      ShowMessage('Preencha todos os parâmetros!');
      cdsParam.EnableControls;
      cdsParam.first;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      exit;
    end;
    cdsParam.next;
  end;
  FrmParametros.tag := 0;
  close;
end;

procedure TFrmParametros.cdsParamAfterScroll(DataSet: TDataSet);
begin
 if cdsParamTipo.asstring = 'Data' then
      cdsParamValor.EditMask := '!99/99/9999;1;_'
    else
      cdsParamValor.EditMask := '';
end;

procedure TFrmParametros.DBGrid1ColEnter(Sender: TObject);
begin
  if cdsParamTipo.AsString = 'Data' then
    cdsParamValor.EditMask := '!99/99/9999;1;_'
  else
    cdsParamValor.EditMask := '';
end;

procedure TFrmParametros.DBGrid1DblClick(Sender: TObject);
begin
      cdsParam.edit;
      if cdsParamNome.asString = upperCase('PRODUTO') then
      begin
        if uClassProduto.AbrirPesquisaProduto('R', '', 0) > 0  then
        begin
          try
          cdsParamValor.AsString := IntToStr(FrmPesquisarProdutos.vIDProduto);
          except
          cdsParamValor.AsString :='';
          end;
        end
      end
      else
      if cdsParamNome.asString = upperCase('CLIENTE') then
      begin
        UClassCliente.AbrirQueryPesquisa();
        FrmPesquisar := TFrmPesquisar.Create(Self, DmCliente.fdqryPESQUISA_CLIENTE);
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        FrmPesquisar.vCampo_ID := 'PES_ID';
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
        try
          if FrmPesquisar.ShowModal = mrOk then
          begin
            cdsParamValor.AsString := FrmPesquisar.vVariosIds;
          end;
        finally
          UClassCliente.FecharQueryPesquisa();
          FreeAndNil(FrmPesquisar);
        end;
      end
      else
      if cdsParamNome.asString = upperCase('FORNECEDOR') then
      begin
        UClassFornecedor.AbrirQueryPesquisa();
        FrmPesquisar := TFrmPesquisar.Create(Self, DmFornecedor.fdqryPESQUISA_FORNECEDOR);
        FrmPesquisar.vCampo_ID := 'FOR_PESSOA';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
        try
          if FrmPesquisar.ShowModal = mrOk then
          begin
            cdsParamValor.AsString := DmFornecedor.fdqryPESQUISA_FORNECEDORFOR_PESSOA.AsString;
          end;
        finally
          UClassFornecedor.FecharQueryPesquisa();
          FreeAndNil(FrmPesquisar);
        end;
      end
      else
      if cdsParamNome.asString = upperCase('VENDEDOR') then
      begin
        UClassVendedor.AbrirQueryPesquisa();
        FrmPesquisar := TFrmPesquisar.Create(Self, DmVendedor.fdqryPESQUISA_VENDEDOR);
        FrmPesquisar.vCampo_ID := 'VDR_PESSOA';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedores';
        try
          if FrmPesquisar.ShowModal = mrOk then
          begin
            cdsParamValor.AsString := DmVendedor.fdqryPESQUISA_VENDEDORVDR_PESSOA.AsString;
          end;
        finally
          UClassVendedor.FecharQueryPesquisa();
          FreeAndNil(FrmPesquisar);
        end;
      end
      else
      if cdsParamNome.asString = upperCase('GRUPO') then
      begin
        UClassProdGrupo.AbrirQueryPesquisa();
        FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryPESQUISA_GRUPO);
        FrmPesquisar.vCampo_ID := 'PGRU_ID';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Produtos';
        try
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            cdsParamValor.AsString :=  DMProdGrupo.fdqryPESQUISA_GRUPOPGRU_ID.AsString;
            vGrupo :=  cdsParamValor.AsString;
          end;
        finally
          UClassProdGrupo.FecharQueryPesquisa;
          FreeAndNil(FrmPesquisar);
        end;
      end
      else
      if cdsParamNome.asString = upperCase('SUBGRUPO') then
      begin
        UClassProdSubGrupo.AbrirQueryPesquisa(StrToIntDef(vGrupo, 0));
        FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO);
        FrmPesquisar.vCampo_ID := 'PSGR_ID';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Subgrupos Produtos';
        try
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            cdsParamValor.AsString := DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPOPSGR_ID.AsString;
          end;
        finally
          UClassProdSubGrupo.FecharQueryPesquisa;
          FrmPesquisar.Release;
        end;
      end
      else
      if cdsParamNome.asString = upperCase('NATUREZA') then
      begin
        UClassNaturezaOperacao.AbrirQueryPesquisa('V', '');
        FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP);
        FrmPesquisar.vCampo_ID := 'NOP_ID';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        try
          FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            cdsParamValor.AsString := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
          end;
        finally
          UClassNaturezaOperacao.FecharQueryPesquisa();
          FreeAndNil(FrmPesquisar);
        end;
      end
    else
      if cdsParamNome.asString = upperCase('EMPRESA') then
      begin
        UClassEmpresa.AbrirQueryPesquisa(0);
        FrmPesquisar := TFrmPesquisar.Create(Self, DMEMPRESA.fdqryPESQUISA_EMPRESA);
        FrmPesquisar.vCampo_ID := 'EMP_ID';
        FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
        try
          FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresas';
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            cdsParamValor.AsString := DMEmpresa.fdqryPESQUISA_EMPRESAEMP_ID.AsString;
          end;
        finally
          UClassEmpresa.FecharQueryPesquisa();
          FreeAndNil(FrmPesquisar);
        end;
      end
    else
    if cdsParamNome.asString = upperCase('CONTA') then
      begin
        try
          UClassConta.AbrirQueryPesquisa('V', '');
          FrmPesquisar := TFrmPesquisar.Create(Self, DmConta.fdqryPESQUISA_CONTA, 600, 400);
          FrmPesquisar.vCampo_ID := 'CNT_ID';
          FrmPesquisar.cxgrdbtblvwGridDBPesquisa.OptionsSelection.MultiSelect := True;
          FrmPesquisar.Caption := FrmPesquisar.Caption + 'Contas';
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            cdsParamValor.AsString := DmConta.fdqryPESQUISA_CONTACNT_ID.AsString;
          end;
        finally
          UClassConta.FecharQueryPesquisa();
          FrmPesquisar.Release;
        end;
      end;



end;

procedure TFrmParametros.DBGrid1Exit(Sender: TObject);
begin
  cdsParamValor.EditMask := '';
end;

procedure TFrmParametros.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_INSERT) or
    ((Key = VK_DOWN) and (cdsParam.RecNo = cdsParam.RecordCount)) then
    abort
  else if (Key = VK_TAB) and (cdsParam.RecNo = cdsParam.RecordCount) then
  begin
    if (DBGrid1.SelectedIndex = 2) then
      abort;
  end;

  if (Key = 13) and (cdsParam.RecNo <> cdsParam.RecordCount) then
    Key := 9;

  if (Key = 13) and (cdsParam.RecNo = cdsParam.RecordCount) then
    btnOK.SetFocus;

end;

procedure TFrmParametros.FormShow(Sender: TObject);
begin
  FrmParametros.cdsParam.first;
  DBGrid1.SelectedIndex := 2;
  DBGrid1.SetFocus;
  vGrupo := '0';
end;

end.
