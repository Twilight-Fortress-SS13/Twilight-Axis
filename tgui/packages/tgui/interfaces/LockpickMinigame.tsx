import { useEffect, useRef, useState } from 'react';
import { Box, DmIcon } from 'tgui-core/components';

import { useBackend } from '../backend';

type Data = {
  icon: string;
  tier: number;
  pick_style: string;
  pick_integrity: number;
  last_turn: number;
  last_dir: number;
  attempt_id: number;
  pins: number;
  pins_set: number;
  pin_tilt: number;
  cooldown: number;
};

const SIZE = 240;
const JERK_MIN = 8;
const JERK_MAX = 30;
const PIN_TILT = 12;

const TRANSPARENT_CSS =
  'html, body { background: transparent !important; overflow: hidden; margin: 0; }';

const Layer = (props: {
  icon: string;
  state: string;
  rotation: number;
  offset?: number;
  smooth?: boolean;
}) => (
  <DmIcon
    icon={props.icon}
    icon_state={props.state}
    style={{
      position: 'absolute',
      top: 0,
      left: `${props.offset || 0}px`,
      width: '100%',
      height: '100%',
      transform: `rotate(${props.rotation}deg)`,
      transition: props.smooth ? 'transform 0.25s ease-out' : 'none',
      pointerEvents: 'none',
    }}
  />
);

export const LockpickMinigame = () => {
  const { act, data } = useBackend<Data>();
  const {
    icon,
    tier,
    pick_style,
    pick_integrity,
    last_turn,
    last_dir,
    attempt_id,
    pins,
    pins_set,
    pin_tilt,
  } = data;

  const [angle, setAngle] = useState(90);
  const [jerk, setJerk] = useState(0);
  const [twitch, setTwitch] = useState(0);
  const busy = useRef(false);
  const seenAttempt = useRef(attempt_id);
  const breaking = pick_integrity <= 25;

  useEffect(() => {
    if (!breaking) {
      return;
    }
    const timer = setInterval(
      () => setTwitch(Math.random() < 0.5 ? 0 : (Math.random() - 0.5) * 6),
      120,
    );
    return () => {
      clearInterval(timer);
      setTwitch(0);
    };
  }, [breaking]);

  useEffect(() => {
    if (attempt_id === seenAttempt.current) {
      return;
    }
    seenAttempt.current = attempt_id;
    setJerk(last_dir * (JERK_MIN + (JERK_MAX - JERK_MIN) * last_turn));
    const back = setTimeout(() => setJerk(0), 350);
    return () => clearTimeout(back);
  }, [attempt_id]);

  const onMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    const rect = e.currentTarget.getBoundingClientRect();
    const x = e.clientX - rect.left - rect.width / 2;
    const y = Math.max(rect.top + rect.height / 2 - e.clientY, 0);
    setAngle(180 - (Math.atan2(y, x) * 180) / Math.PI);
  };

  const onTurn = () => {
    if (busy.current) {
      return;
    }
    busy.current = true;
    act('turn', { angle: Math.round(angle) });
    setTimeout(() => {
      busy.current = false;
    }, data.cooldown);
  };

  const tilt = jerk + pin_tilt * PIN_TILT;

  const pickState =
    pick_style === 'pick'
      ? `pick_${Math.min(3, Math.floor((100 - pick_integrity) / 25))}`
      : pick_style;

  return (
    <>
      <style>{TRANSPARENT_CSS}</style>
      <div
        onMouseMove={onMouseMove}
        onClick={onTurn}
        style={{
          position: 'relative',
          width: `${SIZE}px`,
          height: `${SIZE}px`,
          overflow: 'hidden',
          cursor: 'pointer',
        }}
      >
        <Layer icon={icon} state={`tier${tier}_body`} rotation={0} />
        <Layer icon={icon} state={`tier${tier}_core`} rotation={tilt} smooth />
        <Layer icon={icon} state="wedge" rotation={tilt} smooth />
        <Layer
          icon={icon}
          state={pickState}
          rotation={angle - 90 + twitch}
          offset={jerk ? Math.sign(jerk) * 3 : 0}
        />
        <Box
          position="absolute"
          top="4px"
          right="8px"
          fontSize={1.6}
          color="#c9c2b4"
          style={{ cursor: 'pointer', zIndex: 1 }}
          onClick={(e) => {
            e.stopPropagation();
            act('close');
          }}
        >
          ×
        </Box>
        {pins > 1 && (
          <Box
            position="absolute"
            bottom="4px"
            left="0"
            right="0"
            textAlign="center"
            color="#c9c2b4"
            style={{ letterSpacing: '4px', pointerEvents: 'none' }}
          >
            {'●'.repeat(pins_set) + '○'.repeat(Math.max(pins - pins_set, 0))}
          </Box>
        )}
      </div>
    </>
  );
};
