unit uMoveByCoord;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ComCtrls, uSimObjects,
  uT3Vehicle;

type
  TMoveRowData = class
    ShipRef : TT3Vehicle;
    Long    : Double;
    Lat     : Double;
    Heading : Double;
    Speed   : Double;
    Altitude: Double;
  end;

  TfrmMoveByCoord = class(TForm)
    pnlBackground: TPanel;
    pnlDest: TPanel;
    edtLatDeg: TEdit;
    edtLongDeg: TEdit;
    btnApply: TButton;
    lvShipNameCoord: TListView;
    cbbShipName: TComboBox;
    btnAdd: TButton;
    btnEdit: TButton;
    btnDelete: TButton;
    edtLongMin: TEdit;
    edtLongSec: TEdit;
    edtLongEW: TEdit;
    edtLatMin: TEdit;
    edtLatSec: TEdit;
    edtLatNS: TEdit;
    btnCancel: TButton;
    edtHeading: TEdit;
    edtSpeed: TEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    edtAltitude: TEdit;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnApplyClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbbShipNameChange(Sender: TObject);

  private
    { Private declarations }
    FEditingItem: TListItem;
    procedure PopulateShipCombo;
    function GetSelectedShip: TT3Vehicle;
    procedure ClearInput;

    function GetLongFromInputs: Double;
    function GetLatFromInputs: Double;
    procedure SetLongInputs(const Value: Double);
    procedure SetLatInputs(const Value: Double);

    function GetHeadingFromInput(const Ship: TT3Vehicle): Double;
    function GetSpeedFromInput(const Ship: TT3Vehicle): Double;
    function GetAltitudeFromInput(const Ship: TT3Vehicle): Double;

    function FormatLongDisplay(const Value: Double): string;
    function FormatLatDisplay(const Value: Double): string;
    function DisplayToInternalAlt(const Ship: TT3Vehicle; const Value: Double): Double;
    function InternalToDisplayAlt(const Ship: TT3Vehicle; const Value: Double): Double;
    procedure ClearShipList;

  public
    { Public declarations }

  end;

var
  frmMoveByCoord: TfrmMoveByCoord;

implementation

uses ufTacticalDisplay, uBaseCoordSystem, uT3Unit, uSimMgr_Client, uGameData_TTT, tttData;

{$R *.dfm}

function TfrmMoveByCoord.GetLongFromInputs: Double;
var
  deg, min : Integer;
  sec      : Double;
  ew       : string;
begin
  if not TryStrToInt(Trim(edtLongDeg.Text), deg) then
    raise Exception.Create('Longitude: derajat tidak valid.');
  if not TryStrToInt(Trim(edtLongMin.Text), min) then
    raise Exception.Create('Longitude: menit tidak valid.');
  if not TryStrToFloat(StringReplace(Trim(edtLongSec.Text), ',', '.', [rfReplaceAll]), sec) then
    raise Exception.Create('Longitude: detik tidak valid.');

  if (deg < 0) or (deg > 180) then
    raise Exception.Create('Longitude: derajat harus 0..180.');
  if (min < 0) or (min > 59) then
    raise Exception.Create('Longitude: menit harus 0..59.');
  if (sec < 0) or (sec >= 60) then
    raise Exception.Create('Longitude: detik harus 0..59.9.');

  ew := UpperCase(Trim(edtLongEW.Text));
  if (ew <> 'E') and (ew <> 'W') then
    raise Exception.Create('Longitude: arah harus diisi E atau W.');

  Result := deg + (min / 60) + (sec / 3600);
  if ew = 'W' then
    Result := -Result;
end;

function TfrmMoveByCoord.GetLatFromInputs: Double;
var
  deg, min : Integer;
  sec      : Double;
  ns       : string;
begin
  if not TryStrToInt(Trim(edtLatDeg.Text), deg) then
    raise Exception.Create('Latitude: derajat tidak valid.');
  if not TryStrToInt(Trim(edtLatMin.Text), min) then
    raise Exception.Create('Latitude: menit tidak valid.');
  if not TryStrToFloat(StringReplace(Trim(edtLatSec.Text), ',', '.', [rfReplaceAll]), sec) then
    raise Exception.Create('Latitude: detik tidak valid.');

  if (deg < 0) or (deg > 90) then
    raise Exception.Create('Latitude: derajat harus 0..90.');
  if (min < 0) or (min > 59) then
    raise Exception.Create('Latitude: menit harus 0..59.');
  if (sec < 0) or (sec >= 60) then
    raise Exception.Create('Latitude: detik harus 0..59.9.');

  ns := UpperCase(Trim(edtLatNS.Text));
  if (ns <> 'N') and (ns <> 'S') then
    raise Exception.Create('Latitude: arah harus diisi N atau S.');

  Result := deg + (min / 60) + (sec / 3600);
  if ns = 'S' then
    Result := -Result;
