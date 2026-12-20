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
type TradeIntelligence = {
  has_history: BooleanLike;
  caravans: number;
  monetized_caravans: number;
  revenue: number;
  potential: number;
  today_caravans: number;
  today_revenue: number;
  orders: number;
  order_value: number;
};

type RacketRoute = Destination & {
  id: number;
  funded: number;
  mine: number;
  active: BooleanLike;
  days_left: number;
  multiplier: number;
  intelligence: TradeIntelligence;
  available: BooleanLike;
};
type RacketData = {
  cost: number;
  personal_cap: number;
  invested: number;
  personal_remaining: number;
  duration_days: number;
  routes: RacketRoute[];
  rate: number;
  cap: number;
};
type RevolutionRow = {
  key: string;
  kind: string;
  name: string;
  desc: string;
  site: string;
  points: number;
  favor: number;
  credit: number;
  remaining: number;
  exhausted: BooleanLike;
  has_target: BooleanLike;
  mine: BooleanLike;
  busy: BooleanLike;
  available: BooleanLike;
  progress: number;
  planted: BooleanLike;
};
type RevolutionData = {
  open: BooleanLike;
  minimum: number;
  population: number;
  discount: BooleanLike;
  rows: RevolutionRow[];
};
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
  routes: BlockadeDestination[];
  realms: Destination[];
  blockade_cost: number;
  blockade_income: {
    key: string;
    name: string;
    joined: BooleanLike;
    members: number;
    estimate: number;
    share: number;
    last: number;
    total: number;
  } | null;
  smuggler_cost: number;
  blockade_used: BooleanLike;
  blockade_reason: string | null;
  blockades_remaining: number;
  smuggler_used: BooleanLike;
  racket: RacketData;
  revolution: RevolutionData;
  defense_contracts: { key: string; name: string; region: string; engaged: BooleanLike }[];
};

type BlockadeDestination = Destination & { estimate?: number };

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

const Operation = ({ title, desc, used, cost, points, rows, action, act, reason }: { title: string; desc: string; used: BooleanLike; reason?: string | null; cost: number; points: number; rows: BlockadeDestination[]; action: 'blockade' | 'smuggler'; act: Act }) => (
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
              <Stack.Item grow>
                <Box bold>{row.name}</Box>
                {!!row.regions && <Box color="label">{row.regions}</Box>}
                {action === 'blockade' && row.estimate !== undefined && (
                  <Box color="#e0bf83">Потенциальный доход за день: {money(row.estimate)}</Box>
                )}
              </Stack.Item>
              <Stack.Item><Button.Confirm disabled={points < cost} onClick={() => act(action, { key: row.key, price: cost })}>{action === 'blockade' ? 'Перекрыть путь' : 'Вызвать корабль'}</Button.Confirm></Stack.Item>
            </Stack>
          </Box>
        ))}
      </>
    )}
  </Section>
);

