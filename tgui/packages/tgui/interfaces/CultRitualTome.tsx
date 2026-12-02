import { useState } from 'react';
import { Button, Input, Section, Stack } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

const tiles = [
  { key: '1', label: 'North', index: 1 },
  { key: '8', label: 'West', index: 3 },
  { key: 'center', label: 'Center', index: 4 },
  { key: '4', label: 'East', index: 5 },
  { key: '2', label: 'South', index: 7 },
];

type Component = {
  name: string;
  icon: string | null;
};

type Rite = {
  id: string;
  name: string;
  category: string;
  description: string;
  components: Record<string, Component>;
  minimum: number;
  cult_only: boolean;
  limit: number;
  extra_cultists: number;
};

export const CultRitualTome = () => {
  const { data } = useBackend<{ rites: Rite[] }>();
  const { rites } = data;
  const [search, setSearch] = useState('');
  const [selected, setSelected] = useState(rites[0]?.id);
  const categories = Array.from(new Set(rites.map((rite) => rite.category)));
  const query = search.trim().toLowerCase();
  const visible = rites.filter((rite) =>
    rite.name.toLowerCase().includes(query),
  );
  const rite = visible.find((entry) => entry.id === selected) ?? visible[0];

  return (
    <Window width={760} height={630} theme="grimoire">
      <Window.Content>
        <Stack fill>
          <Stack.Item basis="32%">
            <Section title="Rituals" fill scrollable>
              <Input
                fluid
                placeholder="Find a ritual"
                value={search}
                onChange={setSearch}
              />
              {categories.map((category) => {
                const entries = visible.filter(
                  (entry) => entry.category === category,
                );
                if (!entries.length) {
                  return null;
                }
                return (
                  <div key={category} className="CultRitualTome__category">
                    <strong>{category}</strong>
                    {entries.map((entry) => (
                      <Button
                        key={entry.id}
                        fluid
                        selected={entry.id === rite?.id}
                        onClick={() => setSelected(entry.id)}
                      >
                        {entry.name}
                      </Button>
                    ))}
                  </div>
                );
              })}
            </Section>
          </Stack.Item>
          <Stack.Item grow>
            {rite ? (
              <Section title={rite.name} fill scrollable>
                <p>{rite.description}</p>
                <p>
                  Arrange the components on the marked tiles, then activate the
                  sigil and select this ritual.
                </p>
                <div className="CultRitualTome__layout">
                  <RuneBoard components={rite.components} />
                  <div>
                    <strong>Components</strong>
                    <ul>
                      {tiles.map(({ key, label }) =>
                        rite.components[key]?.name ? (
                          <li key={key}>
                            <b>{label}</b> {rite.components[key].name}
                          </li>
                        ) : null,
                      )}
                    </ul>
                  </div>
                </div>
                {!!rite.minimum && <p>Minimum cultists: {rite.minimum}</p>}
                {!!rite.cult_only && (
                  <p>Only cult members can perform this ritual.</p>
                )}
                {!!rite.limit && (
                  <p>
                    Uses per round: {rite.limit}
                    {!!rite.extra_cultists &&
                      ` (+1 per ${rite.extra_cultists} cultists above the minimum)`}
                  </p>
                )}
              </Section>
            ) : (
              <Section fill>No rituals found.</Section>
            )}
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const RUNE_TILE = 80;
const RUNE_BOARD = RUNE_TILE * 3;
const RUNE_CENTER = RUNE_BOARD / 2;

const runeSpot = (index: number) => ({
  x: RUNE_TILE / 2 + (index % 3) * RUNE_TILE,
  y: RUNE_TILE / 2 + Math.floor(index / 3) * RUNE_TILE,
});

const ChalkCircle = () => {
  const spots = Array.from({ length: 9 }, (_, index) => runeSpot(index));
  const corners = [spots[0], spots[2], spots[8], spots[6]];
  const edges = [spots[1], spots[5], spots[7], spots[3]];
  const points = (list: { x: number; y: number }[]) =>
    list.map((spot) => `${spot.x},${spot.y}`).join(' ');
  const ticks = Array.from({ length: 24 }, (_, index) => {
    const angle = (index * 15 * Math.PI) / 180;
    const inner = index % 3 === 0 ? 100 : 104;
    return {
      x1: RUNE_CENTER + 108 * Math.cos(angle),
      y1: RUNE_CENTER + 108 * Math.sin(angle),
      x2: RUNE_CENTER + inner * Math.cos(angle),
      y2: RUNE_CENTER + inner * Math.sin(angle),
    };
  });

  return (
    <svg
      aria-hidden="true"
      width={RUNE_BOARD}
      height={RUNE_BOARD}
      viewBox={`0 0 ${RUNE_BOARD} ${RUNE_BOARD}`}
    >
      <g fill="none" stroke="#d8d1cc" strokeLinecap="round">
        <circle
          cx={RUNE_CENTER}
          cy={RUNE_CENTER}
          r={114}
          strokeWidth={2.5}
          opacity={0.9}
        />
        <circle
          cx={RUNE_CENTER}
          cy={RUNE_CENTER}
          r={108}
          stroke="#b6b4b3"
          strokeWidth={1.5}
          opacity={0.75}
        />
        <g stroke="#b6b4b3" strokeWidth={1.5} opacity={0.7}>
          {ticks.map((tick) => (
            <line key={`${tick.x1}:${tick.y1}`} {...tick} />
          ))}
        </g>
        <polygon
          points={points(corners)}
          stroke="#a19891"
          strokeWidth={1.5}
          opacity={0.5}
        />
        <polygon
          points={points(edges)}
          stroke="#a19891"
          strokeWidth={1.5}
          opacity={0.5}
        />
        <circle
          cx={RUNE_CENTER}
          cy={RUNE_CENTER}
          r={56}
          strokeWidth={2}
          opacity={0.7}
        />
        {spots.map((spot, index) =>
          index === 4 ? null : (
            <circle
              key={`${spot.x}:${spot.y}`}
              cx={spot.x}
              cy={spot.y}
              r={22}
              stroke="#b6b4b3"
              strokeWidth={1.5}
              opacity={0.45}
            />
          ),
        )}
      </g>
    </svg>
  );
};

const RuneBoard = ({ components }: { components: Rite['components'] }) => (
  <div className="CultRitualTome__board">
    <ChalkCircle />
    {tiles.map(({ key, label, index }) => {
      const component = components[key];
      const { x, y } = runeSpot(index);
      return (
        <div
          key={key}
          className="CultRitualTome__tile"
          style={{ left: x, top: y }}
          title={component?.name}
        >
          {component?.icon && <img alt="" src={component.icon} />}
          {component?.name && <span>{label}</span>}
        </div>
      );
    })}
  </div>
);
