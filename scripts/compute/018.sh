echo $(awk 'function fib(n) { if (n <= 1) return n; if (memo[n] != "") return memo[n]; memo[n] = fib(n-1) + fib(n-2); return memo[n] } BEGIN { print fib(40) }')