const RacketRow = ({
  row, racket, credit, act,
}: { row: RacketRoute; racket: RacketData; credit: number; act: Act }) => {
  const [amount, setAmount] = useState('');
  const qty = Number(amount);
  const remaining = Math.max(0, racket.cost - row.funded);
  const maximum = Math.max(0, Math.min(credit, remaining, racket.personal_remaining));
  const valid = !!row.available && /^\d+$/.test(amount)
    && Number.isSafeInteger(qty) && qty > 0 && qty <= maximum;
  const intel = row.intelligence;
  const forecastStake = (row.mine + (row.available ? (valid ? qty : maximum) : 0))
    || racket.personal_cap;
  const forecastProfit = Math.floor(intel.potential * forecastStake / racket.cost) - forecastStake;
  const averageRevenue = intel.caravans ? Math.round(intel.revenue / intel.caravans) : 0;
  const breakEven = intel.potential > 0
    ? Math.ceil(racket.cost * intel.caravans / intel.potential)
    : 0;
  const contribute = () => {
    act('racket_contribute', { key: row.key, id: row.id, amount: qty });
    setAmount('');
  };
  return (
    <Box style={rowStyle}>
      <Box bold>{row.name} - ставка {racket.rate * row.multiplier}% (×{row.multiplier})</Box>
      <Box color="label">{row.regions}</Box>
      <Box mt={1}>
        <Box>Доступных публичных заказов: {fmt(intel.orders)} на {money(intel.order_value)}</Box>
        <Box>Сегодня вернулось: {fmt(intel.today_caravans)}; выручка: {money(intel.today_revenue)}</Box>
        {!!intel.has_history ? (
          <>
            <Box>Вчера вернулось: {fmt(intel.caravans)} (с выручкой: {fmt(intel.monetized_caravans)})</Box>
            <Box>Выручка: {money(intel.revenue)}; в среднем: {money(averageRevenue)} за караван</Box>
            <Box>Возможная пошлина за прошлый день: {money(intel.potential)}</Box>
            <Box bold color={forecastProfit > 0 ? 'good' : forecastProfit < 0 ? 'bad' : 'label'}>
              Оценка чистого дохода при взносе {money(forecastStake)}: {forecastProfit > 0 ? '+' : ''}{money(forecastProfit)}
            </Box>
            <Box color="label">
              {breakEven > 0
                ? `Окупаемость при вчерашней доходности: около ${fmt(breakEven)} караванов.`
                : 'При вчерашнем обороте пошлина не окупилась бы.'}
            </Box>
          </>
        ) : (
          <Box color="label">История появится после первого рассвета.</Box>
        )}
      </Box>
      <Box color="#e0bf83" mt={1}>Собрано: {money(row.funded)} / {money(racket.cost)}</Box>
      {!!row.mine && (
        <Box>Ваш взнос: {money(row.mine)} ({fmt(row.mine / racket.cost * 100)}%)</Box>
      )}
      {!!row.active ? (
        <NoticeBox>Вольная пошлина действует. Осталось торговых дней: {row.days_left}. Операция может быть прервана контрактом.</NoticeBox>
      ) : remaining === 0 ? (
        <NoticeBox>Сбор завершен. Операция начнется на рассвете.</NoticeBox>
      ) : (
        <>
          {!!row.available && maximum > 0 && (
            <Stack align="center" mt={1}>
              <Stack.Item grow>
                <Input fluid value={amount} placeholder="Сумма взноса" onChange={setAmount} />
              </Stack.Item>
              <Stack.Item>
                <Button onClick={() => setAmount(String(maximum))}>Максимум</Button>
              </Stack.Item>
              <Stack.Item>
                <Button.Confirm disabled={!valid} onClick={contribute}>
                  {row.id ? 'Внести' : 'Начать сбор'}
                </Button.Confirm>
              </Stack.Item>
            </Stack>
          )}
          {!!row.mine && (
            <Button.Confirm mt={1} onClick={() => act('racket_withdraw', { key: row.key, id: row.id })}>
              Вернуть свой взнос
            </Button.Confirm>
          )}
        </>
      )}
    </Box>
  );
};

const Racket = ({ data, act }: { data: Data; act: Act }) => {
  const racket = data.racket;
  return (
    <Section title="Вольная пошлина">
      <Box mb={1}>
        Доход от караванов на выбранном пути: {racket.rate}% выручки за уровень угрозы,
        не более {money(racket.cap)} за караван суммарно по всем операциям. Казна сохраняет всю выручку.
        Взносы с личного счета распределяют доход пропорционально долям.
        Срок операции: {racket.duration_days} торговый день. Незавершенный сбор возвращается на рассвете.
      </Box>
      <Box color="label" mb={1}>
        Разведка учитывает вернувшиеся караваны и публичные заказы. Оценка использует вчерашние рейсы и текущую ставку; общий лимит выплат между направлениями может снизить доход.
      </Box>
      <Box bold color="#e0bf83">
        Лимит вложений за торговый день: {money(racket.invested)} / {money(racket.personal_cap)}
      </Box>
      <Box mb={1}>Доступно для новых вложений: {money(racket.personal_remaining)}. Лимит обновляется на рассвете. Возврат взноса за текущий день восстанавливает его остаток.</Box>
      {!racket.personal_remaining && <NoticeBox>Личный лимит вложений на сегодня исчерпан.</NoticeBox>}
      {!racket.routes.length && <NoticeBox>Нет доступных направлений.</NoticeBox>}
      {racket.routes.map((row) => (
        <RacketRow key={row.key + ':' + row.id} row={row} racket={racket} credit={data.credit} act={act} />
      ))}
    </Section>
  );
};

