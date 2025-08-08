unit UFrmPrincipalGeradorRel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,Menus, DB, DBClient,
  SqlExpr, frxClass, frxRich, frxBarcode, frxCross,
  frxDMPExport,  frxOLE, frxChBox, frxDesgn, frxExportCSV,
  frxExportImage, frxGZip, frxCrypt, frxExportPDF,
  frxExportHTML, frxExportText, frxExportRTF,
  FMTBcd, Provider, frxGradient,CommCtrl,   ActnList, XPStyleActnCtrls, ActnMan, StdCtrls,   INiFiles, System.Actions, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, IBX.IBCustomDataSet, FireDAC.Stan.StorageBin,
  frxFDComponents, Vcl.ToolWin, Vcl.ActnCtrls, Vcl.ActnMenus, JvMenus;

type
  TFrmPrincipalGeradorRel = class(TForm)
    ActionManager1: TActionManager;
    GeradorRelatorio: TAction;
    frxBMPExport1: TfrxBMPExport;
    frxJPEGExport1: TfrxJPEGExport;
    frxTIFFExport1: TfrxTIFFExport;
    frxRTFExport1: TfrxRTFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxPDFExport1: TfrxPDFExport;
    frxCSVExport1: TfrxCSVExport;
    frxGIFExport1: TfrxGIFExport;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    frxPreview: TfrxReport;
    Action1: TAction;
    fdtrnsRel: TFDTransaction;
    fdqry_relatorio: TFDQuery;
    fdqry_relatorioCDARQUIVO: TStringField;
    fdqry_relatorioCDPASTAMAE: TStringField;
    fdqry_relatorioNOME: TStringField;
    fdqry_relatorioDESCRICAO: TStringField;
    fdqry_relatorioARQUIVO: TBlobField;
    FDStanStorageBinLink1: TFDStanStorageBinLink;
    frxFDComponents1: TfrxFDComponents;
    MM_Principal: TMainMenu;
    procedure GeradorRelatorioExecute(Sender: TObject);
    procedure Finalizar1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Action1Execute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private

    { Private declarations }
  public
   procedure ClicaMenuRelatorio(Sender: TObject);
   procedure MontaMenuRelatorio;
   procedure AbreRelatorio(Codigo: string);
    { Public declarations }
  end;

var
  FrmPrincipalGeradorRel: TFrmPrincipalGeradorRel;
  dts_RelPasta, dts_RelSubPasta, dts_Rel, dtsConsulta: TFDQuery;

implementation

uses UnitfrmGeradorRelatorio, UDMBase, UClassGlobal;

{$R *.dfm}

procedure TFrmPrincipalGeradorRel.MontaMenuRelatorio;
var
  I,P,R,menusair, MMPosicao,QtdPasta, QtdSubPasta, QtdRel: integer;
  MMTag: string;
  NovoItem : TMenuItem;
begin

  MMPosicao := 0;

  MMTag := '12';
  QtdPasta := 0;

  dts_RelPasta:=TFDQuery.Create(Self);

//  dts_RelPasta.CommandType := ctQuery;

  dts_RelSubPasta:=TFDQuery.Create(Self);
//  dts_RelSubPasta.CommandType := ctQuery;

  dts_Rel:= TFDQuery.Create(Self);
