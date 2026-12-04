function birthdayCakeCandles(n) {
  let maxHeight = 0;
  let count = 0;

  for (const i of n) {
    if (i > maxHeight) {
      maxHeight = i;
      count = 1;
    } else if (i === maxHeight) {
      count++;
    }
  }

  return count;
}
console.log(birthdayCakeCandles([4, 4, 1, 3]));
