# never both green

[![prove](https://github.com/hellosifat-dev/never-both-green/actions/workflows/prove.yml/badge.svg)](https://github.com/hellosifat-dev/never-both-green/actions/workflows/prove.yml)

A small traffic signal controller, written in [Rattle](https://github.com/anthropics/rattle), with a machine-checked proof that two conflicting directions never have the right of way at once.

## Why

This began as a small JavaScript simulation of a crossroads. Its signal gave two seconds of red to everybody and then let people walk. It passed the first tests. Then, in a longer experiment with other random traffic, a slow three-wheeler was still turning in the crossing when the walk light came on, and it hit somebody.

More tests make that less likely. A proof rules it out, for every order of events.

## What the contracts say

All of them are in [`signal/src/lib.rt`](signal/src/lib.rt), next to the code. Whatever the rest of the program asks for:

- Two different groups never both see green or yellow.
- The crossing goes to another group only after two seconds of red for everybody, and only when the sensor says that it is empty.
- Every new green follows the same rule.
- A green never turns straight to red. There are three seconds of yellow in between.
- The clock behind those seconds is honest: every stage starts it from zero, and one step adds at most one.

## Does the proof notice a mistake?

A contract can be too weak and still pass. So after every proof, [`scripts/breaks.sh`](scripts/breaks.sh) breaks the controller in seven ways, one at a time, and Rattle has to refuse each one:

| What is broken | The rule that stops it |
|---|---|
| It goes on while somebody is still inside the crossing | `handover` |
| All-red is one step (1/30 of a second) too short | `handover` |
| Yellow is one step too short | `yellow` |
| Green goes straight to red | `warned` |
| The other groups see green too | `others` |
| A new stage keeps an old time | `restart` |
| The clock runs double | the invariant of `Signal` |

## What they don't say

- That drivers obey the light, or that the sensor is right. The proof takes the sensor's word.
- That a step takes 1/30 of a second. The proof counts steps, and whoever calls `step` has to keep that pace.
- That everybody gets a turn. A program that never asks for a change keeps the same green.
- Anything about real roads. This is an experiment, and Rattle itself is a research preview that its authors say not to use in production.

## Building it

You need no strong computer. [`compiler.yml`](.github/workflows/compiler.yml) builds Rattle from its official source on GitHub's free runners, and [`prove.yml`](.github/workflows/prove.yml) checks the proofs with it. In a fork, run the first by hand from the Actions tab. It takes about five hours, and the second follows by itself. GitHub keeps the compiler for 90 days, and after that the first has to run again.

## Next

A page where anybody can change one crowded crossroads and count how many people get through each minute: buses that stop only at the stop, no parking near the corner, a lane for buses. It starts from Dhaka, and should fit any city where buses, rickshaws and cars share the road.

## বাংলায়

এটা একটা ট্রাফিক সিগন্যালের কোড। সাথে আছে কম্পিউটার দিয়ে যাচাই করা প্রমাণ, যে মুখোমুখি দুই দিকে কখনো একসাথে সবুজ জ্বলবে না। প্রমাণটা পাস করেছে। ইচ্ছা করে সাতভাবে কোড নষ্ট করেও দেখা হয়েছে, প্রতিবারই Rattle আটকে দিয়েছে।

## License

[Apache 2.0](LICENSE). Not affiliated with Anthropic.
