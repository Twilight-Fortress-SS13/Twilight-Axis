import { useMemo, useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import {
  Box,
  Button,
  Dropdown,
  Input,
  Section,
  Stack,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { DiceIcon } from './common/DiceIcon';
import { godClass } from './common/statGods';

// Any other number of faces is set with the stepper.
const COMMON_SIDES = [4, 6, 8, 10, 12, 20, 100];

type StatOption = {
  name: string;
  key: string;
  code: string;
};

type SkillOption = {
  name: string;
  path: string;
};

type Data = {
  title: string;
  allowDifficulty: boolean;
  stats: StatOption[];
  skills: SkillOption[];
  maxCount: number;
  maxSides: number;
  maxBonus: number;
  maxAdded: number;
};

type StepperProps = {
  value: number;
  min: number;
  max: number;
  autoFocus?: boolean;
  onChange: (value: number) => void;
};

function Stepper(props: StepperProps) {
  const { value, min, max, onChange } = props;
  const [draft, setDraft] = useState<string | null>(null);

  const clamp = (number: number) => Math.min(max, Math.max(min, number));

  function type(text: string) {
    if (!(min < 0 ? /^-?\d*$/ : /^\d*$/).test(text)) {
      return;
    }
    setDraft(text);
    const number = Number.parseInt(text, 10);
    if (Number.isInteger(number) && number >= min && number <= max) {
      onChange(number);
    }
  }

  function finish(text: string) {
    const number = Number.parseInt(text, 10);
    onChange(Number.isInteger(number) ? clamp(number) : clamp(value));
    setDraft(null);
  }

  return (
    <Box className="DiceBuilder__Stepper">
      <Button
        icon="minus"
        disabled={value <= min}
        onClick={() => {
          setDraft(null);
          onChange(clamp(value - 1));
        }}
      />
      <Input
        className="DiceBuilder__Field"
        value={draft ?? String(value)}
        autoFocus={props.autoFocus}
        autoSelect={props.autoFocus}
        onChange={type}
        onEnter={finish}
        onBlur={finish}
      />
      <Button
        icon="plus"
        disabled={value >= max}
        onClick={() => {
          setDraft(null);
          onChange(clamp(value + 1));
        }}
      />
    </Box>
  );
}

function Row(props: { label: string; children: React.ReactNode }) {
  return (
    <Box className="DiceBuilder__Row">
      <Box className="DiceBuilder__Label">{props.label}</Box>
      <Box className="DiceBuilder__Control">{props.children}</Box>
    </Box>
  );
}

function Help(props: { maxCount: number; maxSides: number; maxAdded: number }) {
  const { maxCount, maxSides, maxAdded } = props;
  return (
    <Box className="DiceBuilder__Help">
      <Box className="DiceBuilder__HelpTitle">Быстрый бросок</Box>
      <p>
        Введите в чат: <b>*d20</b>, <b>*2d6+3</b>, <b>*d20+SPD+SNEAK/DC15</b>.
      </p>
      <ul>
        <li>
          <b>2d6</b>: число костей и граней, до {maxCount}d{maxSides}.
        </li>
        <li>
          <b>+3</b>, <b>-2</b>: числовой модификатор.
        </li>
        <li>
          <b>+STR +PER +INT +CON +WIL +SPD +FOR +CHA</b>: характеристики.
        </li>
        <li>
          <b>+ATHLETICS</b>, <b>+SNEAK</b>: навыки по английскому названию
          или однозначному началу названия.
        </li>
        <li>
          <b>/DC15</b>: сложность. <b>/NOCRIT</b>: без критических результатов.
        </li>
      </ul>
      <Box className="DiceBuilder__HelpTitle">Правила</Box>
      <ul>
        <li>CHA использует большее из значений WIL и FOR.</li>
        <li>До {maxAdded} характеристик и навыков в сумме.</li>
        <li>Навык добавляет свой уровень (от 0 до 6).</li>
        <li>Для успеха достаточно достичь сложности.</li>
        <li>Регистр букв не имеет значения.</li>
        <li>Критический результат возможен при вероятности не выше 1 к 20.</li>
      </ul>
    </Box>
  );
}

export function DiceBuilder() {
  const { act, data } = useBackend<Data>();
  const {
    title,
    stats = [],
    skills = [],
    maxCount,
    maxSides,
    maxBonus,
    maxAdded,
  } = data;
  const allowDifficulty = !!data.allowDifficulty;

  const [count, setCount] = useState(1);
  const [sides, setSides] = useState(20);
  const [bonus, setBonus] = useState(0);
  const [statKeys, setStatKeys] = useState<string[]>([]);
  const [skillPaths, setSkillPaths] = useState<string[]>([]);
  const [useDifficulty, setUseDifficulty] = useState(false);
  const [difficulty, setDifficulty] = useState(20);
  const [crits, setCrits] = useState(true);

  const chosenStats = stats.filter((option) => statKeys.includes(option.key));
  const sortedSkills = useMemo(
    () => [...skills].sort((a, b) => a.name.localeCompare(b.name)),
    [skills],
  );
  const atCap = statKeys.length + skillPaths.length >= maxAdded;
  const chosenSkills = sortedSkills.filter((option) =>
    skillPaths.includes(option.path),
  );
  const rollsAgainst = allowDifficulty && useDifficulty;
  const skillOptions = sortedSkills
    .filter((option) => !skillPaths.includes(option.path))
    .map((option) => ({ value: option.path, displayText: option.name }));

  function toggleStat(key: string) {
    setStatKeys(
      statKeys.includes(key)
        ? statKeys.filter((other) => other !== key)
        : [...statKeys, key],
    );
  }

  const preview =
    `${count}D${sides}` +
    chosenStats.map((option) => ` + ${option.code}`).join('') +
    chosenSkills.map((option) => ` + ${option.name}`).join('') +
    (bonus ? ` ${bonus > 0 ? '+' : '-'} ${Math.abs(bonus)}` : '') +
    (rollsAgainst ? ` vs DC ${difficulty}` : '');

  function roll() {
    act('roll', {
      count,
      sides,
      bonus,
      stats: chosenStats.map((option) => option.key),
      skills: chosenSkills.map((option) => option.path),
      dc: rollsAgainst ? difficulty : '',
      crits: crits ? 1 : 0,
    });
  }

  return (
    <Window
      width={440}
      height={allowDifficulty ? 640 : 610}
      title={title}
      titleClassName="DiceBuilder__Title"
      buttons={
        <Button
          icon="question-circle"
          color="transparent"
          tooltip={
            <Help maxCount={maxCount} maxSides={maxSides} maxAdded={maxAdded} />
          }
          tooltipPosition="bottom-start"
        />
      }
    >
      <Window.Content>
        <Stack fill vertical>
          {/* Only as tall as its content, so the preview below takes the rest, until it has to scroll. */}
          <Stack.Item
            basis="auto"
            shrink
            style={{ minHeight: 0, overflowY: 'auto' }}
          >
            <Section>
              <Box className="DiceBuilder__Dice">
                {COMMON_SIDES.map((faces) => (
                  <Button
                    key={faces}
                    className={classes([
                      'DiceBuilder__Die',
                      sides === faces && 'DiceBuilder__Die--selected',
                    ])}
                    selected={sides === faces}
                    tooltip={`D${faces}`}
                    onClick={() => setSides(faces)}
                  >
                    <DiceIcon sides={faces} label={String(faces)} />
                  </Button>
                ))}
              </Box>
              <Row label="Кости">
                <Stepper
                  autoFocus
                  value={count}
                  min={1}
                  max={maxCount}
                  onChange={setCount}
                />
              </Row>
              <Row label="Грани">
                <Stepper value={sides} min={2} max={maxSides} onChange={setSides} />
              </Row>
              <Row label="Модификатор">
                <Stepper
                  value={bonus}
                  min={-maxBonus}
                  max={maxBonus}
                  onChange={setBonus}
                />
              </Row>
              <Row label="Критические">
                <Button.Checkbox
                  checked={crits}
                  onClick={() => setCrits(!crits)}
                >
                  Учитывать
                </Button.Checkbox>
              </Row>
              {allowDifficulty && (
                <Row label="Проверка">
                  <Button.Checkbox
                    checked={useDifficulty}
                    onClick={() => setUseDifficulty(!useDifficulty)}
                  >
                    Сложность
                  </Button.Checkbox>
                  {useDifficulty && (
                    <Stepper
                      value={difficulty}
                      min={1}
                      max={999}
                      onChange={setDifficulty}
                    />
                  )}
                </Row>
              )}
              <Box className="DiceBuilder__Heading">Добавить характеристики</Box>
              <Box className="DiceBuilder__Stats">
                <Button
                  className="DiceBuilder__Stat"
                  selected={!statKeys.length}
                  onClick={() => setStatKeys([])}
                >
                  Нет
                </Button>
                {stats.map((option) => (
                  <Button
                    key={option.key}
                    className={classes(['DiceBuilder__Stat', godClass(option.key)])}
                    selected={statKeys.includes(option.key)}
                    disabled={atCap && !statKeys.includes(option.key)}
                    tooltip={option.name}
                    onClick={() => toggleStat(option.key)}
                  >
                    {option.code}
                  </Button>
                ))}
              </Box>
              <Box className="DiceBuilder__Heading">Добавить навыки</Box>
              <Dropdown
                fluid
                className="DiceBuilder__Skill"
                options={skillOptions}
                selected={null}
                disabled={atCap}
                displayText={atCap ? `Не более ${maxAdded}` : 'Добавить навык'}
                onSelected={(value) => setSkillPaths([...skillPaths, value])}
              />
              {!!chosenSkills.length && (
                <Box className="DiceBuilder__Skills">
                  {chosenSkills.map((option) => (
                    <Button
                      key={option.path}
                      icon="times"
                      onClick={() =>
                        setSkillPaths(
                          skillPaths.filter((path) => path !== option.path),
                        )
                      }
                    >
                      {option.name}
                    </Button>
                  ))}
                </Box>
              )}
            </Section>
          </Stack.Item>
          <Stack.Item grow className="DiceBuilder__PreviewSlot">
            <Box className="DiceBuilder__Preview">
              <DiceIcon sides={sides} label={String(sides)} size={32} />
              <span>{preview}</span>
            </Box>
          </Stack.Item>
          <Stack.Item>
            <Stack>
              <Stack.Item grow>
                <Button
                  fluid
                  textAlign="center"
                  className="DiceBuilder__Roll"
                  onClick={roll}
                >
                  Бросить
                </Button>
              </Stack.Item>
              <Stack.Item>
                <Button
                  textAlign="center"
                  className="DiceBuilder__Cancel"
                  onClick={() => act('cancel')}
                >
                  Отмена
                </Button>
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
}
