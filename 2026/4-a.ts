// import { readFile } from 'node:fs/promises';
console.clear();

// const input = await readFile('./4.sample', 'utf-8');
// console.log(input);

main('o??v???y');
//.   ovyovyov

function main(line: string) {
  console.log(line);
  const bag = line.split('').reduce((acc: string[], curr) => {
    if (!acc.includes(curr) && curr !== '?') {
      return [...acc, curr];
    }

    return acc;
  }, []);

  console.log(bag);

  let match = '';
  let found = false;
  let i = 0;
  for (; i < line.length; i++) {
    if (line[i] == '?') {
      // different case
    } else {
      match += line[i];

      if (matches(match, line)) {
        found = true;
        break;
      }
    }
  }

  if (found) {
    console.log(match, match.length);
  } else {
    console.log('not found');
  }
}

function matches(test: string, line: string) {
  const repeating = test.repeat(line.length).slice(0, line.length);

  console.log(repeating, new RegExp(line.replace(/\?/g, '.')).test(repeating));

  if (new RegExp(line.replace(/\?/g, '.')).test(repeating)) {
    return test.length;
  }

  return null;
}
