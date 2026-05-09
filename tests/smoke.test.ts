import { describe, it, expect } from 'vitest';
import { greet } from '../src/index.ts';

describe('smoke', () => {
  it('the library is importable and greets', () => {
    expect(greet('world')).toBe('hello, world');
  });
});
