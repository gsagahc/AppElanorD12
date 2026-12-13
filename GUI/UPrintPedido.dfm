object FormImpressaoPedido: TFormImpressaoPedido
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'FormImpressaoPedido'
  ClientHeight = 154
  ClientWidth = 278
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object ButtonOK: TButton
    Left = 96
    Top = 81
    Width = 75
    Height = 49
    ImageAlignment = iaCenter
    ImageIndex = 8
    Images = FrmPrincipal.PngImageListBotoes
    TabOrder = 0
    OnClick = ButtonOKClick
  end
  object NumPedido: TNumPed
    Left = 72
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'DO'
    Numerico = True
  end
end
