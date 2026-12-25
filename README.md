# never both green

A traffic signal controller, written in [Rattle](https://github.com/anthropics/rattle), with the goal of a machine-checked proof that two conflicting directions can never have the right of way at once.

> **Status: draft, not proved yet.** The code and its contracts are written. The proof has not been run, because the Rattle compiler has to be built from source first, which takes hours. This note goes away when [the `prove` workflow](.github/workflows/prove.yml) is green.

## Why

This began as a small JavaScript simulation of a crossroads. Its signal gave two seconds of red to everybody and then let people walk. It passed the first tests. Then, in a longer experiment with other random traffic, a slow three-wheeler was still turning in the crossing when the walk light came on, and it hit somebody.

More tests make that less likely. A proof rules it out, for every order of events.

## What the contracts say

All of them are in [`signal/src/lib.rt`](signal/src/lib.rt), next to the code. Whatever the rest of the program asks for:

- Two different groups never both see green or yellow.
- The crossing goes to another group only after two seconds of red for everybody, and only when the sensor says that it is empty.
- Every new green follows the same rule.
- A green never turns straight to red. There are three seconds of yellow in between.

## What they don't say

- That drivers obey the light, or that the sensor is right. The proof takes the sensor's word.
- That everybody gets a turn. A program that never asks for a change keeps the same green.
- Anything about real roads. This is an experiment, and Rattle itself is a research preview that its authors say not to use in production.

## Building it

You need no strong computer. [`compiler.yml`](.github/workflows/compiler.yml) builds Rattle from its official source on GitHub's free runners, and [`prove.yml`](.github/workflows/prove.yml) checks the proofs with it. In a fork, run the first by hand from the Actions tab. The second follows by itself.

## Next

A page where anybody can change one crowded crossroads and count how many people get through each minute: buses that stop only at the stop, no parking near the corner, a lane for buses. It starts from Dhaka, and should fit any city where buses, rickshaws and cars share the road.

## বাংলায়

এটা একটা ট্রাফিক সিগন্যালের কোড। লক্ষ্য হলো কম্পিউটার দিয়ে যাচাই করা প্রমাণ, যে মুখোমুখি দুই দিকে কখনো একসাথে সবুজ জ্বলবে না। প্রমাণটা এখনো চালানো হয়নি।

## License

[Apache 2.0](LICENSE). Not affiliated with Anthropic.