end;

procedure TfrmMoveByCoord.SetLongInputs(const Value: Double);
var
  total    : Integer;
  deg, min : Integer;
  sec      : Double;
begin
  total := Round(Abs(Value) * 36000);
  deg := total div 36000;
  min := (total mod 36000) div 600;
  sec := (total mod 600) / 10;

  edtLongDeg.Text := IntToStr(deg);
  edtLongMin.Text := IntToStr(min);
  edtLongSec.Text := FormatFloat('0.0', sec);
  if Value >= 0 then
    edtLongEW.Text := 'E'
  else
    edtLongEW.Text := 'W';
end;

procedure TfrmMoveByCoord.SetLatInputs(const Value: Double);
var
  total    : Integer;
  deg, min : Integer;
  sec      : Double;
begin
  total := Round(Abs(Value) * 36000); //1 derajat = 36000 per-sepuluh detik
  deg := total div 36000;
  min := (total mod 36000) div 600;   // 600 = 1 menit
  sec := (total mod 600) / 10;

  edtLatDeg.Text := IntToStr(deg);
  edtLatMin.Text := IntToStr(min);
  edtLatSec.Text := FormatFloat('0.0', sec);
  if Value >= 0 then
    edtLatNS.Text := 'N'
  else
    edtLatNS.Text := 'S';
end;

function TfrmMoveByCoord.GetHeadingFromInput(const Ship: TT3Vehicle): Double;
var
  heading: Double;
begin
  if not TryStrToFloat(StringReplace(Trim(edtHeading.Text), ',', '.', [rfReplaceAll]), heading) then
    raise Exception.Create('Heading tidak valid.');

  if heading > 360 then
    heading := 0;
  if heading < 0 then
    raise Exception.Create('Heading harus 0..360.');

  Result := heading;
end;

function TfrmMoveByCoord.GetSpeedFromInput(const Ship: TT3Vehicle): Double;
var
  speed: Double;
begin
  if not TryStrToFloat(StringReplace(Trim(edtSpeed.Text), ',', '.', [rfReplaceAll]), speed) then
    raise Exception.Create('Speed tidak valid.');

  if Assigned(Ship) and Assigned(Ship.Mover) then
  begin
    if Abs(speed) > Ship.Mover.MaxSpeed then
      speed := Ship.Mover.MaxSpeed
    else if Abs(speed) < Ship.Mover.MinSpeed then
      speed := Ship.Mover.MinSpeed;
  end;

  Result := speed;
end;

function TfrmMoveByCoord.GetAltitudeFromInput(const Ship: TT3Vehicle): Double;
var
  alt, maxVal: Double;
begin
  if Trim(edtAltitude.Text) = '' then
    alt := 0
  else if not TryStrToFloat(StringReplace(Trim(edtAltitude.Text), ',', '.', [rfReplaceAll]), alt) then
    raise Exception.Create('Altitude/Depth tidak valid.');

  if alt < 0 then
    raise Exception.Create('Altitude/Depth tidak boleh negatif.');

  alt := DisplayToInternalAlt(Ship, alt);        // -> meter

  case Ship.PlatformDomain of
    vhdAir        : maxVal := Ship.UnitMotion.FData.Max_Altitude; //untuk diatas air
    vhdSubsurface : maxVal := Ship.UnitMotion.FData.Max_Depth;    //untuk dibawah air
  else
    maxVal := 0;
  end;

  if (maxVal > 0) and (alt > maxVal) then
    alt := maxVal;

  Result := alt;
end;

function TfrmMoveByCoord.FormatLongDisplay(const Value: Double): string;
var
  total    : Integer;
  deg, min : Integer;
  sec      : Double;
  ew       : Char;