//  dts_Rel.CommandType := ctQuery;

  dts_RelPasta.Connection := DMBase.fdconBase;
  dts_RelSubPasta.Connection := DMBase.fdconBase;
  dts_Rel.Connection := DMBase.fdconBase;

  //Inicio insere o menu relatorio padrao
  NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
  NovoItem.Caption := '&Relatórios Personalizados';
  NovoItem.Tag := strtoint(MMTag);


  MM_Principal.items.Insert(MMPosicao,NovoItem);
  NovoItem := nil;

  NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
  NovoItem.Action := GeradorRelatorio;
  MM_Principal.items[MMPosicao].Insert(0,NovoItem);
  NovoItem.Enabled := True;
  NovoItem := nil;

  NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
  NovoItem.Caption := '-';
  MM_Principal.items[MMPosicao].Insert(1,NovoItem);
  NovoItem := nil;
  //fim insere o menu relatorio padrao

  //Inicio insere as pastas do relatório
  dts_RelPasta.Close;
  dts_RelPasta.SQL.text :='select * from RELATORIOPASTA where CDPASTAMAE = :cdpastamae order by NOME';
  dts_RelPasta.ParamByName('cdpastamae').asString := MMTag;
  dts_RelPasta.Open;//ExecSQL(False);

  while not dts_RelPasta.eof do
  begin
    QtdPasta := QtdPasta + 1;
    dts_RelPasta.next;
  end;
  dts_RelPasta.First;

  for I := 2 to QtdPasta+1 do
  begin
    NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
    NovoItem.Caption := dts_RelPasta.FieldByName('NOME').asString;
    NovoItem.Hint := dts_RelPasta.FieldByName('DESCRICAO').asString;
    NovoItem.Tag := dts_RelPasta.FieldByName('CDPASTA').asInteger;
    NovoItem.HelpContext := 3;
    NovoItem.ImageIndex := 59;
    MM_Principal.Items[MMPosicao].Insert(I,NovoItem);
    NovoItem := nil;

    //Inicio insere as subpastas das pastas do relatório
    dts_RelSubPasta.Close;
    dts_RelSubPasta.Sql.text :='select * from RELATORIOPASTA where CDPASTAMAE = :cdpastamae order by NOME';
    dts_RelSubPasta.ParamByName('cdpastamae').asString := dts_RelPasta.FieldByName('CDPASTA').asString;
    dts_RelSubPasta.Open;//ExecSQL(False);

    QtdSubPasta := 0;
    while not dts_RelSubPasta.eof do
    begin
      QtdSubPasta := QtdSubPasta + 1;
      dts_RelSubPasta.Next;
    end;
    dts_RelSubPasta.First;

    if QtdSubPasta = 0 then
      P := 0
    else
    begin
      for P := 0 to QtdSubPasta -1 do
      begin
        NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
        NovoItem.Caption := dts_RelSubPasta.FieldByName('NOME').asString;
        NovoItem.Hint := dts_RelSubPasta.FieldByName('DESCRICAO').asString;
        NovoItem.Tag := dts_RelSubPasta.FieldByName('CDPASTA').asInteger;
        NovoItem.HelpContext := 3;
        NovoItem.ImageIndex := 59;
        MM_Principal.Items[MMPosicao].Items[I].Insert(P,NovoItem);
        NovoItem := nil;

          //inicio insere os relatorios das subpastas
          dts_Rel.Close;
          dts_Rel.Sql.text :='select * from RELATORIOARQUIVO where CDPASTAMAE = :cdpastamae order by NOME';
          dts_Rel.ParamByName('cdpastamae').asString := dts_RelSubPasta.FieldByName('CDPASTA').asString;
          dts_Rel.Open;//ExecSQL(False);

          QtdRel := 0;
          while not dts_Rel.eof do
          begin
            QtdRel := QtdRel + 1;
            dts_Rel.Next;
          end;
          dts_Rel.First;

          for R := 0 to QtdRel - 1 do
          begin
            NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
            NovoItem.Caption := dts_Rel.FieldByName('NOME').asString;
            NovoItem.Hint := dts_Rel.FieldByName('DESCRICAO').asString;
            NovoItem.Tag := dts_Rel.FieldByName('CDARQUIVO').asInteger;
            NovoItem.HelpContext := 2;
            NovoItem.ImageIndex := 58;
            NovoItem.OnClick := ClicaMenuRelatorio;
            MM_Principal.Items[MMPosicao].Items[I].Items[P].Insert(R,NovoItem);
            NovoItem := nil;
            dts_Rel.Next;
          end;
          //fim insere os relatorios das subpastas

        dts_RelSubPasta.Next;
      end;
      //fim insere as sub pastas das pastas do relatorio
    end;


    //inicio insere os relatorios das pastas
    dts_Rel.Close;
    dts_Rel.SQL.text :='select * from RELATORIOARQUIVO where CDPASTAMAE = :cdpastamae order by NOME';
    dts_Rel.ParamByName('cdpastamae').asString := dts_RelPasta.FieldByName('CDPASTA').asString;
    dts_Rel.Open;//ExecSQL(False);

    QtdRel := 0;
    while not dts_Rel.eof do
    begin
      QtdRel := QtdRel + 1;
      dts_Rel.Next;
    end;
    dts_Rel.First;

    for R := P to QtdRel + (P-1) do
    begin
      NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
      NovoItem.Caption := dts_Rel.FieldByName('NOME').asString;
      NovoItem.Hint := dts_Rel.FieldByName('DESCRICAO').asString;
      NovoItem.Tag := dts_Rel.FieldByName('CDARQUIVO').asInteger;
      NovoItem.HelpContext := 2;
      NovoItem.ImageIndex := 58;
      NovoItem.OnClick := ClicaMenuRelatorio;
      MM_Principal.Items[MMPosicao].Items[I].Insert(R,NovoItem);
      NovoItem := nil;
      dts_Rel.Next;
    end;
    //fim insere os relatorios das pastas
    dts_RelPasta.Next;
  end;
  //Fim insere as pastas do relatório

  NovoItem := TMenuItem.Create(FrmPrincipalGeradorRel);
  NovoItem.Caption := 'Sair';
  NovoItem.Action := Action1;
  MM_Principal.items[MMPosicao].Insert(MM_Principal.items[MMPosicao].NewBottomLine ,NovoItem);
  NovoItem := nil;

  dts_RelPasta.close;
  dts_RelSubPasta.close;
  dts_Rel.close;

  dts_RelPasta.Free;
  dts_RelSubPasta.Free;
  dts_Rel.Free;
