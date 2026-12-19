import { useState } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  fieldRowStyle,
  fieldValueStyle,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  SEAL_RED,
  SERIF,
  subTabBarStyle,
  subTabStyle,
  subtitleStyle,
  titleStyle,
} from './common/parchment';
import { PackRow } from './Goldface/PackRow';
import type { VendingPack } from './Goldface/types';
import { starsIfIlliterate } from './Goldface/util';

type Data = {
  motto: string;
  can_read: BooleanLike;
  has_account: BooleanLike;
  balance: number;
  class_name: string;
  medal_name: string;
  margin_label: string;
  margin_pct: number;
  items: VendingPack[];
};

const ALL_CATEGORIES = 'All';

const HintCard = (props: { children: React.ReactNode }) => (
  <div style={{ ...cardStyle, textAlign: 'center', color: INK_SOFT }}>
    {props.children}
  </div>
);

export const MercenaryArmory = () => {
  const { act, data } = useBackend<Data>();
  const { items } = data;
  const canRead = !!data.can_read;
  const hasAccount = !!data.has_account;
  const [category, setCategory] = useState(ALL_CATEGORIES);

  const categories = [ALL_CATEGORIES];
  for (const item of items) {
    if (!categories.includes(item.category)) {
      categories.push(item.category);
    }
  }
  const shown =
    category === ALL_CATEGORIES
      ? items
      : items.filter((item) => item.category === category);

  return (
    <Window width={880} height={700} theme="parchment">
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>
            {starsIfIlliterate(data.motto, canRead)}
          </div>
          <div style={subtitleStyle}>
            <b>{data.class_name}</b>
            <span style={{ color: SEAL_AMBER, marginLeft: '8px' }}>
              · {data.margin_label}: <b>+{data.margin_pct}%</b>
            </span>
          </div>
          <div style={rulerStyle} />
          <div style={{ ...fieldRowStyle, borderBottom: 'none' }}>
            <div
              style={{
                flex: '0 0 auto',
                fontFamily: SERIF,
                color: SEAL_AMBER,
                marginRight: '12px',
              }}
            >
              Meister Balance:
            </div>
            <div style={{ ...fieldValueStyle, fontWeight: 'bold' }}>
              {data.balance}m
            </div>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('eject')}
              title={data.medal_name}
            >
              Return Medal
            </button>
          </div>
          {!hasAccount && (
            <HintCard>
              <span style={{ color: SEAL_RED }}>No bank account.</span>
            </HintCard>
          )}
          <div style={subTabBarStyle}>
            {categories.map((cat) => (
              <button
                type="button"
                key={cat}
                style={subTabStyle(cat === category)}
                onClick={() => setCategory(cat)}
              >
                {cat}
              </button>
            ))}
          </div>
          {shown.length === 0 ? (
            <HintCard>Nothing in stock.</HintCard>
          ) : (
            <div style={{ columnCount: 3, columnGap: '12px' }}>
              {shown.map((item) => (
                <div key={item.ref} style={{ breakInside: 'avoid' }}>
                  <PackRow
                    pack={item}
                    budget={data.balance}
                    canRead={canRead}
                    showCategory={category === ALL_CATEGORIES}
                    browseOnly={!hasAccount}
                    act={act}
                  />
                </div>
              ))}
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
