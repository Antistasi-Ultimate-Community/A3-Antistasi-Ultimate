private _outputData = [];

"(getText(_x >> ""type"") in [""NameCityCapital"", ""NameCity"", ""NameVillage"", ""CityCenter""]) && (getText(_x >> ""Name"") isNotEqualTo """")"
configClasses (configFile >> "CfgWorlds" >> worldName >> "Names") apply
{
   private _nameX = configName _x;
   private _sizeX = getNumber (_x >> "radiusA");
   private _sizeY = getNumber (_x >> "radiusB");
   private _size = [_sizeY, _sizeX] select (_sizeX > _sizeY);
   private _pos = getArray (_x >> "position");
   _size = [_size, 400] select (_size < 400);
   private _type = getText (_x >> "type");

   private _numCiv = if (!isNil "server") then {server getVariable [_namex,0]} else {0};
   if (_numCiv isEqualTo 0 || {!(_numCiv isEqualType 0)}) then
   {
        _numCiv = (count (nearestObjects [_pos, ["house"], _size]));
   };

   _outputData pushBack [_namex, _numCiv, _type, _pos, _sizeX, _sizeY];
};

_outputData
