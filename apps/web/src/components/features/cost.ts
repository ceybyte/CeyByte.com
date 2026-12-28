export function subscriptionTotal(values: string[]) {
  return values.every((v, i) => v !== "" && +v >= (i ? 1 : 0))
    ? values.reduce((a, b) => a * Number(b), 12)
    : null;
}