const Revolution = ({ data, act }: { data: Data; act: Act }) => {
  const revolution = data.revolution;
  if (!revolution.open && !revolution.rows.length) return null;
  return (
    <Section title={revolution.open ? "Революционные поручения" : "Текущее поручение"}>
      {!!revolution.discount && <NoticeBox>Знамя революции: дополнительная скидка на черном рынке 5 процентных пунктов.</NoticeBox>}
      {revolution.rows.map((row) => (
        <Box key={row.key} style={rowStyle}>
          <Box bold>{row.name}</Box>
          <Box>{row.desc}</Box>
          {!!row.mine && !!row.site && <Box color="#e0bf83">Место: {row.site}</Box>}
          <Box color="label">Награда: {fmt(row.points)} очк. братства, {fmt(row.favor)} благосклонности, {money(row.credit)} лично.</Box>
          <Box color="label">Осталось за раунд: {row.remaining}</Box>
          {row.exhausted ? (
            <Box color="label">Лимит попыток исчерпан.</Box>
          ) : !row.remaining ? (
            <Box color="label">Лимит исчерпан.</Box>
          ) : row.mine ? (
            <>
              <Box color="good">{row.planted ? 'Знамя установлено. Уничтожьте ополченцев.' : 'Поручение принято'}</Box>
              {row.kind === 'gifts' && <Box>Подарки: {row.progress} / 2</Box>}
              {row.kind === 'otava' && <Box>Разбросано нечистот: {row.progress} / 6</Box>}
              {row.kind === 'windows' && <Box>Разбито окон: {row.progress} / 5</Box>}
              {row.kind === 'sewage' && <Box>Добавлено канализационной воды: {row.progress} / 10</Box>}
              {row.kind === 'banner' && !!row.planted && <Box>Ополченцы побеждены: {row.progress} / 8</Box>}
              <Button.Confirm color="bad" onClick={() => act('revolution_abandon', { key: row.key })}>Отказаться</Button.Confirm>
            </>
          ) : row.busy ? (
            <Box color="label">Поручение уже принято товарищем.</Box>
          ) : (
            <>
              {!row.has_target && <Box color="label">Нет подходящей цели на карте.</Box>}
              <Button disabled={!row.available} onClick={() => act('revolution_accept', { key: row.key })}>Принять</Button>
            </>
          )}
        </Box>
      ))}
    </Section>
  );
};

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
              <Revolution data={data} act={act} />
              {!!data.defense_contracts.length && (
                <Section title="Угроза делам братства">
                  <Box mb={1}>Враги взяли контракты на устранение наших операций. Старый компас может направить к месту появления противников.</Box>
                  {data.defense_contracts.map((row) => (
                    <Box key={row.key} mb={1} style={rowStyle}>
                      <Box bold color="bad">{row.name}</Box>
                      <Box>{row.region} · {row.engaged ? 'Бой начался' : 'Контракт взят, бой еще не начался'}</Box>
                    </Box>
                  ))}
                </Section>
              )}
              <Racket data={data} act={act} />
              {!!data.blockade_income && (
                <Section title={`Доход блокады: ${data.blockade_income.name}`}>
                  <Box>Прогноз до следующего рассвета: <Box inline bold color="#e0bf83">{money(data.blockade_income.estimate)}</Box></Box>
                  <Box>Участников: {data.blockade_income.members}. Ваша примерная доля: {money(data.blockade_income.share)}</Box>
                  <Box color="label" mb={1}>Последняя выплата: {money(data.blockade_income.last)}. Всего распределено: {money(data.blockade_income.total)}.</Box>
                  <Button
                    icon="coins"
                    disabled={!!data.blockade_income.joined}
                    onClick={() => act('blockade_join', { key: data.blockade_income?.key })}
                  >
                    {data.blockade_income.joined ? 'Вы получаете долю' : 'Получать долю'}
                  </Button>
                  <Box mt={1} color="label">Доли поступают на личный счет на рассвете, если блокада сохранилась. Прогноз меняется при выполнении заказов и изменении цен.</Box>
                </Section>
              )}
              <Operation title="Блокада торгового пути" desc={`Братство перекроет выбранный торговый путь на следующем рассвете. Доход от оставшихся обычных заказов, дани и прибыльного импорта будет разделен между участниками. Осталось блокад за раунд: ${data.blockades_remaining}.`} reason={data.blockade_reason} used={data.blockade_used} cost={data.blockade_cost} points={data.points} rows={data.routes} action="blockade" act={act} />
              <Operation title="Корабль контрабандистов" desc="Вызовите отдельный корабль из выбранного региона. Пока корабль в порту, товары доступны без ограничений. После его отплытия остатки сохраняются до конца раунда." used={data.smuggler_used} cost={data.smuggler_cost} points={data.points} rows={data.realms} action="smuggler" act={act} />
            </>}
            {tab === 'account' && <Account data={data} act={act} />}
          </>
        )}
      </Window.Content>
    </Window>
  );
};