end;

procedure TFrmPrincipalGeradorRel.Action1Execute(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmPrincipalGeradorRel.ClicaMenuRelatorio(Sender: TObject);
var
  Arquivo: String;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel.fr3';
  fdqry_relatorio.close;
  fdqry_relatorio.ParamByName('arquivo').Value := inttostr(TMenuItem(Sender).Tag);
  fdqry_relatorio.Open;
  fdqry_relatorioARQUIVO.SaveToFile(Arquivo);
  fdqry_relatorio.close;
  frxPreview.LoadFromFile(Arquivo);
  try
    frxPreview.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
    frxPreview.Variables['NomeFantasia'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    frxPreview.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
    frxPreview.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
    frxPreview.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    frxPreview.Variables['Numero'] := QuotedStr(TGlobal.GetInstance.EmpNumero);
    frxPreview.Variables['Bairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
    frxPreview.Variables['CEP'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
    frxPreview.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
    frxPreview.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
    frxPreview.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
    frxPreview.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
    frxPreview.Variables['EMail'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
    frxPreview.Variables['CodigoEmpresa']  := (ParamStr(2));
    frxPreview.Variables['ID'] := (ParamStr(2));
    //TfrxPictureView(frxPreview.FindComponent('Logomarca')).LoadFromStream();
  except

  end;
  frxPreview.ShowReport;
end;

procedure TFrmPrincipalGeradorRel.AbreRelatorio(Codigo: string);
var
  Arquivo: String;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel.fr3';
  fdqry_relatorio.close;
  fdqry_relatorio.ParamByName('arquivo').Value := Codigo;
  fdqry_relatorio.Open;
  fdqry_relatorioARQUIVO.SaveToFile(Arquivo);
  fdqry_relatorio.close;
  frxPreview.LoadFromFile(Arquivo);
  try
    frxPreview.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
    frxPreview.Variables['NomeFantasia'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    frxPreview.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
    frxPreview.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
    frxPreview.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    frxPreview.Variables['Numero'] := QuotedStr(TGlobal.GetInstance.EmpNumero);
    frxPreview.Variables['Bairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
    frxPreview.Variables['CEP'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
    frxPreview.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
    frxPreview.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
    frxPreview.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
    frxPreview.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
    frxPreview.Variables['EMail'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
    frxPreview.Variables['CodigoEmpresa'] := (ParamStr(2));
    frxPreview.Variables['ID'] := (ParamStr(2));


    //TfrxPictureView(frxPreview.FindComponent('Logomarca')).LoadFromStream();
  except

  end;
  frxPreview.ShowReport;
end;

procedure TFrmPrincipalGeradorRel.GeradorRelatorioExecute(Sender: TObject);
begin
  frmGeradorRelatorio := TfrmGeradorRelatorio.create(application);
  frmGeradorRelatorio.show;
  GeradorRelatorio.Enabled := false;
end;

procedure TFrmPrincipalGeradorRel.Finalizar1Click(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmPrincipalGeradorRel.FormActivate(Sender: TObject);
begin
  Self.WindowState := wsNormal;
  Self.BringToFront;
end;

procedure TFrmPrincipalGeradorRel.FormCreate(Sender: TObject);
begin
  MontaMenuRelatorio;
end;

procedure TFrmPrincipalGeradorRel.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_F3 ) then
    MM_Principal.Items[0].Items[0].Enabled := true;
end;

procedure TFrmPrincipalGeradorRel.FormShow(Sender: TObject);
begin
  fdqry_relatorio.Connection := DMBase.fdconBase;
  Self.WindowState := wsNormal;
  Self.BringToFront;
  MontaMenuRelatorio;
end;

end.
