import { readFile } from 'node:fs/promises';
console.clear();

const input = await readFile('./4.sample', 'utf-8');
const line = '?rr?o??g';
// ?rr?o??g
// orrg

// for (let line of input.trim().split('\n')) {
const match = main(line);
console.log({ line, match });
// }

function main(line: string) {
  const bag = line.split('').reduce((acc: string[], curr) => {
    if (!acc.includes(curr) && curr !== '?') {
      return [...acc, curr];
    }

    return acc;
  }, []);

  if (bag.length < 2) {
    return 'x';
  }

  let offset = 0;
  let match = '';
  let m: RegExpMatchArray | null;
  let tmp = line.replace(/\?+$/, '');
  while ((m = tmp.slice(offset).match(/[^?]+/)) && typeof m.index == 'number') {
    if (m.index !== offset) {
      match += tmp.slice(-m.index).replace(/\?/g, bag[0]);
      tmp = line.substring(0, line.length - m.index);
    }

    for (let i = 0; i < m[0].length; i++) {
      match += m[0][i];
      if (matches(match, line)) return match;
    }

    // console.log(m.index, offset, match);
    offset += m.index + 1;
  }

  if (!match) match = line[0];

  offset = 0;
  while (!matches(match, line) && match.length < line.length) {
    match += bag[(offset %= bag.length)];
  }

  return match;
}

function matches(test: string, line: string) {
  const repeating = test.repeat(line.length).slice(0, line.length);

  if (new RegExp(line.replace(/\?/g, '.')).test(repeating)) {
    return test.length;
  }

  return null;
}
