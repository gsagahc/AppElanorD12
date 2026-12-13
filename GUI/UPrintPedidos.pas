unit UPrintPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Data.DB, Datasnap.DBClient,
  Vcl.Imaging.jpeg, RLPreview;

type
  TFormPrintPedidos = class(TForm)
    RLReportPedido: TRLReport;
    DsPedido: TDataSource;
    RLPanel1: TRLPanel;
    RLGroup1: TRLGroup;
    RLBand1: TRLBand;
    RLImage1: TRLImage;
    RLLabelElanor: TRLLabel;
    RLLabelEnderecoElanor: TRLLabel;
    RLLabelEnderecoElanor2: TRLLabel;
    RLLabelEnderecoElanor3: TRLLabel;
    RLLabel5: TRLLabel;
    RLDBText1: TRLDBText;
    RLLabel6: TRLLabel;
    RLDBText2: TRLDBText;
    RLBand4: TRLBand;
    RLLabel15: TRLLabel;
    RLDraw1: TRLDraw;
    RLLabel16: TRLLabel;
    RLLabel17: TRLLabel;
    RLLabel13: TRLLabel;
    RLLabel14: TRLLabel;
    RLDBResult1: TRLDBResult;
    RLDBResult2: TRLDBResult;
    RLLabel18: TRLLabel;
    RLLabel19: TRLLabel;
    RLLabel20: TRLLabel;
    RLLabel21: TRLLabel;
    RLLabel22: TRLLabel;
    RLDBText23: TRLDBText;
    RLDBText24: TRLDBText;
    RLDBText25: TRLDBText;
    RLDBText26: TRLDBText;
    RLLabel23: TRLLabel;
    RLLabel24: TRLLabel;
    RLLabel25: TRLLabel;
    RLLabel26: TRLLabel;
    RLDBText27: TRLDBText;
    RLDBText28: TRLDBText;
    RLDBText29: TRLDBText;
    RLDBText30: TRLDBText;
    RLLabel27: TRLLabel;
    RLDBText31: TRLDBText;
    RLLabel28: TRLLabel;
    RLDBText32: TRLDBText;
    RLLabel29: TRLLabel;
    RLBand2: TRLBand;
    RLDBText18: TRLDBText;
    RLDBText19: TRLDBText;
    RLDBText20: TRLDBText;
    RLDBText22: TRLDBText;
    RLDBText21: TRLDBText;
    RLDBResult3: TRLDBResult;
    RLDraw2: TRLDraw;
    RLDraw3: TRLDraw;
    RLDraw4: TRLDraw;
  private
    FVia:Integer;
    { Private declarations }
  public
    procedure carregarDadosPedido(IdPedido:Integer);
    { Public declarations }
  end;

var
  FormPrintPedidos: TFormPrintPedidos;

implementation
Uses UFacadePedidos;

{$R *.dfm}

{ TFormPrintPedidos }

procedure TFormPrintPedidos.carregarDadosPedido(IdPedido: Integer);
var FacadePedido:TFacadePedidos;
begin
  DSPedido.DataSet:=TDataSet(FacadePedido.retornaDataSetConsultaPedido(IdPedido));
end;



end.
