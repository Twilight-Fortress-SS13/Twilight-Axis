import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  INK,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  subtitleStyle,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';

type Requisition = {
  id: string;
  name: string;
  category: string;
  cost: number;
  quantity: number;
  requirement: string;
  unlocked: boolean;
};

type Category = {
  id: string;
  name: string;
  order: number;
  locked_message: string;
  unlocked: boolean;
};

type Purchase = {
  id: number;
  buyer: string;
  item: string;
  cost: number;
  day: number;
  time: string;
};

type Data = {
  church_authority: string;
  divine_favor: number;
  unlocked: boolean;
  categories: Category[];
  items: Requisition[];
  purchase_history: Purchase[];
};

export const ChurchVendor = () => {
  const { data, act } = useBackend<Data>();
  const [tab, setTab] = useState<string | null>(null);
  const [showHistory, setShowHistory] = useState(false);
  const categories = [...data.categories].sort((a, b) => a.order - b.order);
  const selectedCategory =
    categories.find((category) => category.id === tab) ?? categories[0];

  return (
    <Window width={600} height={540} theme="parchment">
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>ЦЕРКОВНОЕ СНАБЖЕНИЕ</div>
          <div style={subtitleStyle}>
            Божественное благоволение:{' '}
            <b style={{ color: SEAL_AMBER }}>{data.divine_favor}</b>
          </div>
          <div style={subtitleStyle}>{data.church_authority}</div>
          <div style={rulerStyle} />
          {!data.unlocked ? (
            <div style={{ ...cardStyle, color: INK_SOFT, textAlign: 'center' }}>
              Откройте «Церковное снабжение» у алтаря, чтобы заказывать
              припасы у высшего духовенства.
            </div>
          ) : (
            <>
              <div style={{ color: INK_SOFT, textAlign: 'center' }}>
                Заказы доставляются в зону церковного снабжения.
              </div>
              <div style={{ ...tabBarStyle, flexWrap: 'wrap' }}>
                {categories.map((category) => (
                  <button
                    key={category.id}
                    type="button"
                    style={tabStyle(
                      !showHistory && selectedCategory?.id === category.id,
                    )}
                    onClick={() => {
                      setTab(category.id);
                      setShowHistory(false);
                    }}
                  >
                    {category.name}
                    {category.unlocked ? '' : ' (Закрыто)'}
                  </button>
                ))}
                <button
                  type="button"
                  style={tabStyle(showHistory)}
                  onClick={() => setShowHistory(true)}
                >
                  Журнал заказов
                </button>
              </div>
              {showHistory ? (
                data.purchase_history.length ? (
                  data.purchase_history.map((purchase) => (
                    <div key={purchase.id} style={cardStyle}>
                      <div style={{ color: INK, fontWeight: 'bold' }}>
                        {purchase.item}
                      </div>
                      <div style={{ color: INK_SOFT }}>
                        {purchase.buyer} &middot; {purchase.cost} благоволения
                        &middot; День {purchase.day}, {purchase.time}
                      </div>
                    </div>
                  ))
                ) : (
                  <div
                    style={{
                      ...cardStyle,
                      color: INK_SOFT,
                      textAlign: 'center',
                    }}
                  >
                    В этом раунде заказов еще не было.
                  </div>
                )
              ) : selectedCategory && !selectedCategory.unlocked ? (
                <div
                  style={{ ...cardStyle, color: INK_SOFT, textAlign: 'center' }}
                >
                  {selectedCategory.locked_message}
                </div>
              ) : (
                data.items
                  .filter((item) => item.category === selectedCategory?.id)
                  .map((item) => {
                    const canPurchase =
                      item.unlocked && data.divine_favor >= item.cost;
                    return (
                      <div
                        key={item.id}
                        style={{
                          ...cardStyle,
                          display: 'flex',
                          alignItems: 'center',
                          justifyContent: 'space-between',
                          gap: 12,
                        }}
                      >
                        <div>
                          <div style={{ color: INK, fontWeight: 'bold' }}>
                            {item.name}
                          </div>
                          <div style={{ color: INK_SOFT }}>
                            {item.unlocked
                              ? item.quantity > 1
                                ? `${item.quantity} за заказ · ${item.cost} благоволения`
                                : `${item.cost} благоволения`
                              : `Требуется: ${item.requirement}`}
                          </div>
                        </div>
                        <button
                          type="button"
                          aria-label={`Заказать ${item.name}, ${item.cost} благоволения`}
                          disabled={!canPurchase}
                          style={inkButtonStyle({
                            color: SEAL_AMBER,
                            disabled: !canPurchase,
                          })}
                          onClick={() => act('purchase', { id: item.id })}
                        >
                          {item.unlocked ? 'ЗАКАЗАТЬ' : 'ЗАКРЫТО'}
                        </button>
                      </div>
                    );
                  })
              )}
            </>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
