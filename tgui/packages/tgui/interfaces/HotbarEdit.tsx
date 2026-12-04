import { LabeledGridList } from 'pm/components';
import type { KeyBind } from 'pm/data';
import { useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Box, Button, Section, Tabs } from 'tgui-core/components';

export type HotbarKeyBind = KeyBind & {
  description?: string;
  action_name?: string | null;
  conflicts?: string[];
};

export type HotbarKeybindGroup = {
  hotbar_index: number;
  title: string;
  keybindings: HotbarKeyBind[];
};

export type HotbarEditData = {
  max_keys_per_keybind?: number;
  hotbars?: HotbarKeybindGroup[];
};

const DEFAULT_MAX_KEYS_PER_KEYBIND = 3;

export const HotbarEdit = () => {
  const { config } = useBackendStrict<HotbarEditData>();

  const theme =
    config.window?.theme === 'trey_liam'
      ? 'azure_ascendant'
      : config.window?.theme;

  return (
    <Window width={720} height={760} theme={theme} title="Hotbar edit">
      <Window.Content className="PreferencesMenu">
        <HotbarEditContent />
      </Window.Content>
    </Window>
  );
};

export const HotbarEditContent = () => {
  const { act, data } = useBackendStrict<HotbarEditData>();
  const maxKeysPerKeybind =
    data.max_keys_per_keybind || DEFAULT_MAX_KEYS_PER_KEYBIND;

  const [selectedBar, setSelectedBar] = useState(1);
  const hotbarGroups = data.hotbars || [];
  const selectedGroup =
    hotbarGroups.find((group) => group.hotbar_index === selectedBar) ||
    hotbarGroups[0];

  return (
    <Section
      fill
      scrollable
      title="Hotbar Keybinds (Auto-Saves on Change)"
      buttons={
        <Button color="bad" onClick={() => act('keybindings_reset')}>
          Reset all hotbars
        </Button>
      }
    >
      <Tabs>
        {hotbarGroups.map((group) => (
          <Tabs.Tab
            key={group.hotbar_index}
            selected={group.hotbar_index === selectedGroup?.hotbar_index}
            onClick={() => setSelectedBar(group.hotbar_index)}
          >
            {group.title}
          </Tabs.Tab>
        ))}
      </Tabs>
      <Box color="label" mb={1}>
        Slots follow the current action order. Shared keys with regular
        keybindings are shown below.
      </Box>
      {selectedGroup && (
        <LabeledGridList>
          {selectedGroup.keybindings.map((kb) => (
            <HotbarKeybindRow
              key={kb.name}
              kb={kb}
              maxKeysPerKeybind={maxKeysPerKeybind}
            />
          ))}
        </LabeledGridList>
      )}
    </Section>
  );
};

const HotbarKeybindRow = (props: {
  kb: HotbarKeyBind;
  maxKeysPerKeybind: number;
}) => {
  const { kb, maxKeysPerKeybind } = props;
  const { act } = useBackendStrict<HotbarEditData>();

  return (
    <LabeledGridList.Item label={kb.full_name} tooltip={kb.description}>
      <Box bold={!!kb.action_name} color={kb.action_name ? undefined : 'label'}>
        {kb.action_name || 'Empty slot'}
      </Box>
      {kb.user_binds?.length ? (
        kb.user_binds.map((binding) => (
          <Button
            key={binding}
            inline
            onClick={() =>
              act('keybindings_capture', {
                keybinding: kb.name,
                old_key: binding,
              })
            }
          >
            {binding}
          </Button>
        ))
      ) : (
        <Button
          inline
          onClick={() =>
            act('keybindings_capture', {
              keybinding: kb.name,
              old_key: 'Unbound',
            })
          }
        >
          Unbound
        </Button>
      )}
      {(kb.user_binds?.length || maxKeysPerKeybind) < maxKeysPerKeybind ? (
        <Button
          inline
          onClick={() =>
            act('keybindings_capture', {
              keybinding: kb.name,
              old_key: '',
            })
          }
        >
          Add Secondary
        </Button>
      ) : null}
      {!!kb.conflicts?.length && (
        <Box color="average">Shared: {kb.conflicts.join('; ')}</Box>
      )}
      {kb.default_keys?.length ? (
        <Box inline>
          Default:&nbsp;
          {kb.default_keys.join(',')}
        </Box>
      ) : null}
    </LabeledGridList.Item>
  );
};
