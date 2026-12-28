// TA EDIT
import { useState } from 'react';

import { Input, NumberInput } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  SEAL_RED,
  subTabStyle,
  subtitleStyle,
  titleStyle,
} from './common/parchment';

type Data = {
  signed: BooleanLike;
  issued: BooleanLike;
  is_noble: BooleanLike;
  is_party?: BooleanLike;
  noble_name?: string;
  servant_name?: string;
  days: number;
  rate: number;
  nature: string;
  max_days: number;
  max_rate: number;
  can_edit?: BooleanLike;
  sign_blocker?: string | null;
  document_lines?: string[];
  status_lines?: string[];
  rules: string[];
};

const Lines = ({ lines }: { lines?: string[] }) => (
  <>
    {(lines || []).map((line) => (
      <div key={line} style={{ marginBottom: 6 }}>
        {line}
      </div>
    ))}
  </>
);

const PRESET_NATURES = ['Retainer', 'Servitude', 'Guard'];

const EditView = () => {
  const { act, data } = useBackend<Data>();
  const locked = !data.can_edit;
  const dayOptions = Array.from({ length: data.max_days }, (_, i) => i + 1);
  const [natureDraft, setNatureDraft] = useState('');
  const isCustomNature =
    !!data.nature && !PRESET_NATURES.includes(data.nature) && data.nature !== 'Other';
  const showNatureInput = isCustomNature || data.nature === 'Other';
  const shownNature =
    natureDraft !== '' ? natureDraft : isCustomNature ? data.nature : '';
  const natures = [...PRESET_NATURES, 'Other'];
  return (
    <>
      <div style={{ marginBottom: 4 }}>
        How many daes will you employ a servant for?
      </div>
      <div style={{ display: 'flex', gap: 6, marginBottom: 14 }}>
        {dayOptions.map((d) => (
          <button
            key={d}
            type="button"
            style={subTabStyle(d === data.days)}
            disabled={locked}
            onClick={() => act('set_days', { days: d })}
          >
            {d}
          </button>
        ))}
      </div>
      <div style={{ marginBottom: 4 }}>
        Daily payment (mammon per dae, from your manor):
      </div>
      <NumberInput
        step={1}
        minValue={0}
        maxValue={data.max_rate}
        unit="m"
        disabled={locked}
        value={data.rate || 0}
        onChange={(v: number) => act('set_rate', { rate: v })}
      />
      {!data.rate && (
        <div style={{ color: SEAL_RED, marginTop: 6 }}>
          A daily payment must be set before this contract can be signed.
        </div>
      )}
      <div style={{ marginBottom: 4, marginTop: 14 }}>
        Nature of service:
      </div>
      <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
        {natures.map((n) => (
          <button
            key={n}
            type="button"
            style={subTabStyle(n === data.nature)}
            disabled={locked}
            onClick={() => {
              if (n === 'Other') {
                setNatureDraft('');
              }
              act('set_nature', { nature: n });
            }}
          >
            {n}
          </button>
        ))}
      </div>
      {showNatureInput && (
        <div style={{ display: 'flex', gap: 6, marginTop: 8 }}>
          <Input
            fluid
            maxLength={60}
            disabled={locked}
            placeholder="Describe the nature of service"
            value={shownNature}
            onChange={setNatureDraft}
          />
          <button
            type="button"
            style={subTabStyle(false)}
            disabled={locked || shownNature.trim() === ''}
            onClick={() =>
              act('set_nature', {
                nature: 'Other',
                nature_text: shownNature,
              })
            }
          >
            Set
          </button>
        </div>
      )}
    </>
  );
};

export const ServantContract = () => {
  const { act, data } = useBackend<Data>();
  const canSign = !data.signed && data.issued && !data.sign_blocker;
  return (
    <Window
      title="Contract of Servitude"
      width={580}
      height={640}
      theme="parchment"
    >
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>Contract of Servitude</div>
          <div style={subtitleStyle}>{data.noble_name || '______'}</div>
          <hr style={rulerStyle} />
          <div style={{ fontWeight: 'bold', marginBottom: 10 }}>
            <Lines lines={data.document_lines} />
          </div>
          {data.signed ? (
            <>
              <Lines lines={data.status_lines} />
              {!!data.is_party && (
                <div style={{ marginTop: 10, textAlign: 'right' }}>
                  <button
                    type="button"
                    style={inkButtonStyle({ color: SEAL_RED })}
                    onClick={() => act('end_early')}
                  >
                    End contract
                  </button>
                </div>
              )}
            </>
          ) : (
            <>
              {!!data.is_noble && data.issued && <EditView />}
              {!data.is_noble && !!data.issued && (
                <div style={{ marginTop: 10, textAlign: 'right' }}>
                  {!!data.sign_blocker && (
                    <div style={{ color: SEAL_RED, marginBottom: 6 }}>
                      {data.sign_blocker}
                    </div>
                  )}
                  <button
                    type="button"
                    style={inkButtonStyle({ disabled: !canSign })}
                    disabled={!canSign}
                    onClick={() => act('sign')}
                  >
                    Sign Contract
                  </button>
                </div>
              )}
            </>
          )}
          <hr style={rulerStyle} />
          <div style={{ color: INK_SOFT }}>
            <Lines lines={data.rules} />
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
