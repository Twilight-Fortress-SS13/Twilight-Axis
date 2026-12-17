import { useState } from 'react';
import {
  Box,
  Button,
  Input,
  NoticeBox,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type Offering = {
  ref: string;
  name: string;
  location: string;
  icon: string | null;
  value: number;
  donate: BooleanLike;
  deposit: BooleanLike;
  payout: number;
};

type Supply = {
  key: string;
  name: string;
  price: number;
  quantity?: number;
  icon: string | null;
};

type MarketRow = Supply & {
  region: string;
  source: string;
  unlimited: BooleanLike;
  remaining: number;
  limit: number;
};

type Destination = { key: string; name: string; regions?: string };
type Tier = { favor: number; commission: number };
type Data = {
  allowed: BooleanLike;
  label: string;
  idol_id: number;
  favor: number;
  points: number;
  credit: number;
  commission: number;
  tiers: Tier[];
  offerings: Offering[];
  market: MarketRow[];
  market_regions: Destination[];
  supplies: Supply[];
  routes: Destination[];
  realms: Destination[];
  blockade_cost: number;
  smuggler_cost: number;
  blockade_used: BooleanLike;
  blockade_reason: string | null;
  blockades_remaining: number;
  smuggler_used: BooleanLike;
};

type Act = (action: string, params?: Record<string, unknown>) => void;
type Tab = 'brotherhood' | 'market' | 'supplies' | 'operations' | 'account';
const tabs: { id: Tab; label: string; icon: string }[] = [
  { id: 'brotherhood', label: 'Братство', icon: 'handshake' },
  { id: 'market', label: 'Черный рынок', icon: 'shopping-basket' },
  { id: 'supplies', label: 'Снабжение', icon: 'box' },
  { id: 'operations', label: 'Дела братства', icon: 'ship' },
  { id: 'account', label: 'Личный счет', icon: 'coins' },
];

const fmt = (value: number) => value.toLocaleString('ru-RU');
const favorPoints = (value: number) => {
  const last = value % 10;
  const lastTwo = value % 100;
  const unit = lastTwo >= 11 && lastTwo <= 14
    ? 'очков'
    : last === 1 ? 'очко' : last >= 2 && last <= 4 ? 'очка' : 'очков';
  return `${fmt(value)} ${unit} благосклонности`;
};
const money = (value: number) => `${fmt(value)} м.`;
const rowStyle = { borderBottom: '1px solid rgba(255,255,255,0.12)', padding: '7px 0' };

const ItemIcon = ({ icon }: { icon: string | null }) => (
  <div style={{ width: '40px', height: '40px', display: 'flex', alignItems: 'center', justifyContent: 'center', background: 'rgba(0,0,0,0.23)', borderRadius: '3px' }}>
    {!!icon && <img alt="" src={`data:image/png;base64,${icon}`} style={{ width: '32px', height: '32px', objectFit: 'contain', imageRendering: 'pixelated' }} />}
  </div>
);

const Stat = ({ label, value }: { label: string; value: string }) => (
  <Stack.Item grow={1} basis={0}>
    <Box p={1} style={{ background: 'rgba(0,0,0,0.25)' }}>
      <Box color="label" fontSize="0.9em">{label}</Box>
      <Box bold fontSize="1.4em" color="#e0bf83">{value}</Box>
    </Box>
  </Stack.Item>
);

const Offerings = ({ data, act, coinsOnly = false }: { data: Data; act: Act; coinsOnly?: boolean }) => {
  const [query, setQuery] = useState('');
  const available = data.offerings.filter((item) => !coinsOnly || item.deposit);
  const search = query.trim().toLowerCase();
  const offerings = available.filter((item) =>
    `${item.name} ${item.location}`.toLowerCase().includes(search),
  );
  return (
    <Section title={coinsOnly ? 'Внести монеты' : 'Ценности в инвентаре'}>
      <Box color="label" mb={1}>
        {coinsOnly ? 'Выберите настоящие монеты из своего инвентаря. Вклад производится без комиссии.' : 'Выберите предмет из инвентаря. Пожертвования увеличивают благосклонность Маттиоса и пополняют общий фонд. Выручка от продажи после вычета комиссии поступает на личный счет.'}
      </Box>
      {!!available.length && (
        <Box mb={1}>
          <Input fluid placeholder="Поиск по предмету или месту хранения" value={query} onChange={(value: string) => setQuery(value)} />
        </Box>
      )}
      {!available.length && <NoticeBox>Нет подходящих предметов в инвентаре.</NoticeBox>}
      {!!available.length && !offerings.length && <NoticeBox>Ничего не найдено.</NoticeBox>}
      {offerings.map((item) => {
        const params = { ref: item.ref, value: item.value, commission: data.commission };
        return (
          <Box key={item.ref} style={rowStyle}>
            <Stack align="center">
              <Stack.Item><ItemIcon icon={item.icon} /></Stack.Item>
              <Stack.Item grow>
                <Box bold>{item.name}</Box>
                <Box color="label">{item.location}</Box>
                <Box color="label">Стоимость: {money(item.value)}</Box>
                <Box mt={0.5}>
                  {!coinsOnly && !!item.donate && <Button.Confirm icon="hand-holding-heart" onClick={() => act('donate', params)}>Пожертвовать +{fmt(item.value)}</Button.Confirm>}
                  {!!item.deposit && <Button.Confirm icon="plus" onClick={() => act('deposit', params)}>Внести {money(item.value)}</Button.Confirm>}
                  {!coinsOnly && !item.deposit && <Button.Confirm icon="coins" disabled={item.payout <= 0} onClick={() => act('sell', params)}>Продать за {money(item.payout)}</Button.Confirm>}
                </Box>
              </Stack.Item>
            </Stack>
          </Box>
        );
      })}
    </Section>
  );
};

const Brotherhood = ({ data, act }: { data: Data; act: Act }) => {
  const next = data.tiers.find((tier) => tier.favor > data.favor);
  const previous = [...data.tiers].reverse().find((tier) => tier.favor <= data.favor);
  const progress = next ? Math.max(0, Math.min(100, 100 * (data.favor - (previous?.favor ?? 0)) / (next.favor - (previous?.favor ?? 0)))) : 100;
  return (
    <>
      <Section title="Через раздор к процветанию">
        <Box italic mb={1}>Отец Свободы - первый среди равных. Добыча, отданная братству, служит общему делу.</Box>
        <Box bold>Комиссия за продажу: {data.commission}%</Box>
        <Box mt={1} mb={1} style={{ background: 'rgba(0,0,0,0.45)', height: '9px', borderRadius: '3px', overflow: 'hidden' }}>
          <div style={{ height: '100%', width: `${progress}%`, background: '#b48f50' }} />
        </Box>
        <Box color="label">{next ? `Чтобы комиссия снизилась до ${next.commission}%, нужно набрать еще ${favorPoints(next.favor - data.favor)}.` : 'Достигнута минимальная комиссия.'}</Box>
        <Box mt={1} color="label">Комиссия в зависимости от очков благосклонности:</Box>
        <Stack mt={1}>
          {data.tiers.map((tier) => <Stack.Item key={tier.favor} grow={1}><Box color={data.commission === tier.commission ? '#e0bf83' : 'label'}>От {fmt(tier.favor)} очк.: {tier.commission}%</Box></Stack.Item>)}
        </Stack>
        <Box mt={1} color="label">Расход очков братства не уменьшает благосклонность Маттиоса.</Box>
      </Section>
      <Offerings data={data} act={act} />
    </>
  );
};

const MarketItem = ({ row, credit, act }: { row: MarketRow; credit: number; act: Act }) => {
  const [quantity, setQuantity] = useState(1);
  const maxQty = Math.min(row.limit, row.unlimited ? row.limit : row.remaining, Math.floor(credit / row.price));
  const qty = Math.max(1, Math.min(quantity, maxQty));
  return (
    <Box style={rowStyle}>
      <Stack align="center">
        <Stack.Item><ItemIcon icon={row.icon} /></Stack.Item>
        <Stack.Item grow>
          <Box bold>{row.name}</Box>
          <Box color="label" fontSize="0.9em">{row.source}, {row.quantity && row.quantity > 1 ? `набор (${fmt(row.quantity)} шт.), ` : ''}{row.unlimited ? 'В наличии без ограничений' : `Остаток: ${fmt(row.remaining)}`}</Box>
          <Box color="#e0bf83">{money(row.price)}{row.quantity && row.quantity > 1 ? ' за набор' : ' за шт.'}</Box>
        </Stack.Item>
        <Stack.Item>
          <Button icon="minus" disabled={qty <= 1} onClick={() => setQuantity(qty - 1)} />
          <Box inline width="2em" textAlign="center">{qty}</Box>
          <Button icon="plus" disabled={qty >= maxQty} onClick={() => setQuantity(qty + 1)} />
        </Stack.Item>
        <Stack.Item>
          <Button.Confirm icon="shopping-cart" disabled={maxQty < 1} onClick={() => act('buy', { key: row.key, qty, price: row.price })}>{money(row.price * qty)}</Button.Confirm>
        </Stack.Item>
      </Stack>
    </Box>
  );
};

const Market = ({ data, act }: { data: Data; act: Act }) => {
  const [search, setSearch] = useState('');
  const [source, setSource] = useState('');
  const [affordable, setAffordable] = useState(false);
  const sources = data.market_regions;
  const activeSource = sources.some((region) => region.key === source) ? source : '';
  const rows = data.market.filter((row) => (!activeSource || row.region === activeSource) && (!affordable || (row.price <= data.credit && (row.unlimited || row.remaining > 0))) && row.name.toLowerCase().includes(search.trim().toLowerCase()));
  return (
    <Section title="Черный рынок">
      <NoticeBox>Товары контрабандного происхождения нельзя продать, пожертвовать или переплавить. Покупки выдаются рядом с идолом. Пока корабль в порту, его товары доступны без ограничений; после отплытия остатки сохраняются до конца раунда.</NoticeBox>
      <Stack align="center" mb={1}>
        <Stack.Item grow><Input fluid placeholder="Поиск по названию" value={search} onChange={setSearch} /></Stack.Item>
        <Stack.Item><Button selected={affordable} onClick={() => setAffordable(!affordable)}>Только доступные по цене</Button></Stack.Item>
      </Stack>
      <Box mb={1}>
        <Button selected={!activeSource} onClick={() => setSource('')}>Все регионы</Button>
        {sources.map((region) => <Button key={region.key} selected={activeSource === region.key} onClick={() => setSource(region.key)}>{region.name}</Button>)}
      </Box>
      <Box color="label">Товаров: {rows.length} из {data.market.length}</Box>
      {!rows.length && <NoticeBox>{data.market.length ? 'Нет товаров, соответствующих условиям поиска.' : 'Нет доступных товаров. Дождитесь торговых кораблей или вызовите контрабандистов.'}</NoticeBox>}
      {rows.map((row) => <MarketItem key={row.key} row={row} credit={data.credit} act={act} />)}
    </Section>
  );
};

const Supplies = ({ data, act }: { data: Data; act: Act }) => (
  <Section title="Снабжение братства">
    <Box color="label" mb={1}>Расходуется общий фонд пожертвований. Награда выдается у идола.</Box>
    {!data.supplies.length && <NoticeBox>Снабжение сейчас недоступно.</NoticeBox>}
    {data.supplies.map((row) => (
      <Box key={row.key} style={rowStyle}>
        <Stack align="center">
          <Stack.Item><ItemIcon icon={row.icon} /></Stack.Item>
          <Stack.Item grow><Box bold>{row.name}</Box><Box color="label">{fmt(row.price)} очков братства{!!row.quantity && row.quantity > 1 && ` за набор (${fmt(row.quantity)} шт.)`}</Box></Stack.Item>
          <Stack.Item><Button.Confirm icon="box" disabled={data.points < row.price} onClick={() => act('redeem', { key: row.key, price: row.price })}>Получить</Button.Confirm></Stack.Item>
        </Stack>
      </Box>
    ))}
  </Section>
);

const Operation = ({ title, desc, used, cost, points, rows, action, act, reason }: { title: string; desc: string; used: BooleanLike; reason?: string | null; cost: number; points: number; rows: Destination[]; action: 'blockade' | 'smuggler'; act: Act }) => (
  <Section title={title}>
    <Box mb={1}>{desc}</Box>
    <Box bold color="#e0bf83" mb={1}>Стоимость: {fmt(cost)} очков братства</Box>
    {!!used ? <NoticeBox>{reason || 'Уже организовано сегодня. Повторно доступно на следующий торговый день.'}</NoticeBox> : (
      <>
        {points < cost && <NoticeBox>В общем фонде не хватает {fmt(cost - points)} очков братства.</NoticeBox>}
        {!rows.length && <NoticeBox>Нет доступных направлений.</NoticeBox>}
        {rows.map((row) => (
          <Box key={row.key} style={rowStyle}>
            <Stack align="center">
              <Stack.Item grow><Box bold>{row.name}</Box>{!!row.regions && <Box color="label">{row.regions}</Box>}</Stack.Item>
              <Stack.Item><Button.Confirm disabled={points < cost} onClick={() => act(action, { key: row.key, price: cost })}>{action === 'blockade' ? 'Перекрыть путь' : 'Вызвать корабль'}</Button.Confirm></Stack.Item>
            </Stack>
          </Box>
        ))}
      </>
    )}
  </Section>
);

const Account = ({ data, act }: { data: Data; act: Act }) => {
  const [amount, setAmount] = useState('');
  const qty = Number(amount);
  const valid = /^\d+$/.test(amount) && Number.isSafeInteger(qty) && qty > 0 && qty <= data.credit;
  return (
    <>
      <Section title="Личный счет">
        <Box bold fontSize="1.6em" color="#e0bf83">{money(data.credit)}</Box>
        <Box color="label" mb={1}>Средства принадлежат только вам. Ими можно оплачивать покупки на черном рынке, пожертвовать их братству или вывести наличными.</Box>
        <Stack align="center">
          <Stack.Item grow><Input fluid value={amount} placeholder="Сумма в маммонах" onChange={setAmount} /></Stack.Item>
          <Stack.Item><Button.Confirm icon="coins" disabled={!valid} onClick={() => { act('withdraw', { amount: qty }); setAmount(''); }}>Вывести</Button.Confirm></Stack.Item>
          <Stack.Item><Button.Confirm disabled={data.credit <= 0} onClick={() => act('withdraw', { amount: data.credit })}>Вывести все</Button.Confirm></Stack.Item>
        </Stack>
        <Box mt={1} mb={1} color="label">Каждая пожертвованная маммона дает одно очко благосклонности Маттиоса и одно очко братства.</Box>
        <Stack align="center">
          <Stack.Item grow>
            {!!valid && <Box color="#e0bf83">+{favorPoints(qty)} и +{fmt(qty)} очк. братства</Box>}
          </Stack.Item>
          <Stack.Item><Button.Confirm icon="hand-holding-heart" disabled={!valid} onClick={() => { act('donate_credit', { amount: qty }); setAmount(''); }}>Пожертвовать</Button.Confirm></Stack.Item>
          <Stack.Item><Button.Confirm icon="hand-holding-heart" disabled={data.credit <= 0} onClick={() => act('donate_credit', { amount: data.credit })}>Пожертвовать все</Button.Confirm></Stack.Item>
        </Stack>
      </Section>
      <Offerings data={data} act={act} coinsOnly />
    </>
  );
};

const IdolHeading = ({ data, act }: { data: Data; act: Act }) => {
  const [label, setLabel] = useState<string | null>(null);
  return (
    <>
      {label === null ? (
        <button
          type="button"
          title="Нажмите, чтобы изменить название идола"
          style={{
            background: 'none',
            border: 0,
            padding: 0,
            color: '#e0bf83',
            fontFamily: 'inherit',
            fontSize: '1.5em',
            fontWeight: 'bold',
            cursor: 'pointer',
            textAlign: 'left',
            overflowWrap: 'anywhere',
            maxWidth: '100%',
          }}
          onClick={() => setLabel(data.label)}
        >
          {data.label}
        </button>
      ) : (
        <Stack align="center">
          <Stack.Item grow>
            <Input
              fluid
              value={label}
              onChange={(value: string) => setLabel(value.slice(0, 40))}
            />
          </Stack.Item>
          <Stack.Item>
            <Button
              icon="check"
              disabled={!label.trim()}
              onClick={() => {
                act('rename', { label: label.trim() });
                setLabel(null);
              }}
            >
              Сохранить
            </Button>
            <Button icon="times" onClick={() => setLabel(null)}>
              Отмена
            </Button>
          </Stack.Item>
        </Stack>
      )}
      <Box color="label" mb={1}>Идол Свободы №{data.idol_id}</Box>
    </>
  );
};

export const IdolOfLiberty = () => {
  const { data, act } = useBackend<Data>();
  const [tab, setTab] = useState<Tab>('brotherhood');
  return (
    <Window title="Идол Свободы" width={720} height={680}>
      <Window.Content scrollable>
        {!data.allowed ? <NoticeBox>Идол не отвечает вам.</NoticeBox> : (
          <>
            <IdolHeading key={data.idol_id} data={data} act={act} />
            <Stack mb={1}>
              <Stat label="Благосклонность" value={fmt(data.favor)} />
              <Stat label="Очки братства" value={fmt(data.points)} />
              <Stat label="Комиссия" value={`${data.commission}%`} />
              <Stat label="Личный счет" value={money(data.credit)} />
            </Stack>
            <Tabs>
              {tabs.map((entry) => <Tabs.Tab key={entry.id} icon={entry.icon} selected={tab === entry.id} onClick={() => setTab(entry.id)}>{entry.label}</Tabs.Tab>)}
            </Tabs>
            {tab === 'brotherhood' && <Brotherhood data={data} act={act} />}
            {tab === 'market' && <Market data={data} act={act} />}
            {tab === 'supplies' && <Supplies data={data} act={act} />}
            {tab === 'operations' && <>
              <Operation title="Блокада торгового пути" desc={`Братство перекроет выбранный торговый путь на следующем рассвете. Осталось блокад за раунд: ${data.blockades_remaining}.`} reason={data.blockade_reason} used={data.blockade_used} cost={data.blockade_cost} points={data.points} rows={data.routes} action="blockade" act={act} />
              <Operation title="Корабль контрабандистов" desc="Вызовите отдельный корабль из выбранного региона. Пока корабль в порту, товары доступны без ограничений. После его отплытия остатки сохраняются до конца раунда." used={data.smuggler_used} cost={data.smuggler_cost} points={data.points} rows={data.realms} action="smuggler" act={act} />
            </>}
            {tab === 'account' && <Account data={data} act={act} />}
          </>
        )}
      </Window.Content>
    </Window>
  );
};
