import { groupBy, sortBy } from 'es-toolkit';
import { LabeledGridList, PrefPopupGuard, TabCollapsible } from 'pm/components';
import {
  type ConstantData,
  type ConstantFaith,
  type ConstantPatron,
  useConstantPrefs,
} from 'pm/constant_data';
import type { Path } from 'pm/data';
import {
  type PopupData,
  registerPopup,
  useKeyscrollEffect,
  usePopupBackend,
} from 'pm/popups';
import { useEffect, useState } from 'react';
import { sanitizeHTML } from 'tgui/sanitize';
import {
  Box,
  Button,
  Icon,
  Section,
  Stack,
  Tabs,
  Tooltip,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';

export type PopupPatronSelectData = {
  selected_patron: Path;
  available_patrons: Path[]; // TA EDIT
} & PopupData;

const PopupPatronSelect = () => {
  const [constantData] = useConstantPrefs();
  const { data } = usePopupBackend<PopupPatronSelectData>();
  const { popup_data_ready } = data;

  return (
    <PrefPopupGuard
      title="Selecting Patron"
      loadingScreenText="Patrons Loading..."
      width="80vw"
      height="80vh"
      dependencies={[constantData, popup_data_ready]}
    >
      <PopupPatronSelectInner constantData={constantData!} />
    </PrefPopupGuard>
  );
};

// Register it
declare module 'pm/popups' {
  interface PopupRegistry {
    PatronSelect: 'patron_select';
  }
}
registerPopup('PatronSelect', 'patron_select', PopupPatronSelect);

type EnhancedPatron = ConstantPatron & {
  type: Path;
};

type EnhancedFaith = ConstantFaith & {
  type: Path;
  colorClass: string; // TA EDIT
};

// TA EDIT START
const isPsydon = (patron: EnhancedPatron) =>
  patron.type === '/datum/patron/old_god' ||
  patron.type.startsWith('/datum/patron/old_god/');

const getPatronColorClass = (patron: EnhancedPatron, faith: EnhancedFaith) =>
  isPsydon(patron) ? 'Genesism' : faith.colorClass;
// TA EDIT END

const getGodheadIcon = (patron: ConstantPatron) => {
  switch (patron.name) {
    case 'Psydon':
      return '\u16C9';
    case 'Astrata':
      return '\u16BC';
    case 'Zizo':
      return '\u16E3';
    case 'Grinning Moose': // TA EDIT START
      return '\uD800\uDC82';
    case 'Al-Psilla':
    case 'Saidon':
      return '\u16C9';
    case 'Noc':
      return '\u263E';
    case 'Aisata':
      return '\u16BC';
    case 'Zimiko':
    case 'Iblis':
      return '\u16E3'; // TA EDIT END
    case 'Baotha': //TA EDIT
      return '\uD83D\uDD77';
    default:
      return '?';
  }
};

// TA EDIT START
const PatronIcon = (props: { patron: EnhancedPatron; faith: EnhancedFaith }) => {
  const { patron, faith } = props;
  if (patron.type === '/datum/patron/old_god/kazengun_saidon') return null;
  const isHead = faith.godhead === patron.type;
  if (!isHead && !isPsydon(patron)) return null;
  return (
    <Tooltip
      content={
        isHead ? 'This patron is considered the head of their faith.' : patron.name
      }
    >
      <Stack.Item fontSize={1.2}>{getGodheadIcon(patron)}</Stack.Item>
    </Tooltip>
  );
};
// TA EDIT END

const PopupPatronSelectInner = (props: { constantData: ConstantData }) => {
  const { constantData } = props;
  const { data } = usePopupBackend<PopupPatronSelectData>();
  const { faiths, patrons } = constantData;
  const { selected_patron, available_patrons } = data; // TA EDIT
  const [viewing, setViewing] = useState(selected_patron);

  // Transform { [type]: ConstantPatron } to { type: [type], ...ConstantPatron }
  const enhancedPatrons: EnhancedPatron[] = Object.entries(patrons) // TA EDIT START
    .filter(([k]) => available_patrons?.includes(k))
    .map(([k, v]) => ({
      type: k,
      ...v,
    })); // TA EDIT END
  // Transform { associated_faith: Path, ...enhancedPatron }[] to { [associated_faith]: ...enhancedPatron[] }
  const patronsByFaith = Object.fromEntries(
    Object.entries(groupBy(enhancedPatrons, (p) => p.associated_faith)).map(
      ([f, v]) => [
        f,
        sortBy(v, [
          // If they're the head of this faith, they go at the top
          (vS) => { // TA EDIT START
            if (faiths[f].godhead === vS.type) return 0;
            if (
              faiths[f].name === 'Church of Eleven' &&
              vS.name === 'Astrata'
            ) {
              return 1;
            }
            return 2;
          }, // TA EDIT END
          // otherwise sort alphabetically
          'name',
        ]),
      ],
    ),
  );
  // Transform { [associated_faith]: ...enhancedPatron } into [{ type: associated_faith, ...faiths[associated_faith] }, ...]
  const isNaledi = enhancedPatrons.some( // TA EDIT START
    (p) => p.associated_faith === '/datum/faith/naledi',
  ); // TA EDIT END
  const enhancedFaiths: EnhancedFaith[] = Object.keys(patronsByFaith).map(
    (f) => ({
      type: f,
      ...faiths[f],
      colorClass: // TA EDIT START
        isNaledi && f === '/datum/faith/divine'
          ? 'Genesism'
          : faiths[f].name, // TA EDIT END
    }),
  );
  // TA EDIT START
  const faithOrder = [
    [
      '/datum/faith/zybantian',
      '/datum/faith/old_god',
      '/datum/faith/cult_of_salvation',
      '/datum/faith/inhumen',
    ],
    [
      '/datum/faith/grenzelhoft',
      '/datum/faith/cult_of_salvation',
      '/datum/faith/inhumen',
    ],
    [
      '/datum/faith/naledi',
      '/datum/faith/naledi_heresy',
      '/datum/faith/divine',
    ],
    ['/datum/faith/gronn', '/datum/faith/old_god', '/datum/faith/divine'],
  ].find(([first]) => first in patronsByFaith);
  if (faithOrder) {
    const rank = (faith: EnhancedFaith) => {
      const index = faithOrder.indexOf(faith.type);
      return index === -1 ? faithOrder.length : index;
    };
    enhancedFaiths.sort((a, b) => rank(a) - rank(b));
  }
  // TA EDIT END
  // Finally, just for keyboard scrolling, get a flat list of patrons in the vertical layout order
  const flatPatronList = enhancedFaiths.flatMap((f) =>
    patronsByFaith[f.type].map((v) => v.type),
  );

  useEffect(() => { // TA EDIT START
    if (!available_patrons?.includes(viewing)) {
      setViewing(selected_patron);
    }
  }, [available_patrons, selected_patron, viewing]); // TA EDIT END

  useKeyscrollEffect({
    list: flatPatronList,
    currentIndex: flatPatronList.indexOf(viewing),
    setter: (v) => setViewing(v),
  });

  useEffect(() => {
    document
      .getElementById(`PreferencesMenuPopupPatronSelectorTab_${viewing}`)
      ?.scrollIntoView({ behavior: 'smooth', block: 'center' });
  }, [viewing]);

  return (
    <Stack fill>
      <Stack.Item basis="25%">
        <Section fill scrollable>
          <Tabs vertical>
            {enhancedFaiths.map((faith) => (
              <TabCollapsible
                key={faith.type}
                title={faith.name}
                className={classes([
                  'PreferencesMenu__PatronSelection',
                  faith.colorClass, // TA EDIT
                ])}
                forceOpen={
                  patronsByFaith[faith.type].find((p) => p.type === viewing)
                    ? true
                    : undefined
                }
                startOpen={
                  // this is just polish, it makes it so that you can see
                  // the tab that opens by default
                  !!patronsByFaith[faith.type].find(
                    (p) => p.type === selected_patron,
                  )
                }
              >
                {patronsByFaith[faith.type].map((patron) => (
                  <Tabs.Tab
                    key={patron.name}
                    ml={2}
                    className={classes([
                      'PreferencesMenu__PatronSelection',
                      getPatronColorClass(patron, faith), // TA EDIT
                    ])}
                    id={`PreferencesMenuPopupPatronSelectorTab_${patron.type}`}
                    leftSlot={
                      <Stack align="center" justify="center">
                        <PatronIcon patron={patron} faith={faith} /> {/* TA EDIT */}
                      </Stack>
                    }
                    rightSlot={
                      <Stack align="center" justify="center">
                        {selected_patron === patron.type ? (
                          <Stack.Item>
                            <Icon name="check" />
                          </Stack.Item>
                        ) : undefined}
                      </Stack>
                    }
                    selected={patron.type === viewing}
                    onClick={() => setViewing(patron.type)}
                  >
                    {patron.name}
                  </Tabs.Tab>
                ))}
              </TabCollapsible>
            ))}
          </Tabs>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <RightPane
          faiths={enhancedFaiths}
          patrons={enhancedPatrons}
          selected_patron={selected_patron}
          viewing={viewing}
        />
      </Stack.Item>
    </Stack>
  );
};

const PatronMarkup = ({ text }: { text: string | TrustedHTML }) => (
  <Box
    // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
    dangerouslySetInnerHTML={{ __html: String(sanitizeHTML(String(text))) }}
  />
);

const RightPane = (props: {
  faiths: EnhancedFaith[];
  patrons: EnhancedPatron[];
  selected_patron: Path;
  viewing: Path;
}) => {
  const { faiths, patrons, selected_patron, viewing } = props;
  const { act } = usePopupBackend();
  const patron = patrons.find((p) => p.type === viewing);
  if (!patron) {
    return (
      <Stack fill vertical justify="stretch">
        Invalid patron: {viewing}
      </Stack>
    );
  }
  const faith = faiths.find((f) => f.type === patron.associated_faith);
  if (!faith) {
    return (
      <Stack fill vertical justify="stretch">
        Invalid patron (no associated faith): {viewing}
      </Stack>
    );
  }
  const godhead = patrons.find((p) => p.type === faith.godhead);

  return (
    <Stack fill vertical justify="stretch">
      <Stack.Item maxHeight="40%">
        <Section
          scrollable
          title={faith.name}
          className={classes([
            'PreferencesMenu__Section',
            'PreferencesMenu__Section__MaxHeight',
            'PreferencesMenu__PatronSelection',
            faith.colorClass, // TA EDIT
          ])}
        >
          <LabeledGridList>
            <LabeledGridList.Item label="Head Patron">
              {godhead?.name || 'None'}
            </LabeledGridList.Item>
            <LabeledGridList.Item label="Likely Worshippers">
              <PatronMarkup text={faith.worshippers} />
            </LabeledGridList.Item>
            <LabeledGridList.Item>
              <PatronMarkup text={faith.desc} />
            </LabeledGridList.Item>
          </LabeledGridList>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <Section
          fill
          scrollable
          className={classes([ // TA EDIT START
            'PreferencesMenu__PatronSelection',
            getPatronColorClass(patron, faith),
          ])} // TA EDIT END
          title={
            <Stack align="center">
              <PatronIcon patron={patron} faith={faith} /> {/* TA EDIT */}
              <Stack.Item>{patron.name}</Stack.Item>
            </Stack>
          }
          buttons={
            <Stack>
              <Stack.Divider />
              <Stack.Item>
                <Button
                  disabled={selected_patron === patron.type}
                  onClick={() => act('set_patron', { patron: patron.type })}
                >
                  {selected_patron === patron.type ? 'Selected!' : 'Select'}
                </Button>
              </Stack.Item>
            </Stack>
          }
        >
          <LabeledGridList>
            <LabeledGridList.Item label="Domain">
              {patron.domain}
            </LabeledGridList.Item>
            <LabeledGridList.Item label="Likely Worshippers">
              <PatronMarkup text={patron.worshippers} />
            </LabeledGridList.Item>
            <LabeledGridList.Item>
              <PatronMarkup text={patron.desc} />
            </LabeledGridList.Item>
          </LabeledGridList>
        </Section>
      </Stack.Item>
    </Stack>
  );
};
