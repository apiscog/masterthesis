import { deepStrictEqual, equal } from 'node:assert/strict';
import { mkdir, readFile, writeFile } from 'node:fs/promises';
import { resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

const checkout = process.argv[2];
if (!checkout) throw new Error('Indica el camí de la còpia del producte compilada.');

const enginePath = resolve(checkout, 'packages/simulation-engine/dist/index.js');
const {
  generateScenario, runSimulation, SIMULATION_ENGINE_VERSION,
} = await import(pathToFileURL(enginePath).href);

const examplesPath = resolve(checkout, 'docs/examples');
async function readExample(name) {
  return JSON.parse(await readFile(resolve(examplesPath, name), 'utf8'));
}

const manualScenario = await readExample('manual-scenario.json');
const expectedManual = await readExample('manual-fifo-result.json');
const manualResult = runSimulation({
  scenario: manualScenario,
  runId: expectedManual.runId,
  engineVersion: expectedManual.engineVersion,
  policy: expectedManual.policy,
});
deepStrictEqual(manualResult, expectedManual);

const generatedInput = {
  id: 'scenario-avaluacio-generat',
  name: 'Càrrega generada amb tres processos',
  createdAt: '2026-12-31T12:00:00.000Z',
  parameters: {
    taskCount: 48,
    workerCount: 3,
    arrivalTimeRange: { minimum: 0, maximum: 14 },
    serviceDurationRange: { minimum: 1, maximum: 8 },
    priorityRange: { minimum: 1, maximum: 4 },
    taskTypes: ['correu', 'informe'],
    seed: 12345,
  },
};
const generated = generateScenario(generatedInput);
deepStrictEqual(generated, generateScenario(generatedInput));

const policies = [
  { id: 'fifo' },
  { id: 'strict-priority' },
  { id: 'priority-aging', agingInterval: 2 },
];
const scenarios = [
  ['comparison', await readExample('comparison-scenario.json')],
  ['aging', await readExample('aging-decision-scenario.json')],
  ['generated', generated],
];
const experiments = scenarios.map(([id, scenario]) => {
  const original = structuredClone(scenario);
  const runs = policies.map(policy => {
    const input = {
      scenario, policy, runId: 'avaluacio-' + id + '-' + policy.id,
      engineVersion: SIMULATION_ENGINE_VERSION,
    };
    const run = runSimulation(input);
    deepStrictEqual(run, runSimulation(input));
    equal(run.metrics.completedTaskCount, scenario.tasks.length);
    return run;
  });
  deepStrictEqual(scenario, original);
  return { id, scenario, runs };
});

const output = new URL('../out/', import.meta.url);
await mkdir(output, { recursive: true });
await writeFile(new URL('avaluacio-resultats.json', output), JSON.stringify({
  nodeVersion: process.version,
  engineVersion: SIMULATION_ENGINE_VERSION,
  manual: { scenario: manualScenario, result: manualResult },
  generatedInput,
  experiments,
}, null, 2) + '\n');

console.log('Cas manual FIFO verificat i tres càrregues executades amb les tres polítiques.');
