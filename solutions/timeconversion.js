function timeConversion(s) {
  const period = s.slice(-2);
  let hours = s.slice(0, 2);
  const rest = s.slice(2, 8);

  if (period === "AM") {
    if (hours === "12") {
      hours = "00";
    }
  } else {
    if (hours !== "12") {
      hours = String(Number(hours) + 12);
    }
  }

  return hours + rest;
}

console.log(timeConversion("07:05:45PM"));
