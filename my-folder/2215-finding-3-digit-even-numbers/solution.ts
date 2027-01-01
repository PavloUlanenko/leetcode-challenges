function findEvenNumbers(digits: number[]): number[] {
    const res: number[] = [];
    // digits = [...new Set(digits)];
console.log(111111, digits)
    for (let i=0; i<digits.length; i++) {
        for (let j=0; j<digits.length; j++) {
            for (let k=0; k<digits.length; k++) {
                if (digits[i] === 0) continue;
                if (i === j || i === k || j === k) continue;
                if (digits[k]%2 !== 0) continue;

                res.push(digits[i] * 100 + digits[j] * 10 + digits[k]);
            }
        }
    }

    return Array.from(new Set(res)).sort((a, b) => a - b);
};
