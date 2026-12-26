//params ["_helicopter", "_helipad"];

private _pos = (getPosASL pad);
private _dir = getDir pad;
private _dirVector = vectorDir pad;
private _dirVector2D = +_dirVector;
_dirVector2D set [2, 0];
private _upVector = vectorUp pad;

private _heliPos = getPosASL heli;
private _heliSpeed = velocity heli;

private _heliHeigth = (_heliPos select 2) - (_pos select 2);

//That has to be based on the velocity
private _prePos = _pos vectorAdd (([0,0,1] vectorMultiply (_heliHeigth + 5)) vectorAdd (_dirVector2D vectorMultiply -15));
private _secPos = _pos vectorAdd (([0,0,1] vectorMultiply _heliHeigth) vectorAdd (_dirVector2D vectorMultiply - 5));
private _midDir = [0,0,1] vectorAdd (_dirVector2D vectorMultiply 2);
private _midUp = _dirVector2D vectorAdd ([0,0,1] vectorMultiply 2);

//Needs to be based on velocity
tArray = [time, time + 3, time + 5, time + 20];
posArray = [_heliPos, _prePos, _secPos, _pos];
speedArray = [_heliSpeed, (_dirVector2D vectorMultiply 10), [0,0,-3], [0,0,0]];
dirArray = [vectorDir heli, _midDir, _dirVector2D, _dirVector];
upArray = [vectorUp heli, _midUp, [0,0,1], _upVector];
counter = 1;



{
    _x disableAI "MOVE";
} forEach (crew heli);

onEachFrame
{
  private _t1 = tArray select (counter - 1);
  private _t2 = tArray select counter;
  private _interval = linearConversion [_t1, _t2, time, 0, 1];

  private _curPos = posArray select (counter - 1);
  private _nextPos = posArray select counter;

  private _curSpeed = speedArray select (counter - 1);
  private _nextSpeed = speedArray select counter;

  private _curDir = dirArray select (counter - 1);
  private _nextDir = dirArray select counter;

  private _curUp = upArray select (counter - 1);
  private _nextUp = upArray select counter;

  heli setVelocityTransformation
  [
    _curPos,
    _nextPos,
    _curSpeed,
    _nextSpeed,
    _curDir,
    _nextDir,
    _curUp,
    _nextUp,
    _interval
  ];

  if((((getPosASL heli) select 2) - ((getPosASL pad) select 2)) < 10) then
  {
    heli engineOn false;
  };

  if(time > (tArray select counter)) then
  {
    counter = counter + 1;
    if(counter >= count tArray) then
    {
      onEachFrame {};
    };
  };
};
