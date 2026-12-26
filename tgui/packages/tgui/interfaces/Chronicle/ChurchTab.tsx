import { type CSSProperties, useState } from 'react';

import { INK_SOFT, tintedInk } from '../common/parchment';
import {
  CenteredEmpty,
  frameStyle,
  gridStyle,
  subTabStyle,
  TabHeading,
} from './shared';
import type { ChurchSnapshot, DevotionPurchase, VicarElection } from './types';

const GOLD = '#d6b85f';
const GOLD_INK = tintedInk(GOLD);
const FRAME = '#6a542b';
const BAR = '#a68a45';

const entryStyle: CSSProperties = {
  ...frameStyle(FRAME),
  borderLeft: `3px solid ${BAR}`,
  borderRadius: '2px',
  marginTop: '6px',
  padding: '6px 10px',
};

const BranchList = (props: { purchases: DevotionPurchase[] }) => {
  const branches = [...new Set(props.purchases.map((entry) => entry.branch))];
  return (
    <div style={{ ...gridStyle(2), alignItems: 'start' }}>
      {branches.map((branch) => (
        <div key={branch} style={frameStyle(FRAME)}>
          <div
            style={{
              color: tintedInk('#c9ab5d'),
              textAlign: 'center',
            }}
          >
            {branch}
          </div>
          {props.purchases
            .filter((entry) => entry.branch === branch)
            .map((entry) => (
              <div key={`${entry.name}-${entry.time}`} style={entryStyle}>
                <div>{entry.name}</div>
                <div style={{ color: INK_SOFT }}>Открыто в {entry.time}</div>
              </div>
            ))}
        </div>
      ))}
    </div>
  );
};

const DevotionSection = (props: { church: ChurchSnapshot }) => {
  const { path, groups, purchases } = props.church;
  const [selected, setSelected] = useState(
    () =>
      groups.find((group) =>
        purchases.some((entry) => entry.group === group),
      ) ?? groups[0],
  );
  const visible = groups.length
    ? purchases.filter((entry) => !entry.group || entry.group === selected)
    : purchases;
  return (
    <div>
      <TabHeading color={GOLD}>Улучшения служения</TabHeading>
      <div style={{ textAlign: 'center', marginBottom: '10px' }}>
        <div style={{ color: tintedInk('#b6a36e') }}>Избранный путь</div>
        <div>{path ?? 'Путь служения не избран.'}</div>
        <div style={{ color: tintedInk('#8bc59a') }}>
          Открыто улучшений: {purchases.length}
        </div>
      </div>
      {groups.length > 0 && (
        <div
          style={{
            display: 'flex',
            flexWrap: 'wrap',
            gap: '6px',
            justifyContent: 'center',
            marginBottom: '12px',
          }}
        >
          {groups.map((group) => (
            <div
              key={group}
              style={subTabStyle(GOLD, group === selected)}
              onClick={() => setSelected(group)}
            >
              {group}
            </div>
          ))}
        </div>
      )}
      {visible.length > 0 ? (
        <BranchList purchases={visible} />
      ) : (
        <CenteredEmpty>
          {purchases.length > 0
            ? `Для божества ${selected} нет открытых улучшений.`
            : 'Улучшения не открывались.'}
        </CenteredEmpty>
      )}
    </div>
  );
};

const ElectionEntry = (props: { election: VicarElection; number: number }) => {
  const { election, number } = props;
  return (
    <div style={entryStyle}>
      <span style={{ color: GOLD_INK }}>Выборы {number}</span>{' '}
      <span style={{ color: INK_SOFT }}>
        начало в {election.started}, {election.status}
      </span>
      {election.winner && (
        <div>
          {election.winner}{' '}
          {election.tie
            ? 'избран по жребию при равенстве голосов.'
            : 'избран Викарием.'}
        </div>
      )}
      {election.candidates.map((candidate, index) => (
        <div key={index} style={{ color: INK_SOFT }}>
          {candidate.name}, голосов: {candidate.votes}
          {candidate.withdrawn && ' (снял кандидатуру, голоса аннулированы)'}
        </div>
      ))}
    </div>
  );
};

export const ChurchTab = (props: { church: ChurchSnapshot }) => {
  const { church } = props;
  return (
    <div
      style={{
        display: 'grid',
        gridTemplateColumns: 'minmax(0, 3fr) minmax(0, 2fr)',
        columnGap: '25px',
        alignItems: 'start',
      }}
    >
      <DevotionSection church={church} />
      <div>
        <TabHeading color={GOLD}>Выборы Викария</TabHeading>
        {church.elections.length === 0 && (
          <CenteredEmpty>Выборы Викария не проводились.</CenteredEmpty>
        )}
        {church.elections.map((election, index) => (
          <ElectionEntry key={index} election={election} number={index + 1} />
        ))}
        <div style={{ marginTop: '20px' }}>
          <TabHeading color={GOLD}>Полученное благоволение</TabHeading>
        </div>
        <div style={{ textAlign: 'center', marginBottom: '10px' }}>
          <span style={{ color: GOLD_INK, fontSize: '1.6em' }}>
            {church.favor_total}
          </span>
          <div style={{ color: INK_SOFT }}>Всего получено благоволения</div>
        </div>
        {church.favor_sources.length === 0 && (
          <CenteredEmpty>Благоволение не было получено.</CenteredEmpty>
        )}
        {church.favor_sources.map((source) => (
          <div
            key={source.label}
            style={{
              borderTop: `1px solid ${FRAME}`,
              display: 'flex',
              justifyContent: 'space-between',
              padding: '5px 0',
            }}
          >
            <span style={{ color: tintedInk('#c6b995') }}>{source.label}</span>
            <span>{source.value}</span>
          </div>
        ))}
      </div>
    </div>
  );
};
