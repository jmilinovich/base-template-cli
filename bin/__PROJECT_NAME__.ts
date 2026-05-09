#!/usr/bin/env -S npx tsx
import { greet } from '../src/index.ts';

const args = process.argv.slice(2);
const json = args.includes('--json');
const name = args.find((a) => !a.startsWith('--')) ?? 'world';

const result = { greeting: greet(name) };

if (json) {
  process.stdout.write(JSON.stringify(result) + '\n');
} else {
  process.stdout.write(result.greeting + '\n');
}