begin
  if Value >= 0 then ew := 'E' else ew := 'W';

  total := Round(Abs(Value) * 36000);
  deg := total div 36000;
  min := (total mod 36000) div 600;
  sec := (total mod 600) / 10;

  Result := Format('%d%s %d'' %.1f" %s', [deg, #176, min, sec, ew]);
end;

function TfrmMoveByCoord.FormatLatDisplay(const Value: Double): string;
var
  total    : Integer;
  deg, min : Integer;
  sec      : Double;
  ns       : Char;
begin
  if Value >= 0 then ns := 'N' else ns := 'S';

  total := Round(Abs(Value) * 36000);
  deg := total div 36000;
  min := (total mod 36000) div 600;
  sec := (total mod 600) / 10;

  Result := Format('%d%s %d'' %.1f" %s', [deg, #176, min, sec, ns]);
end;

function TfrmMoveByCoord.DisplayToInternalAlt(const Ship: TT3Vehicle; const Value: Double): Double;
begin
  case Ship.PlatformDomain of
    vhdSubsurface : Result := Value;                    // depth, meter
    vhdAir        : Result := Value * C_Feet_To_Meter;  // altitude, feet -> meter
  else
    Result := 0;
  end;
end;

function TfrmMoveByCoord.InternalToDisplayAlt(const Ship: TT3Vehicle; const Value: Double): Double;
begin
  case Ship.PlatformDomain of
    vhdSubsurface : Result := Value;
    vhdAir        : Result := Value * C_Meter_To_Feet;
  else
    Result := 0;
  end;
end;

procedure TfrmMoveByCoord.ClearShipList;
var
  i: Integer;
begin
  for i := 0 to lvShipNameCoord.Items.Count - 1 do
  begin
    if Assigned(lvShipNameCoord.Items[i].Data) then
    begin
      TMoveRowData(lvShipNameCoord.Items[i].Data).Free;
    end;
  end;

  lvShipNameCoord.Items.Clear;
end;

procedure TfrmMoveByCoord.PopulateShipCombo;
var
  i   : Integer;
  obj : TSimObject;
  v   : TT3Vehicle;
  prevSelectedName: string;
begin
  prevSelectedName := cbbShipName.Text;

  cbbShipName.Items.BeginUpdate;
  try
    cbbShipName.Items.Clear;
    for i := 0 to simMgrClient.SimPlatforms.itemCount - 1 do
    begin
      obj := simMgrClient.SimPlatforms.getObject(i);
      if obj is TT3Vehicle then
      begin
        v := TT3Vehicle(obj);
        cbbShipName.Items.AddObject(v.InstanceName, v);
      end;
    end;
  finally
    cbbShipName.Items.EndUpdate;
  end;

  if prevSelectedName <> '' then
    cbbShipName.ItemIndex := cbbShipName.Items.IndexOf(prevSelectedName);
end;

function TfrmMoveByCoord.GetSelectedShip: TT3Vehicle;
begin
  Result := nil;
  if cbbShipName.ItemIndex >= 0 then
    Result := TT3Vehicle(cbbShipName.Items.Objects[cbbShipName.ItemIndex]);
end;

procedure TfrmMoveByCoord.ClearInput;
begin
  cbbShipName.ItemIndex := -1;
  cbbShipNameChange(nil);

  edtLongDeg.Text   := '';
  edtLongMin.Text   := '';
  edtLongSec.Text   := '';
  edtLongEW.Text    := '';

  edtLatDeg.Text    := '';
  edtLatMin.Text    := '';
  edtLatSec.Text    := '';
  edtLatNS.Text     := '';

  edtHeading.Text   := '';
  edtSpeed.Text     := '';
  edtAltitude.Text  := '';

  FEditingItem := nil;
end;

procedure TfrmMoveByCoord.btnDeleteClick(Sender: TObject);
begin
  if lvShipNameCoord.Selected = nil then
  begin
    ShowMessage('Pilih baris yang mau dihapus terlebih dahulu.');
    Exit;
  end;

  if FEditingItem = lvShipNameCoord.Selected then
    FEditingItem := nil;

  if Assigned(lvShipNameCoord.Selected.Data) then
    TMoveRowData(lvShipNameCoord.Selected.Data).Free;

  lvShipNameCoord.Items.Delete(lvShipNameCoord.Selected.Index);
end;

procedure TfrmMoveByCoord.btnEditClick(Sender: TObject);
begin
  if lvShipNameCoord.Selected = nil then
  begin
    ShowMessage('Pilih baris yang mau diedit terlebih dahulu.');
    Exit;
  end;

  FEditingItem := lvShipNameCoord.Selected;

  with TMoveRowData(FEditingItem.Data) do
  begin
    cbbShipName.ItemIndex := cbbShipName.Items.IndexOfObject(ShipRef);
    cbbShipNameChange(nil);
    SetLongInputs(Long);
    SetLatInputs(Lat);
    edtHeading.Text   := FormatFloat('0.0', Heading);
    edtSpeed.Text     := FormatFloat('0.0', Speed);
    edtAltitude.Text := FormatFloat('0.0', InternalToDisplayAlt(ShipRef, Altitude));
  end;
end;

procedure TfrmMoveByCoord.cbbShipNameChange(Sender: TObject);
var
  ship: TT3Vehicle;
begin
  ship := GetSelectedShip;

  lbl6.Caption := ': Altitude/Depth';
  lbl9.Caption := 'ft/m';
  edtAltitude.Enabled := False;

  if Assigned(ship) then
    case ship.PlatformDomain of
      vhdSubsurface :
        begin
          lbl6.Caption := ': Depth';
          lbl9.Caption := 'm';
          edtAltitude.Enabled := True;
        end;
      vhdAir :
        begin
          lbl6.Caption := ': Altitude';
          lbl9.Caption := 'ft';
          edtAltitude.Enabled := True;
        end;
    end;

  if not edtAltitude.Enabled then
    edtAltitude.Text := '';
end;

procedure TfrmMoveByCoord.FormShow(Sender: TObject);
begin
  PopulateShipCombo;
  ClearInput;
end;

procedure TfrmMoveByCoord.btnAddClick(Sender: TObject);
var
  ship : TT3Vehicle;
  item : TListItem;
  i    : Integer;
  destLong, destLat, destHeading, destSpeed, destAltitude : Double;
begin
  ship := GetSelectedShip;
  if ship = nil then
  begin
    ShowMessage('Pilih kapal terlebih dahulu.');
    Exit;
  end;

  try
    destLong := GetLongFromInputs;
    destLat  := GetLatFromInputs;
    destHeading := GetHeadingFromInput(ship);
    destSpeed   := GetSpeedFromInput(ship);
    destAltitude := GetAltitudeFromInput(ship);
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Exit;
    end;
  end;

  if Assigned(FEditingItem) then
  begin
    item := FEditingItem;
  end
  else
  begin
    item := nil;
    for i := 0 to lvShipNameCoord.Items.Count - 1 do
    begin
      if Assigned(lvShipNameCoord.Items[i].Data) and
         (TMoveRowData(lvShipNameCoord.Items[i].Data).ShipRef = ship)then
      begin
        item := lvShipNameCoord.Items[i];
        Break;
      end;
    end;

    if item = nil then
    begin
      item := lvShipNameCoord.Items.Add;
      item.SubItems.Add(''); //long
      item.SubItems.Add(''); //lat
      item.SubItems.Add(''); //heading
      item.SubItems.Add(''); //speed
      item.SubItems.Add(''); //altitude
      item.Data := TMoveRowData.Create;
    end;
  end;

  with TMoveRowData(item.Data) do
  begin
    ShipRef   := ship;
    Long      := destLong;
    Lat       := destLat;
    Heading   := destHeading;
    Speed     := destSpeed;
    Altitude  := destAltitude;
  end;

  item.Caption     := ship.InstanceName;
  item.SubItems[0] := FormatLongDisplay(destLong);
  item.SubItems[1] := FormatLatDisplay(destLat);
  item.SubItems[2] := FormatFloat('0.0', destHeading);
  item.SubItems[3] := FormatFloat('0.0', destSpeed);
  item.SubItems[4] := FormatFloat('0.0', InternalToDisplayAlt(ship, destAltitude));

  ClearInput;
end;

procedure TfrmMoveByCoord.btnApplyClick(Sender: TObject);
var
  i: Integer;
  item: TListItem;
  ship: TT3Vehicle;
  destLong, destLat, destHeading, destSpeed, destAltitude : Double;
  NRPGroupID: Integer;
begin
  if lvShipNameCoord.Items.Count = 0 then
  begin
    ShowMessage('Belum ada kapal di daftar.');
    Exit;
  end;

  if simMgrClient.ISInstructor or simMgrClient.ISWasdal then
    NRPGroupID := 0
  else
    NRPGroupID := simMgrClient.FMyCubGroup.FData.Group_Index;

  for i := 0 to lvShipNameCoord.Items.Count - 1 do
  begin
    item := lvShipNameCoord.Items[i];
    if not Assigned(item.Data) then
      Continue;

    ship          := TMoveRowData(item.Data).ShipRef;
    destLong      := TMoveRowData(item.Data).Long;
    destLat       := TMoveRowData(item.Data).Lat;
    destHeading   := TMoveRowData(item.Data).Heading;
    destSpeed     := TMoveRowData(item.Data).Speed;
    destAltitude  := TMoveRowData(item.Data).Altitude;

    if ship = nil then
      Continue;

    TT3Unit(ship).BeginReposition;

    simMgrClient.netSend_CmdPlatform_Move(ship.InstanceIndex, CORD_ID_REPOS, destLong, destLat, NRPGroupID); //set repos kapal ke server
    simMgrClient.netSend_CmdPlatform(ship.InstanceIndex, CORD_ID_MOVE, CORD_SET_HEADING, destHeading);       //set heading kapal ke server
    simMgrClient.netSend_CmdPlatform(ship.InstanceIndex, CORD_ID_MOVE, CORD_SET_SPEED, destSpeed);           //set speed kapal ke server
    if ship.PlatformDomain <> vhdSurface then
      simMgrClient.netSend_CmdPlatform(ship.InstanceIndex, CORD_ID_MOVE, CORD_SET_ALTITUDE, destAltitude);   //set altitude kapal ke server

    TT3Unit(ship).EndReposition;
  end;

end;

procedure TfrmMoveByCoord.btnCancelClick(Sender: TObject);
begin
  Close;
  ClearShipList;
  ClearInput;
end;

end.
