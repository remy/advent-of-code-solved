import { readFile } from 'node:fs/promises';
console.clear();

const input = await readFile('./4.sample', 'utf-8');
const line = '?rr?o??g';
// ?rr?o??g
// orrg

/**
 * how many question mark groups are there?
 * split by n - 1
 *
 */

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
    return bag[0] ?? 'r';
  }

  let match = '';
  for (let i = 0; i < line.length; i++) {
    if (line[i] == '?') {
      // loop through the bag to test
      let j = 0;
      do {
        if (matches(match + bag[j] + line.substring(i + 1), line)) {
          match += bag[j];
          console.log(match + line.substring(i + 1), line, i, j, match);
          break;
        }
      } while (++j < bag.length);
    } else {
      match += line[i];
    }

    if (matches(match, line)) return match;
  }

  return null;
}

function matches(test: string, line: string) {
  const repeating = test.repeat(line.length).slice(0, line.length);

  if (new RegExp(line.replace(/\?/g, '.')).test(repeating)) {
    return test.length;
  }

  return null;
}
