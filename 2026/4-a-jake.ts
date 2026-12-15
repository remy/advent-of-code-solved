import { readFile } from 'fs/promises';

const input = await readFile('./4.input', 'utf-8');

console.clear();
console.log('>'.repeat(20));
console.log(solve('?rr?o??g'));

// for (let line of input.trim().split('\n')) {
//   try {
//     solve(line);
//   } catch {
//     console.log('failed on: ' + line);
//   }
// }

function solve(pattern: string): string {
  const patternArr = [...pattern];

  outer: for (let i = 1; i < pattern.length + 1; i++) {
    const candidate = patternArr.slice(0, i);

    for (const [patternI, patternChar] of patternArr.entries()) {
      // Anything passes for ?
      // console.log(
      //   candidate.length,
      //   patternI % candidate.length,
      //   patternI,
      //   patternChar
      // );
      if (patternChar === '?') continue;

      const candidateI = patternI % candidate.length;

      console.log(candidateI, candidate[candidateI]);

      // If we're at a ? in our candidate.
      // But the pattern needs something else.
      // Replace the ? in our candidate with whatever it needs.
      if (candidate[candidateI] === '?') {
        // console.log({ before: candidate });
        candidate[candidateI] = patternChar;
        // console.log({ after: candidate });
      } else if (candidate[candidateI] !== patternChar) {
        // No match. We need a longer candidate.
        // console.log('outer');
        continue outer;
      }
    }

    // Success! Replace any remaining ? with r.
    return candidate.map((c) => (c === '?' ? 'r' : c)).join('');
  }

  throw Error('Well this is embarrassing');
}
